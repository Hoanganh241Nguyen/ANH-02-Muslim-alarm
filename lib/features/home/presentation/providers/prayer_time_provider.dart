import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:adhan/adhan.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../../core/location/device_location_info.dart';
import '../../../../core/l10n/localizations_lookup.dart';
import '../../../../core/location/prayer_calculation.dart';
import '../../../../core/prayer_alarm/adhan_background.dart';
import '../../../../core/prayer_alarm/adhan_plan.dart';
import '../../../../core/prayer_alarm/adhan_sound.dart';
import '../../../../core/prayer_alarm/prayer_alarm_schedule_policy.dart';
import '../../../../core/services/home_widget_service.dart';
import '../../../../core/services/in_app_prayer_scheduler.dart';
import '../../../../core/services/islamic_reminders_service.dart';
import '../../../../core/prayer_alarm/prayer_alarm_method_channel.dart';
import '../../../../core/services/notification_service.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../onboarding/presentation/pages/onboarding_gate.dart';
import '../../../ramadan/ramadan_service.dart';
import '../../domain/entities/alert_time.dart';
import '../../domain/entities/prayer_time.dart';

/// Why the device location could not be used, so the UI can say so and offer
/// the right fix instead of silently showing some other city.
enum LocationIssue { none, serviceDisabled, denied, deniedForever, unavailable }

/// Where the coordinates behind the prayer times came from.
enum LocationSource {
  /// Nothing known yet: no prayer times.
  none,

  /// A fresh fix from the device.
  device,

  /// The last device fix saved on an earlier run.
  saved,

  /// Guessed from the device time zone, without location permission.
  estimated,

  /// A city the user picked by hand; GPS is not read while it is set.
  manual,
}

class PrayerTimeProvider extends ChangeNotifier with WidgetsBindingObserver {
  PrayerTimeProvider({@visibleForTesting bool scheduleAlarms = true})
    : _scheduleAlarms = scheduleAlarms {
    WidgetsBinding.instance.addObserver(this);
    IslamicRemindersService.instance.prePrayerChanged.addListener(
      _onPrePrayerChanged,
    );
    unawaited(_watchLanguage());
    if (_scheduleAlarms) AdhanBackground.onChanged = _onPictureChanged;
  }

  void _onPictureChanged() {
    if (_prayerTimes.isNotEmpty) unawaited(_scheduleMultiDayNotifications());
  }

  void _onPrePrayerChanged() => unawaited(_scheduleMultiDayNotifications());

  // Scheduled athans carry their texts (prayer name, title, Stop / Snooze
  // buttons) in the language of the moment they were set: re-arm them when
  // the app's language changes, or they keep the old one.
  Listenable? _language;
  String? _languageCode;

  Future<void> _watchLanguage() async {
    if (!_scheduleAlarms) return;
    try {
      final box = await Hive.openBox(OnboardingGate.boxName);
      _languageCode = box.get('language') as String?;
      _language = box.listenable(keys: const ['language'])
        ..addListener(_onLanguageChanged);
    } catch (e) {
      debugPrint('Could not watch the app language: $e');
    }
  }

  void _onLanguageChanged() {
    final code = Hive.box(OnboardingGate.boxName).get('language') as String?;
    if (code == _languageCode) return;
    _languageCode = code;
    unawaited(_scheduleMultiDayNotifications());
  }

  // Off in tests, where the notification and alarm plugins are absent.
  final bool _scheduleAlarms;

  // Last location that came from the device, so a later failure (GPS timeout,
  // permission revoked) keeps the user's own city instead of a hardcoded one.
  static const _locationBoxName = 'last_location';

  // The ring/vibrate/silent choice per prayer, kept across app restarts.
  static const soundStatusBoxName = 'prayer_sound_status';

  // A device fix older than this is refreshed when the app comes back.
  static const _refreshAfter = Duration(hours: 3);

  // The OS's last known position is only trusted this long: an older one may
  // be from before the user travelled.
  static const _maxLastKnownAge = Duration(hours: 24);

  // The OS's last known position is used without waiting for a fresh fix
  // when it is at most this old.
  static const _recentFixAge = Duration(minutes: 10);

  List<PrayerTime> _prayerTimes = [];
  // The user's ring/vibrate/silent choice, loaded from [soundStatusBoxName].
  final Map<PrayerType, SoundStatus> _soundStatuses = {};
  bool _soundStatusesLoaded = false;

  // Each prayer's own sound and vibration (PrayerAlertPage), in the same box
  // under these prefixes; a prayer left alone has none saved.
  final Map<AlertTime, AdhanSound> _sounds = {};
  final Set<AlertTime> _vibrationOff = {};

  /// The adhan each time last used, kept while it plays a plain sound.
  final Map<AlertTime, AdhanSound> _lastAdhan = {};
  SoundStatus _sunriseStatus = SoundStatus.silent;
  DateTime? _sunrise;
  static const _soundPrefix = 'sound_';
  static const _vibratePrefix = 'vibrate_';
  static const _adhanPrefix = 'adhan_';
  bool _isLoading = false;
  Timer? _timer;
  Duration _timeRemaining = Duration.zero;

  /// The countdown text, updated every second on its own so that only the
  /// countdown repaints, not every listener of this provider.
  final ValueNotifier<String> countdown = ValueNotifier('00:00:00');
  PrayerTime? _nextPrayer;
  // Empty until a location is known; the UI shows "Locating..." meanwhile, or
  // why the location is unavailable.
  String _currentAddress = '';
  // Coordinates the prayer times were computed for. Alarms use these too.
  Coordinates? _coordinates;
  // Country of [_coordinates]; picks the calculation method and madhab.
  String? _countryCode;
  bool _hasLoadedOnce = false;
  LocationSource _locationSource = LocationSource.none;
  LocationIssue _locationIssue = LocationIssue.none;
  DateTime? _lastFetchAt;
  String? _timeZoneAtFetch;

