import 'dart:async';

import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../features/home/domain/entities/prayer_time.dart';
import 'app_skin.dart';
import 'compass_theme.dart';
import '../services/premium_service.dart';
import '../prayer_alarm/adhan_background.dart';

/// Holds the selected app skin and which skins are unlocked.
///
/// AppColors reads [current], so a skin change rebuilds every widget (see
/// [select]) instead of threading the skin through each screen.
class SkinController extends ChangeNotifier {
  SkinController._();

  static final SkinController instance = SkinController._();

  static const String _boxName = 'skin_box';
  static const String _selectedKey = 'selected_skin';
  static const String _unlockedKey = 'unlocked_skins';
  static const String _trialsKey = 'trials';
  static const String _giftsKey = 'gift_trials';
  static const String _ramadanAutoKey = 'ramadan_auto_year';
  static const String _beforeRamadanKey = 'skin_before_ramadan';
  static const String _titleFrameKey = 'title_frame';
  static const String _compassKey = 'compass_skin';
  static const String _ownedCompassesKey = 'owned_compasses';
  static const String _ownedAdhanKey = 'owned_adhan_backgrounds';

  /// Old free launch trial (it opened everything); removed, the key is
  /// only cleared.
  static const String _launchTrialKey = 'launch_trial_start';
  static const String _skinsSeenKey = 'skins_seen';

  /// Default ornamental frame around the surah title (see TitleFrame).
  static const int defaultTitleFrame = 2;

  /// Clock used for trials and the Ramadan check (replaceable in tests).
  @visibleForTesting
  static DateTime Function() clock = DateTime.now;

  /// How long one rewarded ad unlocks a single skin or bead; main() sets it
  /// from `RemoteConfigService.rewardedSkinTrial` (24 h).
  /// Buying Premium opens everything for good.
  static Duration trialDuration = const Duration(hours: 24);

  /// Shared with IAPService: set when Premium Themes or the bundle is bought.
  static const String iapBoxName = 'iap_box';
  static const String premiumKey = 'premium_themes_purchased';

  /// The skin painted now, read by AppColors on every build. For the
  /// prayer-time skin it is the skin of the current prayer period.
  static AppSkin current = AppSkins.emerald;

  /// Today's prayer times, for the prayer-time skin (main() wires it to
  /// PrayerTimeProvider). Without them fixed clock hours are used.
  static List<PrayerTime> Function()? prayerTimes;

  /// The skin the user picked (the prayer-time skin itself, not its period).
  AppSkin _selected = AppSkins.emerald;

  String get selectedId => _selected.id;

  Timer? _periodTimer;

  Box? _box;
  final Set<String> _unlocked = {};

  /// Trial key (skin id, or `bead_<level>`) -> end of its ad trial.
  final Map<String, DateTime> _trials = {};

  /// Trials won on the gift wheel: these may be longer than [trialDuration],
  /// up to [maxGift].
  final Set<String> _gifts = {};
  static const Duration maxGift = Duration(days: 3);
  Timer? _expiryTimer;
  bool _isPremium = false;

  /// Owns every skin: bought them, or has Quran Pro Premium.
  bool get isPremium => _isPremium || PremiumService.instance.isPremium;

  bool _listensToPremium = false;

  bool _skinsSeen = true;

  /// Whether the skins page was opened once; until then Home highlights
  /// its theme button with a "NEW" tag.
  bool get skinsSeen => _skinsSeen;

  void markSkinsSeen() {
    if (_skinsSeen) return;
    _skinsSeen = true;
    _box?.put(_skinsSeenKey, true);
    notifyListeners();
  }

  int _titleFrame = defaultTitleFrame;

  /// Frame style around the surah title in the reader. Free to change.
  int get titleFrame => _titleFrame;

  void setTitleFrame(int style) {
    if (_titleFrame == style) return;
    _titleFrame = style;
    _box?.put(_titleFrameKey, style);
    notifyListeners();
  }

  AppSkin get skin => current;

  /// Whether the standalone compasses are offered (set by main()
  /// from `RemoteConfigService.compassSkinsOn`). Off: the compass always
  /// follows the app skin.
  static bool compassSkinsEnabled = false;

  String? _compassId;
  final Set<String> _ownedCompasses = {};

  /// The standalone compass picked, or null when the compass follows the
  /// app skin. Kept while its trial is over, so [compassTheme] falls back
  /// without forgetting the choice.
  String? get compassId => _compassId;

  /// The standalone compass in use, if any (picked, offered and unlocked).
  CompassSkin? get activeCompass {
    if (!compassSkinsEnabled) return null;
    final compass = CompassSkins.byId(_compassId);
    return compass != null && isCompassUnlocked(compass) ? compass : null;
  }

  /// What the Qibla screen paints now.
  CompassTheme get compassTheme =>
      activeCompass?.theme ?? CompassTheme.of(current);

  bool isCompassOwned(CompassSkin compass) =>
      isPremium || _ownedCompasses.contains(compass.id);

  bool isCompassUnlocked(CompassSkin compass) =>
      isCompassOwned(compass) || hasTrial(compass.trialKey);

  /// Picks [compass], or the compass that follows the skin when null.
  /// Returns false if it is still locked.
  bool selectCompass(CompassSkin? compass) {
    if (compass != null && !isCompassUnlocked(compass)) return false;
    _compassId = compass?.id;
    if (_compassId == null) {
      _box?.delete(_compassKey);
    } else {
      _box?.put(_compassKey, _compassId);
    }
    notifyListeners();
    return true;
  }

  /// Opens [compass] for a rewarded-ad trial and picks it.
  void trialCompass(CompassSkin compass) {
    startTrial(compass.trialKey);
    selectCompass(compass);
  }

  /// Opens [compass] for good (bought with points) and picks it.
  Future<void> ownCompass(CompassSkin compass) async {
    _ownedCompasses.add(compass.id);
    await _box?.put(_ownedCompassesKey, _ownedCompasses.toList());
    selectCompass(compass);
  }

  final Set<String> _ownedAdhan = {};

  /// Whether the adhan picture [asset] is open for good (free, Premium or
  /// bought with points).
  bool isAdhanOwned(String asset) =>
      AdhanBackground.free.contains(asset) ||
      isPremium ||
      _ownedAdhan.contains(asset);

  bool isAdhanUnlocked(String asset) =>
      isAdhanOwned(asset) || hasTrial(AdhanBackground.trialKey(asset));

  /// Opens [asset] for a rewarded-ad trial and picks it.
  Future<void> trialAdhan(String asset, {String? prayer}) async {
    startTrial(AdhanBackground.trialKey(asset));
    await AdhanBackground.select(asset, prayer: prayer);
    notifyListeners();
  }

  /// Opens [asset] for good (bought with points) and picks it.
  Future<void> ownAdhan(String asset, {String? prayer}) async {
    _ownedAdhan.add(asset);
    await _box?.put(_ownedAdhanKey, _ownedAdhan.toList());
    await AdhanBackground.select(asset, prayer: prayer);
    notifyListeners();
  }

  /// Opens the boxes and applies the saved skin. Call before runApp.
  Future<void> load() async {
    try {
      _box = await Hive.openBox(_boxName);
      final iapBox = await Hive.openBox(iapBoxName);
      _isPremium = iapBox.get(premiumKey, defaultValue: false) == true;
      await PremiumService.instance.load();
      if (!_listensToPremium) {
        _listensToPremium = true;
        // Premium bought or lapsed: skins open or close at once.
        PremiumService.instance.active.addListener(() {
          _scheduleExpiry();
          notifyListeners();
        });
      }
      _unlocked
        ..clear()
        ..addAll(
          (_box!.get(_unlockedKey) as List?)?.whereType<String>() ??
              const <String>[],
        );
      _titleFrame = (_box!.get(_titleFrameKey) as int?) ?? defaultTitleFrame;
      _compassId = _box!.get(_compassKey) as String?;
      _ownedCompasses
        ..clear()
        ..addAll(
          (_box!.get(_ownedCompassesKey) as List?)?.whereType<String>() ??
              const <String>[],
        );
      _ownedAdhan
        ..clear()
        ..addAll(
          (_box!.get(_ownedAdhanKey) as List?)?.whereType<String>().map(
                AdhanBackground.renamed,
              ) ??
              const <String>[],
        );
      AdhanBackground.unlockCheck = isAdhanUnlocked;
      _skinsSeen = _box!.get(_skinsSeenKey) == true;
      if (_box!.containsKey(_launchTrialKey)) _box!.delete(_launchTrialKey);
      _trials.clear();
      _gifts
        ..clear()
        ..addAll(
          (_box!.get(_giftsKey) as List?)?.whereType<String>() ??
              const <String>[],
        );
      final rawTrials = (_box!.get(_trialsKey) as Map?) ?? const {};
      // Trials saved under a longer duration (the old 3 days, or a larger
      // Remote Config value since lowered) are cut to the current one.
      final now = clock();
      rawTrials.forEach((key, value) {
        if (key is String && value is int) {
          final end = DateTime.fromMillisecondsSinceEpoch(value);
          final gift = _gifts.contains(key) && maxGift > trialDuration;
          final latestEnd = now.add(gift ? maxGift : trialDuration);
          _trials[AdhanBackground.renamedTrial(key)] = end.isAfter(latestEnd)
              ? latestEnd
              : end;
        }
      });
      final saved = AppSkins.byId(_box!.get(_selectedKey) as String?);
      // A saved skin that is no longer unlocked (trial over, Ramadan over,
      // data restored without the purchase) falls back to the default, or
      // to the skin used before Ramadan switched it.
      if (isUnlocked(saved)) {
        _selected = saved;
      } else {
        final before = AppSkins.byId(_box!.get(_beforeRamadanKey) as String?);
        _selected = saved.id == ramadanId && isUnlocked(before)
            ? before
            : AppSkins.emerald;
        _box!.put(_selectedKey, _selected.id);
      }
      _applyRamadan();
      _applySelected();
      _scheduleExpiry();
    } catch (_) {
      _selected = AppSkins.emerald;
      current = AppSkins.emerald;
    }
  }