  List<PrayerTime> get prayerTimes => _prayerTimes;

  bool get isLoading => _isLoading;

  Duration get timeRemaining => _timeRemaining;

  PrayerTime? get nextPrayer => _nextPrayer;

  String get currentAddress => _currentAddress;

  bool get hasLoadedOnce => _hasLoadedOnce;

  LocationSource get locationSource => _locationSource;

  bool get isManualLocation => _locationSource == LocationSource.manual;

  /// Uses [latitude]/[longitude] for prayer times, alarms and Qibla instead
  /// of the device location, until [useDeviceLocation] is called.
  Future<void> setManualLocation({
    required double latitude,
    required double longitude,
    required String name,
    String? countryCode,
  }) async {
    final location = _SavedLocation(
      latitude: latitude,
      longitude: longitude,
      address: name,
      countryCode: countryCode,
      manual: true,
    );
    await _saveLocation(location);
    _applyManual(location);
    _hasLoadedOnce = true;
    _lastFetchAt = DateTime.now();
    notifyListeners();
  }

  /// Back to the device location (asks for permission if needed).
  Future<void> useDeviceLocation() async {
    try {
      final box = await Hive.openBox(_locationBoxName);
      await box.put('manual', false);
    } catch (e) {
      debugPrint('Could not clear manual location: $e');
    }
    if (_locationSource == LocationSource.manual) {
      _locationSource = LocationSource.saved;
    }
    await fetchPrayerTimes();
  }

  void _applyManual(_SavedLocation saved) {
    _locationIssue = LocationIssue.none;
    _locationSource = LocationSource.manual;
    _countryCode = saved.countryCode;
    _setPrayerTimesForCoordinates(Coordinates(saved.latitude, saved.longitude));
    _currentAddress = saved.address ?? '';
  }

  /// Set when the last attempt to read the device location failed. Prayer
  /// times may still come from a saved or estimated location in that case.
  LocationIssue get locationIssue => _locationIssue;

  String get timeRemainingString {
    if (_timeRemaining.isNegative) return "00:00:00";
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String hours = twoDigits(_timeRemaining.inHours);
    String minutes = twoDigits(_timeRemaining.inMinutes.remainder(60));
    String seconds = twoDigits(_timeRemaining.inSeconds.remainder(60));
    return "$hours:$minutes:$seconds";
  }

  /// Fills the Home prayer card before Home is shown: called at launch
  /// (behind the splash), it computes today's times from the saved fix, or
  /// estimates them from the time zone, without reading the GPS or asking
  /// for permission. [fetchPrayerTimes] then refines them from a fresh fix.
  Future<void> preload() async {
    // A real fetch that started (or finished) meanwhile always wins.
    bool superseded() =>
        _prayerTimes.isNotEmpty || _isLoading || _hasLoadedOnce;
    if (superseded()) return;
    try {
      await _loadSoundStatuses();
      final timeZone = await DeviceLocationInfo.timeZoneId();
      final saved = await _loadSavedLocation();
      if (superseded()) return;
      if (saved != null && saved.manual) {
        _applyManual(saved);
        notifyListeners();
        return;
      }
      if (saved != null &&
          (saved.timeZone == null ||
              timeZone == null ||
              saved.timeZone == timeZone)) {
        _locationSource = LocationSource.saved;
        _countryCode =
            saved.countryCode ??
            DeviceLocationInfo.countryFromTimeZone(timeZone);
        _setPrayerTimesForCoordinates(
          Coordinates(saved.latitude, saved.longitude),
        );
        _currentAddress =
            saved.address ??
            DeviceLocationInfo.nearestCityName(
              saved.latitude,
              saved.longitude,
            ) ??
            '';
        notifyListeners();
        return;
      }
      final estimate = DeviceLocationInfo.estimateFromTimeZone(timeZone);
      if (estimate == null) return;
      _locationSource = LocationSource.estimated;
      _countryCode = estimate.countryCode;
      _setPrayerTimesForCoordinates(
        Coordinates(estimate.latitude, estimate.longitude),
      );
      _currentAddress = estimate.cityName;
      notifyListeners();
    } catch (e) {
      debugPrint('Could not preload prayer times: $e');
    }
  }