  /// The skin the prayer-time skin paints at [now].
  static AppSkin periodSkinAt(DateTime now, [List<PrayerTime>? times]) {
    DateTime at(PrayerType type, int hour, int minute) {
      for (final t in times ?? const <PrayerTime>[]) {
        if (t.type == type) {
          return DateTime(
            now.year,
            now.month,
            now.day,
            t.time.hour,
            t.time.minute,
          );
        }
      }
      return DateTime(now.year, now.month, now.day, hour, minute);
    }

    final starts = [
      at(PrayerType.fajr, 5, 0),
      at(PrayerType.dhuhr, 12, 0),
      at(PrayerType.asr, 15, 30),
      at(PrayerType.maghrib, 18, 0),
      at(PrayerType.isha, 19, 30),
    ];
    // Before Fajr it is still the night of Isha.
    var period = 4;
    for (var i = 0; i < starts.length; i++) {
      if (!now.isBefore(starts[i])) period = i;
    }
    return AppSkins.byId(AppSkins.prayerPeriodSkins[period]);
  }

  /// Next prayer boundary after [now] (tomorrow's Fajr after Isha).
  static DateTime _nextBoundary(DateTime now, List<PrayerTime>? times) {
    for (var minutes = 1; minutes <= 24 * 60; minutes++) {
      final later = now.add(Duration(minutes: minutes));
      if (periodSkinAt(later, times).id != periodSkinAt(now, times).id) {
        return DateTime(
          later.year,
          later.month,
          later.day,
          later.hour,
          later.minute,
        );
      }
    }
    return now.add(const Duration(hours: 1));
  }

  /// Paints the selected skin, or its prayer period, and for the
  /// prayer-time skin re-paints at the next prayer.
  void _applySelected() {
    _periodTimer?.cancel();
    if (!_selected.followsPrayerTimes) {
      current = _selected;
      return;
    }
    final times = prayerTimes?.call();
    current = periodSkinAt(clock(), times);
    final next = _nextBoundary(clock(), times);
    _periodTimer = Timer(next.difference(clock()), () {
      final before = current.id;
      _applySelected();
      if (current.id != before) {
        notifyListeners();
        _rebuildAll();
      }
    });
  }

  /// Prayer times arrived or changed (new day, new place): re-check the
  /// prayer-time skin's period.
  void refreshPrayerPeriod() {
    if (!_selected.followsPrayerTimes) return;
    final before = current.id;
    _applySelected();
    if (current.id != before) {
      notifyListeners();
      _rebuildAll();
    }
  }

  static const String ramadanId = 'ramadan';

  /// Whether today is in Ramadan (tabular Hijri calendar, as RamadanService).
  static bool get isRamadanNow => HijriCalendar.fromDate(clock()).hMonth == 9;