  /// Loads the location and computes prayer times. With [askPermission]
  /// false the permission dialog is never shown, for refreshes the user did
  /// not ask for.
  Future<void> fetchPrayerTimes({bool askPermission = true}) async {
    if (_isLoading) return;
    _isLoading = true;
    notifyListeners();

    String? timeZone;
    try {
      await _loadSoundStatuses();
      timeZone = await DeviceLocationInfo.timeZoneId();
      final saved = await _loadSavedLocation();
      if (saved != null && saved.manual) {
        _applyManual(saved);
        return;
      }
      // Waiting for a fresh fix can take up to the 15 s time limit (indoors,
      // no network location). Show the times for the last saved fix meanwhile
      // instead of a spinner on every launch.
      if (_prayerTimes.isEmpty) await _showSavedLocationWhileLocating(timeZone);
      final position = await _determinePosition(askPermission: askPermission);
      await _useDevicePosition(position, timeZone);
    } on _LocationException catch (e) {
      debugPrint('Location unavailable: ${e.issue}');
      _locationIssue = e.issue;
      await _useFallbackLocation(timeZone);
    } catch (e) {
      debugPrint('Error fetching prayer times: $e');
      _locationIssue = LocationIssue.unavailable;
      await _useFallbackLocation(timeZone);
    } finally {
      _timeZoneAtFetch = timeZone;
      _lastFetchAt = DateTime.now();
      _hasLoadedOnce = true;
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Shows the system location dialog the first time only, once Home is
  /// on top (the startup queue calls it before waiting for the Home ad). Later launches
  /// never prompt by themselves: Home offers "Retry" instead. True when the
  /// dialog was shown.
  Future<bool> askLocationIfNeeded() async {
    try {
      if (_locationSource == LocationSource.manual) return false;
      if (!await Geolocator.isLocationServiceEnabled()) return false;
      if (await Geolocator.checkPermission() != LocationPermission.denied) {
        return false;
      }
      final box = await Hive.openBox(_locationBoxName);
      if (box.get('permission_asked') == true) return false;
      await box.put('permission_asked', true);
      for (var i = 0; i < 100 && _isLoading; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 200));
      }
      await fetchPrayerTimes();
      return true;
    } catch (e) {
      debugPrint('Location prompt failed: $e');
      return false;
    }
  }

  /// Opens the system screen that fixes [locationIssue]: location settings
  /// when location is off, app settings when permission is permanently
  /// denied, otherwise asks again.
  Future<void> resolveLocationIssue() async {
    switch (_locationIssue) {
      case LocationIssue.serviceDisabled:
        await Geolocator.openLocationSettings();
        break;
      case LocationIssue.deniedForever:
        await Geolocator.openAppSettings();
        break;
      case LocationIssue.none:
      case LocationIssue.denied:
      case LocationIssue.unavailable:
        await fetchPrayerTimes();
        break;
    }
    // Coming back from Settings is handled in didChangeAppLifecycleState.
  }

  Future<void> _useDevicePosition(Position position, String? timeZone) async {
    // The user picked a city while the fix was being read.
    if (_locationSource == LocationSource.manual) return;
    _locationIssue = LocationIssue.none;
    _locationSource = LocationSource.device;
    final saved = await _loadSavedLocation();
    final nearSaved =
        saved != null &&
        Geolocator.distanceBetween(
              saved.latitude,
              saved.longitude,
              position.latitude,
              position.longitude,
            ) <
            10000;
    _countryCode =
        (nearSaved ? saved.countryCode : null) ??
        DeviceLocationInfo.countryFromTimeZone(timeZone);
    _setPrayerTimesForCoordinates(
      Coordinates(position.latitude, position.longitude),
    );
    // Until reverse geocoding answers (or when offline), the saved name is
    // right if the user has not moved far.
    // Until reverse geocoding answers (or when it cannot, e.g. offline), the
    // saved name is right if the user has not moved far; else the nearest
    // known city; else nothing, which the UI shows as a dash. Never raw
    // coordinates.
    _currentAddress = nearSaved && saved.address != null
        ? saved.address!
        : DeviceLocationInfo.nearestCityName(
                position.latitude,
                position.longitude,
              ) ??
              '';
    await _saveLocation(
      _SavedLocation(
        latitude: position.latitude,
        longitude: position.longitude,
        address: nearSaved ? saved.address : null,
        countryCode: _countryCode,
        timeZone: timeZone,
      ),
    );
    unawaited(
      _reverseGeocode(position.latitude, position.longitude, save: true),
    );
  }

  /// Puts up the prayer times for the saved fix while a fresh one is being
  /// read, if the user is still in the time zone it was saved in.
  Future<void> _showSavedLocationWhileLocating(String? timeZone) async {
    final saved = await _loadSavedLocation();
    if (saved == null) return;
    if (saved.timeZone != null &&
        timeZone != null &&
        saved.timeZone != timeZone) {
      return;
    }
    _locationSource = LocationSource.saved;
    _countryCode =
        saved.countryCode ?? DeviceLocationInfo.countryFromTimeZone(timeZone);
    _setPrayerTimesForCoordinates(Coordinates(saved.latitude, saved.longitude));
    _currentAddress =
        saved.address ??
        DeviceLocationInfo.nearestCityName(saved.latitude, saved.longitude) ??
        '';
    notifyListeners();
  }