  /// During Ramadan the Ramadan Night skin is free, and it is switched on
  /// once per Ramadan (the user can still pick another skin afterwards).
  void _applyRamadan() {
    if (!isRamadanNow) return;
    final hijriYear = HijriCalendar.fromDate(clock()).hYear;
    if (_box!.get(_ramadanAutoKey) == hijriYear) return;
    _box!.put(_ramadanAutoKey, hijriYear);
    if (_selected.id == ramadanId) return;
    _box!.put(_beforeRamadanKey, _selected.id);
    _selected = AppSkins.byId(ramadanId);
    _box!.put(_selectedKey, _selected.id);
  }

  /// Whether [key] (one skin or bead) is open on a rewarded-ad trial.
  bool hasTrial(String key) {
    final end = _trials[key];
    return end != null && end.isAfter(clock());
  }

  /// Time left on the trial for [key], or null if none is running.
  Duration? trialLeft(String key) =>
      hasTrial(key) ? _trials[key]!.difference(clock()) : null;

  /// Starts (or restarts) the trial of [key] alone: [trialDuration] after a
  /// rewarded ad, or [giftFor] when won on the gift wheel. Never shortens a
  /// trial that has longer to go.
  void startTrial(String key, {Duration? giftFor}) {
    final now = clock();
    final end = now.add(giftFor ?? trialDuration);
    final running = _trials[key];
    if (running == null || end.isAfter(running)) {
      _trials[key] = end;
      giftFor == null ? _gifts.remove(key) : _gifts.add(key);
    }
    _trials.removeWhere((_, end) => !end.isAfter(now));
    _gifts.removeWhere((key) => !_trials.containsKey(key));
    _box?.put(_giftsKey, _gifts.toList());
    _box?.put(
      _trialsKey,
      _trials.map((k, v) => MapEntry(k, v.millisecondsSinceEpoch)),
    );
    _scheduleExpiry();
    notifyListeners();
  }

  /// When the selected skin's trial ends while the app is open, go back to
  /// the default skin. Beads check their trial on read (TasbihProvider).
  void _scheduleExpiry() {
    _expiryTimer?.cancel();
    final left = trialLeft(_selected.id);
    if (left == null || isOwned(_selected)) return;
    _expiryTimer = Timer(left + const Duration(seconds: 1), () {
      if (!isUnlocked(_selected)) {
        _selected = AppSkins.emerald;
        _applySelected();
        _box?.put(_selectedKey, _selected.id);
        notifyListeners();
        _rebuildAll();
      }
    });
  }

  /// Whether [skin] can be selected: owned, or on a rewarded-ad trial.
  bool isUnlocked(AppSkin skin) => isOwned(skin) || hasTrial(skin.id);

  /// Whether [skin] is open for good (free, Premium, earned with Hasanat
  /// before that path was removed, or Ramadan during Ramadan), not just on
  /// a trial.
  bool isOwned(AppSkin skin) {
    if (skin.isFree || isPremium || _unlocked.contains(skin.id)) return true;
    return skin.id == ramadanId && isRamadanNow;
  }

  /// Applies [skin] at once. Returns false if it is still locked.
  bool select(AppSkin skin) {
    if (!isUnlocked(skin)) return false;
    if (_selected.id == skin.id) return true;
    _selected = skin;
    _applySelected();
    _box?.put(_selectedKey, skin.id);
    _scheduleExpiry();
    notifyListeners();
    _rebuildAll();
    return true;
  }

  /// Opens [skinId] for good (bought with points).
  Future<void> unlockForever(String skinId) async {
    _unlocked.add(skinId);
    await _box?.put(_unlockedKey, _unlocked.toList());
    _scheduleExpiry();
    notifyListeners();
  }

  Future<void> setPremium(bool value) async {
    _isPremium = value;
    _scheduleExpiry();
    final iapBox = await Hive.openBox(iapBoxName);
    await iapBox.put(premiumKey, value);
    notifyListeners();
  }

  /// Rebuilds the whole tree, so widgets that read AppColors directly (not
  /// through Theme) repaint in the new skin. State is kept.
  void _rebuildAll() {
    final root = WidgetsBinding.instance.rootElement;
    if (root == null) return;
    void visit(Element element) {
      element.markNeedsBuild();
      element.visitChildren(visit);
    }

    root.visitChildren(visit);
  }
}