  /// Without a device fix: keep this session's fix, else the saved one if the
  /// user is still in the same time zone, else estimate from the time zone.
  /// Times for a hardcoded city would be wrong for most users, and alarms
  /// would ring at the wrong times.
  Future<void> _useFallbackLocation(String? timeZone) async {
    if (_locationSource == LocationSource.manual) return;
    if (_locationSource == LocationSource.device &&
        _coordinates != null &&
        (timeZone == null || timeZone == _timeZoneAtFetch)) {
      return;
    }

    final saved = await _loadSavedLocation();
    final estimate = DeviceLocationInfo.estimateFromTimeZone(timeZone);
    final savedStillValid =
        saved != null &&
        (saved.timeZone == null ||
            timeZone == null ||
            saved.timeZone == timeZone);

    if (saved != null && (savedStillValid || estimate == null)) {
      _locationSource = LocationSource.saved;
      _countryCode =
          saved.countryCode ?? DeviceLocationInfo.countryFromTimeZone(timeZone);
      _setPrayerTimesForCoordinates(
        Coordinates(saved.latitude, saved.longitude),
      );
      _currentAddress =
          saved.address ??
          DeviceLocationInfo.nearestCityName(saved.latitude, saved.longitude) ??
          '';
      if (saved.address == null) {
        unawaited(_reverseGeocode(saved.latitude, saved.longitude, save: true));
      }
      return;
    }

    if (estimate != null) {
      _locationSource = LocationSource.estimated;
      _countryCode = estimate.countryCode;
      _setPrayerTimesForCoordinates(
        Coordinates(estimate.latitude, estimate.longitude),
      );
      _currentAddress = estimate.cityName;
      // A localized "City, Country" when the network allows; never saved, so
      // it does not pass for a real fix later.
      unawaited(
        _reverseGeocode(estimate.latitude, estimate.longitude, save: false),
      );
      return;
    }

    if (_locationSource != LocationSource.device) {
      _locationSource = LocationSource.none;
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    if (_isLoading || !_hasLoadedOnce) return;
    unawaited(_refreshOnResume());
  }

  /// Back in the app: refresh when the user may have moved (time zone
  /// changed, or the fix is hours old), when the day changed, or when
  /// location may have been turned on in Settings. Never prompts: a
  /// permission dialog itself pauses and resumes the app, which would loop.
  Future<void> _refreshOnResume() async {
    final timeZone = await DeviceLocationInfo.timeZoneId();
    final lastFetch = _lastFetchAt;
    final now = DateTime.now();
    final timeZoneChanged = timeZone != null && timeZone != _timeZoneAtFetch;
    final dayChanged =
        lastFetch == null || !DateUtils.isSameDay(lastFetch, now);
    final stale =
        lastFetch == null || now.difference(lastFetch) > _refreshAfter;

    if (_locationSource == LocationSource.manual) {
      if (dayChanged) await fetchPrayerTimes(askPermission: false);
      return;
    }
    if (timeZoneChanged || dayChanged || stale) {
      await fetchPrayerTimes(askPermission: false);
      return;
    }
    // The place name failed earlier (e.g. offline): try again.
    final coordinates = _coordinates;
    if (_currentAddress.isEmpty && coordinates != null) {
      unawaited(
        _reverseGeocode(
          coordinates.latitude,
          coordinates.longitude,
          save: _locationSource != LocationSource.estimated,
        ),
      );
    }
    if (_locationSource != LocationSource.device &&
        await _canReadLocationWithoutPrompt()) {
      await fetchPrayerTimes(askPermission: false);
    }
  }

  Future<bool> _canReadLocationWithoutPrompt() async {
    if (!await Geolocator.isLocationServiceEnabled()) return false;
    final permission = await Geolocator.checkPermission();
    return permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse;
  }

  void _setPrayerTimesForCoordinates(Coordinates coordinates) {
    _coordinates = coordinates;
    final params = prayerParametersFor(coordinates, _countryCode);

    final date = DateComponents.from(DateTime.now());
    final prayerTimesData = PrayerTimes(coordinates, date, params);

    // Keep the user's ring/vibrate/silent choice across recomputes.
    _prayerTimes = _convertToList(prayerTimesData);
    _sunrise = prayerTimesData.sunrise;

    _updateCurrentAndNextPrayer();
    if (_scheduleAlarms) {
      InAppPrayerScheduler.instance.schedule(_prayerTimes);
      // Azkar reminders follow Fajr and Asr at this place.
      unawaited(
        IslamicRemindersService.instance.syncAzkarFor(
          coordinates,
          _countryCode,
        ),
      );
    }
    _scheduleMultiDayNotifications(); // Lập lịch cho nhiều ngày
    _startTimer();
  }

  List<PrayerTime> _convertToList(PrayerTimes data) {
    PrayerTime prayer(PrayerType type, DateTime time) =>
        PrayerTime(type: type, time: time, soundStatus: soundStatusOf(type));
    return [
      prayer(PrayerType.fajr, data.fajr),
      prayer(PrayerType.dhuhr, data.dhuhr),
      prayer(PrayerType.asr, data.asr),
      prayer(PrayerType.maghrib, data.maghrib),
      prayer(PrayerType.isha, data.isha),
    ];
  }

  /// The ring/vibrate/silent choice for [type]; ring until the user changes it.
  SoundStatus soundStatusOf(PrayerType type) =>
      _soundStatuses[type] ?? SoundStatus.ring;

  /// [soundStatusOf] for sunrise too, which is off until the user turns it on.
  SoundStatus alertStatusOf(AlertTime time) =>
      time.prayer == null ? _sunriseStatus : soundStatusOf(time.prayer!);

  /// What [time] plays when its sound is on. No adhan is called at sunrise,
  /// so it starts with the plain sound.
  AdhanSound soundOf(AlertTime time) =>
      _sounds[time] ??
      (time.prayer == null ? AdhanSound.ding : AdhanSound.standard);

  /// The adhan [time] plays, or goes back to from a plain sound.
  AdhanSound adhanOf(AlertTime time) {
    final now = soundOf(time);
    return now.isAdhan ? now : _lastAdhan[time] ?? AdhanSound.standard;
  }

  bool vibratesFor(AlertTime time) => !_vibrationOff.contains(time);

  /// Today's clock time of [time]; null until the place is known.
  DateTime? timeOf(AlertTime time) => time.prayer == null
      ? _sunrise
      : prayerTimes.where((p) => p.type == time.prayer).firstOrNull?.time;

  Future<void> _loadSoundStatuses() async {
    if (_soundStatusesLoaded) return;
    try {
      final box = await Hive.openBox(soundStatusBoxName);
      for (final type in PrayerType.values) {
        final saved = box.get(type.name);
        final status = SoundStatus.values.where((s) => s.name == saved);
        if (status.isNotEmpty) _soundStatuses[type] = status.first;
      }
      final sunrise = box.get(AlertTime.sunrise.name);
      _sunriseStatus =
          SoundStatus.values.where((s) => s.name == sunrise).firstOrNull ??
          _sunriseStatus;
      for (final time in AlertTime.values) {
        final sound = AdhanSound.byAsset(box.get('$_soundPrefix${time.name}'));
        if (sound != null) _sounds[time] = sound;
        final adhan = AdhanSound.byAsset(box.get('$_adhanPrefix${time.name}'));
        if (adhan != null) _lastAdhan[time] = adhan;
        if (box.get('$_vibratePrefix${time.name}') == false) {
          _vibrationOff.add(time);
        }
      }
      _soundStatusesLoaded = true;
    } catch (e) {
      debugPrint('Could not read prayer sound status: $e');
    }
  }

  Future<void> _saveSoundStatus(String key, SoundStatus status) async {
    try {
      final box = await Hive.openBox(soundStatusBoxName);
      await box.put(key, status.name);
    } catch (e) {
      debugPrint('Could not save prayer sound status: $e');
    }
  }

  void _updateCurrentAndNextPrayer() {
    final now = DateTime.now();
    try {
      _nextPrayer = _prayerTimes.firstWhere((p) => p.time.isAfter(now));
    } catch (_) {
      _nextPrayer = _calculateTomorrowFajr();
    }
    if (_nextPrayer != null) {
      _timeRemaining = _nextPrayer!.time.difference(now);
      countdown.value = timeRemainingString;
    }

    for (int i = 0; i < _prayerTimes.length; i++) {
      final p = _prayerTimes[i];
      final nextP = (i < _prayerTimes.length - 1) ? _prayerTimes[i + 1] : null;
      bool isCurrent = false;
      if (nextP != null) {
        isCurrent = now.isAfter(p.time) && now.isBefore(nextP.time);
      } else {
        isCurrent = now.isAfter(p.time);
      }
      _prayerTimes[i] = PrayerTime(
        type: p.type,
        time: p.time,
        isCurrent: isCurrent,
        soundStatus: p.soundStatus,
      );
    }
  }

  PrayerTime _calculateTomorrowFajr() {
    final coordinates = _coordinates;
    if (coordinates == null) {
      return PrayerTime(
        type: PrayerType.fajr,
        time: DateTime.now().add(const Duration(hours: 5)), // Fallback
        soundStatus: SoundStatus.ring,
      );
    }
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    final params = prayerParametersFor(coordinates, _countryCode);
    final prayerTimesData = PrayerTimes(
      coordinates,
      DateComponents.from(tomorrow),
      params,
    );
    return PrayerTime(
      type: PrayerType.fajr,
      time: prayerTimesData.fajr,
      soundStatus: soundStatusOf(PrayerType.fajr),
    );
  }

  Future<void> _scheduleMultiDayNotifications() async {
    final coordinates = _coordinates;
    if (coordinates == null || !_scheduleAlarms) return;
    final notificationService = NotificationService();
    // Do not cancel all every time to avoid clearing pending alarms unnecessarily
    // await notificationService.cancelAllNotifications();

    final params = prayerParametersFor(coordinates, _countryCode);
    final reminders = IslamicRemindersService.instance;
    var preMinutes = 0;
    final AppLocalizations l10n;
    try {
      final box = await Hive.openBox(OnboardingGate.boxName);
      preMinutes = IslamicRemindersService.prePrayerMinutesIn(box);
    } catch (e) {
      debugPrint('Could not read pre-prayer reminder setting: $e');
    }
    // Always: the athan's notification and screen texts need it too. It
    // used to be looked up only with the pre-prayer reminder on (off by
    // default), so most users' athan fell back to native's built-in texts.
    l10n = appLocalizations();

    // Lập lịch cho 7 ngày tới để đảm bảo ngay cả khi kill app lâu ngày vẫn có báo thức
    for (int i = 0; i < 7; i++) {
      final date = DateTime.now().add(Duration(days: i));
      final prayerTimesData = PrayerTimes(
        coordinates,
        DateComponents.from(date),
        params,
      );
      final dailyPrayers = _convertToList(prayerTimesData);

      for (var prayer in dailyPrayers) {
        // Unique ID cho mỗi ngày
        final id = prayer.type.index + (i * 10);
        final preId = IslamicRemindersService.prePrayerIdFor(
          i,
          prayer.type.index,
        );
        final preAt = prayer.time.subtract(Duration(minutes: preMinutes));
        try {
          await notificationService.cancelNotification(preId);
          if (preMinutes > 0 &&
              prayer.soundStatus != SoundStatus.silent &&
              preAt.isAfter(DateTime.now())) {
            final name = _localizedPrayerName(l10n, prayer.type);
            await notificationService.scheduleOnce(
              id: preId,
              title: l10n.prePrayerTitle(name, preMinutes),
              body: l10n.prePrayerBody,
              at: preAt,
              details: reminders.detailsFor(l10n),
            );
          }
        } catch (e) {
          debugPrint('Pre-prayer reminder failed: $e');
        }
        if (prayer.soundStatus == SoundStatus.silent) {
          // Turned off: drop any alarm scheduled earlier for this prayer.
          await notificationService.cancelPrayerAlarm(id);
          continue;
        }
        if (PrayerAlarmSchedulePolicy.isSchedulable(
          prayer.time,
          DateTime.now(),
        )) {
          final localized = _localizedPrayerName(l10n, prayer.type);
          await notificationService.scheduleNotification(
            id: id,
            title: prayer.name,
            // Under the title in the expanded notification.
            body: l10n.prayerAlarmDefaultQuote,
            scheduledDate: prayer.time,
            payload: prayer.name,
            vibrateOnly: prayer.soundStatus == SoundStatus.vibrate,
            vibrate: vibratesFor(AlertTime.of(prayer.type)),
            soundAsset: soundOf(AlertTime.of(prayer.type)).asset,
            prayerNameLocalized: localized,
            alarmTitle: l10n.prayerTimeArrived(localized),
            dismissLabel: l10n.alarmStop,
            snoozeLabel: l10n.snoozeMinutes(10),
            vibrateLabel: l10n.alarmVibrateOnly,
            // Shown on the adhan screen (native used to fill in a Vietnamese
            // quote for everyone).
            quote: l10n.prayerAlarmDefaultQuote,
          );
        }
      }

      const sunrise = AlertTime.sunrise;
      final sunriseId = sunrise.alarmIndex + (i * 10);
      if (_sunriseStatus == SoundStatus.silent) {
        await notificationService.cancelPrayerAlarm(sunriseId);
      } else {
        // Past times are skipped in there.
        await notificationService.scheduleNotification(
          id: sunriseId,
          title: sunrise.alarmName,
          body: l10n.prayerAlertSunriseBody,
          scheduledDate: prayerTimesData.sunrise,
          payload: sunrise.alarmName,
          vibrateOnly: _sunriseStatus == SoundStatus.vibrate,
          vibrate: vibratesFor(sunrise),
          soundAsset: soundOf(sunrise).asset,
          prayerNameLocalized: l10n.prayerAlertSunrise,
          alarmTitle: l10n.prayerAlertSunriseTitle,
          dismissLabel: l10n.alarmStop,
          snoozeLabel: l10n.snoozeMinutes(10),
          vibrateLabel: l10n.alarmVibrateOnly,
          quote: l10n.prayerAlertSunriseBody,
        );
      }
    }

    // After the week above: native goes on from here without the app.
    await notificationService.saveAdhanPlan((soundAsset) {
      final times = AdhanPlan.times(
        coordinates: coordinates,
        params: params,
        from: DateTime.now(),
      );
      return AdhanPlan.encode(
        soundAsset: soundAsset,
        quote: l10n.prayerAlarmDefaultQuote,
        body: l10n.prayerAlarmDefaultQuote,
        dismissLabel: l10n.alarmStop,
        snoozeLabel: l10n.snoozeMinutes(10),
        vibrateLabel: l10n.alarmVibrateOnly,
        prayers: [
          for (final type in PrayerType.values)
            if (soundStatusOf(type) != SoundStatus.silent)
              AdhanPlanPrayer(
                index: type.index,
                name: PrayerTime(type: type, time: DateTime.now()).name,
                localizedName: _localizedPrayerName(l10n, type),
                alarmTitle: l10n.prayerTimeArrived(
                  _localizedPrayerName(l10n, type),
                ),
                vibrateOnly: soundStatusOf(type) == SoundStatus.vibrate,
                vibrate: vibratesFor(AlertTime.of(type)),
                soundAsset: soundOf(AlertTime.of(type)).asset,
                picture: AdhanBackground.current(type.name),
                prayedLabel: l10n.markAsPrayed(
                  _localizedPrayerName(l10n, type),
                ),
                times: times[type]!,
              ),
          if (_sunriseStatus != SoundStatus.silent)
            AdhanPlanPrayer(
              index: AlertTime.sunrise.alarmIndex,
              name: AlertTime.sunrise.alarmName,
              localizedName: l10n.prayerAlertSunrise,
              alarmTitle: l10n.prayerAlertSunriseTitle,
              vibrateOnly: _sunriseStatus == SoundStatus.vibrate,
              vibrate: vibratesFor(AlertTime.sunrise),
              soundAsset: soundOf(AlertTime.sunrise).asset,
              picture: AdhanBackground.current(AlertTime.sunrise.name),
              times: AdhanPlan.sunriseTimes(
                coordinates: coordinates,
                params: params,
                from: DateTime.now(),
              ),
            ),
        ],
      );
    });
  }

  static String _localizedPrayerName(AppLocalizations l10n, PrayerType type) =>
      switch (type) {
        PrayerType.fajr => l10n.fajr,
        PrayerType.dhuhr => l10n.dhuhr,
        PrayerType.asr => l10n.asr,
        PrayerType.maghrib => l10n.maghrib,
        PrayerType.isha => l10n.isha,
      };

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final now = DateTime.now();
      if (_nextPrayer != null) {
        _timeRemaining = _nextPrayer!.time.difference(now);
        if (_timeRemaining.isNegative) {
          _updateCurrentAndNextPrayer();
          notifyListeners();
        } else {
          // Home's sun turns gold as it rises.
          final sunrise = _sunrise;
          if (sunrise != null &&
              !sunrise.isAfter(now) &&
              now.difference(sunrise) < const Duration(seconds: 2)) {
            notifyListeners();
          }
        }
        countdown.value = timeRemainingString;
      }
    });
  }

  /// One choice for all five prayers (onboarding: "how should prayer times
  /// alert you?").
  Future<void> setAllSoundStatuses(SoundStatus status) =>
      setSoundStatuses({for (final t in PrayerType.values) t: status});

  /// Saves how [time] alerts (PrayerAlertPage) and reschedules the alarms
  /// once. Choosing a [sound] also turns the sound on.
  Future<void> setAlert(
    AlertTime time, {
    SoundStatus? status,
    AdhanSound? sound,
    bool? vibrate,
  }) async {
    await _loadSoundStatuses();
    var changed = false;
    if (sound != null && sound != soundOf(time)) {
      _lastAdhan[time] = sound.isAdhan ? sound : adhanOf(time);
      _sounds[time] = sound;
      changed = true;
    }
    if (vibrate != null && vibrate != vibratesFor(time)) {
      vibrate ? _vibrationOff.remove(time) : _vibrationOff.add(time);
      changed = true;
    }
    final next = status ?? (sound == null ? null : SoundStatus.ring);
    final sunriseChanged =
        time == AlertTime.sunrise && next != null && next != _sunriseStatus;
    if (sunriseChanged) _sunriseStatus = next;
    if (changed || sunriseChanged) {
      notifyListeners();
      if (sunriseChanged) await _saveSoundStatus(time.name, next);
      try {
        final box = await Hive.openBox(soundStatusBoxName);
        await box.put('$_soundPrefix${time.name}', soundOf(time).asset);
        await box.put('$_vibratePrefix${time.name}', vibratesFor(time));
        await box.put('$_adhanPrefix${time.name}', adhanOf(time).asset);
      } catch (e) {
        debugPrint('Could not save the alert of ${time.name}: $e');
      }
    }
    final prayer = time.prayer;
    if (prayer != null && next != null && next != soundStatusOf(prayer)) {
      // Reschedules with the changes above too.
      await setSoundStatuses({prayer: next});
    } else if ((changed || sunriseChanged) && _prayerTimes.isNotEmpty) {
      await _scheduleMultiDayNotifications();
    }
  }

  /// Saves [changes] and reschedules the alarms once.
  Future<void> setSoundStatuses(Map<PrayerType, SoundStatus> changes) async {
    await _loadSoundStatuses();
    final changed = {
      for (final e in changes.entries)
        if (soundStatusOf(e.key) != e.value) e.key: e.value,
    };
    if (changed.isEmpty) return;
    for (final e in changed.entries) {
      _soundStatuses[e.key] = e.value;
      final index = _prayerTimes.indexWhere((p) => p.type == e.key);
      if (index != -1) {
        final p = _prayerTimes[index];
        _prayerTimes[index] = PrayerTime(
          type: p.type,
          time: p.time,
          isCurrent: p.isCurrent,
          soundStatus: e.value,
        );
      }
    }
    if (_nextPrayer != null && changed.containsKey(_nextPrayer!.type)) {
      _updateCurrentAndNextPrayer();
    }
    notifyListeners();
    for (final e in changed.entries) {
      await _saveSoundStatus(e.key.name, e.value);
    }
    if (_prayerTimes.isEmpty) return;
    if (_scheduleAlarms) {
      InAppPrayerScheduler.instance.schedule(_prayerTimes);
    }
    await _scheduleMultiDayNotifications();
  }

  /// "Vibrate only for this prayer" tapped on an athan (alarm screen or
  /// notification) while the app was closed: native kept the choice, saved
  /// here as that prayer's setting. Called at start and on each resume.
  Future<void> applyVibrateChoicesFromAlarms() async {
    final names = await PrayerAlarmMethodChannel().takePendingVibratePrayers();
    if (names.isEmpty) return;
    for (final time in AlertTime.values) {
      if (!names.contains(time.name)) continue;
      await setAlert(time, status: SoundStatus.vibrate, vibrate: true);
    }
  }

  Future<void> _reverseGeocode(
    double latitude,
    double longitude, {
    required bool save,
  }) async {
    try {
      await setLocaleIdentifier(_appLanguage());
      final placemarks = await placemarkFromCoordinates(latitude, longitude);
      if (placemarks.isEmpty) return;
      final place = placemarks[0];
      final city = [
        place.locality,
        place.subAdministrativeArea,
        place.administrativeArea,
      ].firstWhere((p) => p != null && p.trim().isNotEmpty, orElse: () => '');
      final address = [
        city,
        place.country,
      ].where((p) => p != null && p.trim().isNotEmpty).join(', ');
      // Ignore an answer for coordinates we have since moved away from.
      final current = _coordinates;
      if (current == null ||
          current.latitude != latitude ||
          current.longitude != longitude) {
        return;
      }
      if (address.isNotEmpty) _currentAddress = address;

      final country = place.isoCountryCode;
      if (country != null &&
          country.isNotEmpty &&
          country.toUpperCase() != _countryCode?.toUpperCase()) {
        // The time zone guessed the country wrong (e.g. a shared time zone):
        // recompute with this country's calculation method.
        _countryCode = country;
        _setPrayerTimesForCoordinates(current);
      }
      notifyListeners();

      if (save) {
        await _saveLocation(
          _SavedLocation(
            latitude: latitude,
            longitude: longitude,
            address: address.isEmpty ? null : address,
            countryCode: _countryCode,
            timeZone: _timeZoneAtFetch ?? await DeviceLocationInfo.timeZoneId(),
          ),
        );
      }
    } catch (e) {
      debugPrint('Reverse geocoding failed: $e');
    }
  }

  /// Place names in the app's language rather than the phone's.
  String _appLanguage() {
    try {
      if (Hive.isBoxOpen(OnboardingGate.boxName)) {
        final language = Hive.box(OnboardingGate.boxName).get('language');
        if (language is String && language.isNotEmpty) return language;
      }
    } catch (_) {}
    return WidgetsBinding.instance.platformDispatcher.locale.languageCode;
  }

  Future<_SavedLocation?> _loadSavedLocation() async {
    try {
      final box = await Hive.openBox(_locationBoxName);
      final lat = box.get('lat');
      final lng = box.get('lng');
      if (lat is! double || lng is! double) return null;
      String? text(String key) {
        final value = box.get(key);
        return value is String && value.isNotEmpty ? value : null;
      }

      return _SavedLocation(
        latitude: lat,
        longitude: lng,
        address: text('address'),
        countryCode: text('country'),
        timeZone: text('timeZone'),
        manual: box.get('manual') == true,
      );
    } catch (e) {
      debugPrint('Could not read saved location: $e');
      return null;
    }
  }

  Future<void> _saveLocation(_SavedLocation location) async {
    try {
      final box = await Hive.openBox(_locationBoxName);
      await box.putAll({
        'lat': location.latitude,
        'lng': location.longitude,
        'address': location.address,
        'country': location.countryCode,
        'timeZone': location.timeZone,
        'manual': location.manual,
        'savedAt': DateTime.now().millisecondsSinceEpoch,
      });
    } catch (e) {
      debugPrint('Could not save location: $e');
    }
  }

  Future<Position> _determinePosition({required bool askPermission}) async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw const _LocationException(LocationIssue.serviceDisabled);
    }
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied && askPermission) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied) {
      throw const _LocationException(LocationIssue.denied);
    }
    if (permission == LocationPermission.deniedForever) {
      throw const _LocationException(LocationIssue.deniedForever);
    }
    // A fix the OS got in the last few minutes is as good as a new one and
    // saves the wait for a fresh fix.
    try {
      final recent = await Geolocator.getLastKnownPosition();
      if (recent != null &&
          DateTime.now().difference(recent.timestamp) < _recentFixAge) {
        return recent;
      }
    } catch (_) {
      // No cached fix: ask for a fresh one below.
    }
    try {
      // City-level accuracy is enough for prayer times, and unlike high
      // accuracy it does not make Google prompt for "Location Accuracy" on
      // every request. Geolocator falls back to Android's LocationManager on
      // devices without Google Play services.
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.low,
        timeLimit: const Duration(seconds: 15),
      );
    } catch (e) {
      // No fresh fix in time (indoors, flaky network location): the position
      // the OS last saw is still the user's city, unless it is old enough
      // that they may have travelled since.
      final last = await Geolocator.getLastKnownPosition();
      if (last != null &&
          DateTime.now().difference(last.timestamp) < _maxLastKnownAge) {
        return last;
      }
      debugPrint('No current or recent last known position: $e');
      throw const _LocationException(LocationIssue.unavailable);
    }
  }

  /// Every visible change (times, address, next prayer) also goes to the
  /// home screen widget.
  @override
  void notifyListeners() {
    super.notifyListeners();
    _pushHomeWidget();
  }

  // Days of prayer times handed to the home screen widget, so it keeps
  // working when the app is not opened for a while.
  static const _homeWidgetDays = 30;

  void _pushHomeWidget() {
    final coordinates = _coordinates;
    if (!_scheduleAlarms || coordinates == null) return;
    try {
      final l10n = _localizations(_appLanguage());
      final params = prayerParametersFor(coordinates, _countryCode);
      final names = {
        PrayerType.fajr: l10n.fajr,
        PrayerType.dhuhr: l10n.dhuhr,
        PrayerType.asr: l10n.asr,
        PrayerType.maghrib: l10n.maghrib,
        PrayerType.isha: l10n.isha,
      };
      final today = DateTime.now();
      final days = [
        for (var i = 0; i < _homeWidgetDays; i++)
          [
            for (final prayer in _convertToList(
              PrayerTimes(
                coordinates,
                DateComponents.from(today.add(Duration(days: i))),
                params,
              ),
            ))
              HomeWidgetPrayer(name: names[prayer.type]!, time: prayer.time),
          ],
      ];
      unawaited(
        RamadanService.instance.syncSuhoor([
          for (final d in days) d.first.time,
        ]),
      );
      unawaited(
        HomeWidgetService.instance.update(
          l10n: l10n,
          location: _currentAddress,
          days: days,
        ),
      );
    } catch (e) {
      debugPrint('Could not prepare the home widget: $e');
    }
  }

  AppLocalizations _localizations(String languageCode) {
    final parts = languageCode.split(RegExp('[-_]'));
    try {
      return lookupAppLocalizations(
        Locale(parts.first, parts.length > 1 ? parts[1] : null),
      );
    } on FlutterError {
      try {
        return lookupAppLocalizations(Locale(parts.first));
      } on FlutterError {
        return lookupAppLocalizations(const Locale('en'));
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    IslamicRemindersService.instance.prePrayerChanged.removeListener(
      _onPrePrayerChanged,
    );
    _language?.removeListener(_onLanguageChanged);
    _timer?.cancel();
    countdown.dispose();
    if (_scheduleAlarms) InAppPrayerScheduler.instance.cancelAll();
    super.dispose();
  }
}

class _SavedLocation {
  const _SavedLocation({
    required this.latitude,
    required this.longitude,
    this.address,
    this.countryCode,
    this.timeZone,
    this.manual = false,
  });

  final bool manual;
  final double latitude;
  final double longitude;
  final String? address;
  final String? countryCode;
  final String? timeZone;
}

class _LocationException implements Exception {
  const _LocationException(this.issue);

  final LocationIssue issue;
}
