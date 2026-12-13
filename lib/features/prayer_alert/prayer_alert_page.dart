import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:just_audio/just_audio.dart';
import 'package:provider/provider.dart';

import '../../core/ads/ad_unit_ids.dart';
import '../../core/ads/prayer_screen_ads.dart';
import '../../core/constants/app_colors.dart';
import '../../core/prayer_alarm/adhan_background.dart';
import '../../core/prayer_alarm/adhan_sound.dart';
import '../../core/services/analytics_service.dart';
import '../../core/theme/skin_controller.dart';
import '../../core/widgets/app_icon.dart';
import '../../core/widgets/base_app_bar.dart';
import '../../core/widgets/tool_page.dart';
import '../../language/generated/app_localizations.dart';
import '../home/domain/entities/alert_time.dart';
import '../home/domain/entities/prayer_time.dart';
import '../home/presentation/providers/prayer_time_provider.dart';
import '../home/presentation/widgets/home_prayer_timeline.dart';
import '../skins/presentation/pages/skin_page.dart';

/// How one prayer, or sunrise, alerts: on or off, vibration, the adhan
/// screen's picture and the sound. Opened from that prayer's bell on Home; the
/// tabs under the title switch to another time. Every change is saved at once.
class PrayerAlertPage extends StatefulWidget {
  const PrayerAlertPage({super.key, required this.time});

  final AlertTime time;

  static Future<void> open(BuildContext context, AlertTime time) =>
      Navigator.of(context).push<void>(
        MaterialPageRoute(
          builder: (_) => PrayerScreenAds(
            nativeType: ScreenAds.prayerAlert,
            bannerType: ScreenAds.prayerAlert,
            child: PrayerAlertPage(time: time),
          ),
        ),
      );

  @override
  State<PrayerAlertPage> createState() => _PrayerAlertPageState();
}

class _PrayerAlertPageState extends State<PrayerAlertPage>
    with WidgetsBindingObserver {
  late AlertTime _time = widget.time;
  final _pictures = ScrollController();

  AudioPlayer? _player;
  StreamSubscription<PlayerState>? _playerEvents;
  AdhanSound? _playing;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _guard(
      () => AnalyticsService().trackScreenView(
        'prayer_alert',
        source: 'home',
        params: {'prayer': _time.name},
      ),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _playerEvents?.cancel();
    unawaited(_player?.dispose());
    _pictures.dispose();
    super.dispose();
  }

  /// A preview never keeps playing behind another app or under the adhan.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) unawaited(_stopPreview());
  }

  Future<void> _stopPreview() async {
    if (_playing == null) return;
    setState(() => _playing = null);
    await _player?.stop();
  }

  Future<void> _togglePreview(AdhanSound sound) async {
    if (_playing == sound) return _stopPreview();
    _track('preview_sound', {'sound': sound.name});
    setState(() => _playing = sound);
    try {
      var player = _player;
      if (player == null) {
        player = _player = AudioPlayer();
        _playerEvents = player.playerStateStream.listen((state) {
          if (state.processingState == ProcessingState.completed) {
            unawaited(_stopPreview());
          }
        });
      }
      await player.stop();
      await player.setAsset(sound.path);
      // Another one was tapped, or the page closed, while this one loaded.
      if (!mounted || _playing != sound) return;
      await player.play();
    } catch (e) {
      debugPrint('Could not preview ${sound.asset}: $e');
      if (mounted && _playing == sound) setState(() => _playing = null);
    }
  }

  void _track(String action, [Map<String, Object> params = const {}]) => _guard(
    () => AnalyticsService().trackButtonTap(
      'prayer_alert',
      action,
      params: {'prayer': _time.name, ...params},
    ),
  );

  /// Analytics needs Firebase; a setting is saved with or without it.
  static void _guard(void Function() track) {
    try {
      track();
    } catch (_) {}
  }

  void _switchTime(AlertTime time) {
    if (time == _time) return;
    unawaited(_stopPreview());
    setState(() {
      _time = time;
      _ordered = _order();
    });
    if (_pictures.hasClients) _pictures.jumpTo(0);
    _track('switch_prayer');
  }

  Future<void> _pickPicture(String asset) async {
    final name = asset.split('/').last.split('.').first;
    _track('picture', {'picture': name});
    if (!SkinController.instance.isAdhanUnlocked(asset)) {
      final time = _time;
      showAdhanUnlockSheet(
        context,
        asset,
        prayer: time.name,
        onOpened: () {
          if (mounted) setState(() {});
        },
      );
      return;
    }
    await AdhanBackground.select(asset, prayer: _time.name);
    if (mounted) setState(() {});
  }

  void _showPreview(PrayerTimeProvider provider) {
    unawaited(_stopPreview());
    previewAdhan(
      context,
      AdhanBackground.current(_time.name),
      prayer: _time.alarmName,
      prayerLocalized: _name(AppLocalizations.of(context), _time),
      at: provider.timeOf(_time),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = context.watch<PrayerTimeProvider>();
    final status = provider.alertStatusOf(_time);
    final on = status != SoundStatus.silent;
    final mode = switch (status) {
      // "Vibrate" is what the rest of the app calls an alert without sound.
      SoundStatus.vibrate => _SoundMode.mute,
      _ => _SoundMode.of(provider.soundOf(_time)),
    };

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          const Positioned.fill(child: AppBackground()),
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                AppTopBar(
                  title: l10n.prayerAlertTitle,
                  leading: const AppBackButton(),
                ),
                _TimeTabs(
                  selected: _time,
                  provider: provider,
                  onSelected: _switchTime,
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: _TopFade(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(
                        0,
                        _TopFade.height,
                        0,
                        24,
                      ),
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: ListenableBuilder(
                            listenable: SkinController.instance,
                            builder: (context, _) => _Hero(
                              name: _name(l10n, _time),
                              at: provider.timeOf(_time),
                              picture: AdhanBackground.current(_time.name),
                              on: on,
                              vibrate: provider.vibratesFor(_time),
                              onPreview: () => _showPreview(provider),
                              onNotify: (value) {
                                _track('notify', {'on': value});
                                if (!value) unawaited(_stopPreview());
                                provider.setAlert(
                                  _time,
                                  status: value
                                      ? SoundStatus.ring
                                      : SoundStatus.silent,
                                );
                              },
                              onVibrate: (value) {
                                _track('vibrate', {'on': value});
                                provider.setAlert(_time, vibrate: value);
                              },
                              mode: mode,
                              onMode: (mode) => _pickMode(provider, mode),
                            ),
                          ),
                        ),
                        // Off: the rest stays visible, but waits.
                        IgnorePointer(
                          ignoring: !on,
                          child: AnimatedOpacity(
                            duration: const Duration(milliseconds: 200),
                            opacity: on ? 1 : .4,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // A ding or a silent alert shows no picture.
                                if (mode.showsPicture) ...[
                                  _Heading(l10n.adhanBackgroundTitle),
                                  _arches(),
                                ],
                                _Heading(l10n.prayerAlertAdhan),
                                _sounds(l10n, provider, status),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// The pictures as a row of mihrab arches.
  Widget _arches() {
    return ListenableBuilder(
      listenable: SkinController.instance,
      builder: (context, _) {
        final selected = AdhanBackground.current(_time.name);
        return SizedBox(
          height: 148,
          child: ListView.separated(
            controller: _pictures,
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _ordered.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, i) {
              final asset = _ordered[i];
              return _Arch(
                key: ValueKey('picture_$asset'),
                asset: asset,
                selected: asset == selected,
                locked: !SkinController.instance.isAdhanUnlocked(asset),
                onTap: () => _pickPicture(asset),
              );
            },
          ),
        );
      },
    );
  }

  /// This time's picture first, then the photographs: the row shows only a
  /// few at a time. Worked out once per time, so a tap moves nothing.
  late List<String> _ordered = _order();

  List<String> _order() {
    final own = AdhanBackground.current(_time.name);
    bool photo(String asset) => asset.contains('/adhan/');
    return [
      own,
      ...AdhanBackground.options.where((a) => a != own && photo(a)),
      ...AdhanBackground.options.where((a) => a != own && !photo(a)),
    ];
  }

  /// A tap on the card's sound bar: the sound is chosen and heard at once.
  void _pickMode(PrayerTimeProvider provider, _SoundMode mode) {
    if (mode == _SoundMode.mute) {
      _track('sound', {'sound': 'mute'});
      unawaited(_stopPreview());
      provider.setAlert(_time, status: SoundStatus.vibrate);
      return;
    }
    _pickSound(provider, mode.sound ?? provider.adhanOf(_time));
  }

  /// Chooses [sound] and plays it. A second tap on the chosen one stops it:
  /// an adhan is long.
  void _pickSound(PrayerTimeProvider provider, AdhanSound sound) {
    final chosen =
        provider.alertStatusOf(_time) == SoundStatus.ring &&
        provider.soundOf(_time) == sound;
    if (!chosen) {
      _track('sound', {'sound': sound.name});
      provider.setAlert(_time, sound: sound);
    }
    if (chosen || _playing != sound) unawaited(_togglePreview(sound));
  }

  /// The recorded adhans; the plain sounds are on the card at the top.
  Widget _sounds(
    AppLocalizations l10n,
    PrayerTimeProvider provider,
    SoundStatus status,
  ) {
    final chosen = status == SoundStatus.ring ? provider.soundOf(_time) : null;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final sound in AdhanSound.values.where(
            (s) => s.isAdhan && (!s.fajrOnly || _time == AlertTime.fajr),
          ))
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _AdhanRow(
                key: ValueKey('sound_${sound.name}'),
                title: _soundTitle(l10n, sound),
                note: _soundNote(l10n, sound),
                flag: sound.flag,
                selected: chosen == sound,
                progress: _playing == sound ? _progress : null,
                onTap: () => _pickSound(provider, sound),
                onPreview: () => _togglePreview(sound),
              ),
            ),
        ],
      ),
    );
  }

  /// How far the preview has come, 0 to 1.
  Stream<double> get _progress {
    final player = _player;
    if (player == null) return const Stream.empty();
    return player.positionStream.map((at) {
      final total = player.duration?.inMilliseconds ?? 0;
      return total == 0 ? 0 : (at.inMilliseconds / total).clamp(0, 1);
    });
  }

  static String _soundTitle(AppLocalizations l10n, AdhanSound s) => switch (s) {
    AdhanSound.ding => l10n.prayerAlertDing,
    AdhanSound.alAfassi => 'Al Afassi',
    AdhanSound.aaqibAzeez => 'Aaqib Azeez',
    AdhanSound.prophetsMosque => l10n.prayerAlertMedina,
    AdhanSound.asimJaved => 'Asim Javed',
    AdhanSound.asimJavedShort => 'Asim Javed',
    AdhanSound.moazzamMirza => 'Moazzam Mirza',
    AdhanSound.babarRashidi => 'Babar Rashidi',
    AdhanSound.bagustris => 'Bagustris',
    AdhanSound.kualaLumpur => 'Kuala Lumpur',
    AdhanSound.abuDhabi => 'Abu Dhabi',
    AdhanSound.aswan => 'Aswan',
    AdhanSound.london => 'London',
    AdhanSound.hamtramck => 'Hamtramck',
    AdhanSound.kalkan => 'Kalkan',
    AdhanSound.abuDhabiFajr => 'Abu Dhabi',
    AdhanSound.maldivesFajr => 'Bodufolhudhoo',
    AdhanSound.ciraliFajr => 'Çıralı',
    AdhanSound.kalkanFajr => 'Kalkan',
    AdhanSound.chime => l10n.prayerAlertChime,
  };

  static String _soundNote(AppLocalizations l10n, AdhanSound s) => switch (s) {
    AdhanSound.ding => l10n.prayerAlertDingNote,
    AdhanSound.alAfassi => l10n.prayerAlertShort,
    AdhanSound.aaqibAzeez => l10n.prayerAlertFull('1:27'),
    // CC BY asks for the recordist's name.
    AdhanSound.prophetsMosque =>
      '${l10n.prayerAlertFull('3:07')} · ejaz215, CC BY 3.0',
    AdhanSound.asimJaved => l10n.prayerAlertFull('3:15'),
    AdhanSound.asimJavedShort => l10n.prayerAlertFull('1:15'),
    AdhanSound.moazzamMirza => l10n.prayerAlertFull('4:08'),
    AdhanSound.babarRashidi => l10n.prayerAlertFull('3:11'),
    AdhanSound.bagustris => l10n.prayerAlertFull('3:27'),
    AdhanSound.kualaLumpur => l10n.prayerAlertFull('2:49'),
    AdhanSound.abuDhabi => l10n.prayerAlertFull('3:24'),
    AdhanSound.aswan => '${l10n.prayerAlertFull('2:42')} · kevp888, CC BY 4.0',
    AdhanSound.london => l10n.prayerAlertFull('1:57'),
    AdhanSound.hamtramck =>
      '${l10n.prayerAlertFull('2:20')} · RJStefanski, CC BY 3.0',
    AdhanSound.kalkan => l10n.prayerAlertFull('1:39'),
    AdhanSound.abuDhabiFajr => l10n.prayerAlertFullFajr('3:01'),
    AdhanSound.maldivesFajr =>
      '${l10n.prayerAlertFullFajr('4:26')} · jrosin, CC BY 4.0',
    AdhanSound.ciraliFajr => l10n.prayerAlertFullFajr('3:02'),
    AdhanSound.kalkanFajr => l10n.prayerAlertFullFajr('4:47'),
    AdhanSound.chime => l10n.prayerAlertChimeNote,
  };
}

/// What the card's sound bar offers.
enum _SoundMode {
  mute(Icons.volume_off_rounded),
  ding(Icons.notifications_active_rounded, AdhanSound.ding),
  chime(Icons.music_note_rounded, AdhanSound.chime),
  adhan(Icons.account_balance_rounded);

  const _SoundMode(this.icon, [this.sound]);

  final IconData icon;

  /// Null for [mute], and for [adhan], which has several.
  final AdhanSound? sound;

  /// The adhan screen's picture, also on the chime's notification.
  bool get showsPicture => this == adhan || this == chime;

  static _SoundMode of(AdhanSound sound) =>
      values.firstWhere((m) => m.sound == sound, orElse: () => adhan);

  String label(AppLocalizations l10n) => switch (this) {
    mute => l10n.prayerAlertModeMute,
    ding => l10n.prayerAlertModeDing,
    chime => l10n.prayerAlertModeChime,
    adhan => l10n.prayerAlertModeAdhan,
  };

  /// What a screen reader says.
  String fullLabel(AppLocalizations l10n) => switch (this) {
    mute => l10n.prayerAlertMute,
    ding => l10n.prayerAlertDing,
    chime => l10n.prayerAlertChime,
    adhan => l10n.prayerAlertAdhan,
  };
}

/// How [time] alerts, in the icons of this page: shown on Home's timeline.
({IconData icon, String label, bool on, bool vibrates}) alertLook(
  AppLocalizations l10n,
  PrayerTimeProvider provider,
  AlertTime time,
) {
  final vibrates = provider.vibratesFor(time);
  switch (provider.alertStatusOf(time)) {
    case SoundStatus.silent:
      return (
        icon: Icons.notifications_off_rounded,
        label: l10n.reminderSilent,
        on: false,
        vibrates: false,
      );
    // No sound: the phone vibrates, or only shows the alert.
    case SoundStatus.vibrate:
      return (
        icon: vibrates ? Icons.vibration_rounded : _SoundMode.mute.icon,
        label: vibrates ? l10n.reminderVibrate : l10n.prayerAlertMute,
        on: true,
        vibrates: false,
      );
    case SoundStatus.ring:
      final mode = _SoundMode.of(provider.soundOf(time));
      final label = mode.fullLabel(l10n);
      return (
        icon: mode.icon,
        label: vibrates ? '$label, ${l10n.prayerAlertVibrate}' : label,
        on: true,
        vibrates: vibrates,
      );
  }
}

String _name(AppLocalizations l10n, AlertTime time) => time.prayer == null
    ? l10n.prayerAlertSunrise
    : HomePrayerTimeline.prayerName(l10n, time.prayer!);

/// Gold on the dark skins; on the light page gold is too faint to read.
Color _accent(BuildContext context) =>
    AppColors.isDark(context) ? AppColors.softGold : AppColors.emerald;

/// The day's six times side by side; the chosen one is filled.
class _TimeTabs extends StatefulWidget {
  const _TimeTabs({
    required this.selected,
    required this.provider,
    required this.onSelected,
  });

  final AlertTime selected;
  final PrayerTimeProvider provider;
  final ValueChanged<AlertTime> onSelected;

  @override
  State<_TimeTabs> createState() => _TimeTabsState();
}

class _TimeTabsState extends State<_TimeTabs> {
  final _selectedKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _reveal(Duration.zero);
  }

  @override
  void didUpdateWidget(_TimeTabs old) {
    super.didUpdateWidget(old);
    if (old.selected != widget.selected) {
      _reveal(const Duration(milliseconds: 250));
    }
  }

  void _reveal(Duration duration) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final tab = _selectedKey.currentContext;
      if (tab != null) {
        Scrollable.ensureVisible(tab, alignment: .5, duration: duration);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          for (final time in AlertTime.values)
            Padding(
              key: time == widget.selected ? _selectedKey : null,
              padding: const EdgeInsetsDirectional.only(end: 8),
              child: _tab(context, time),
            ),
        ],
      ),
    );
  }

  Widget _tab(BuildContext context, AlertTime time) {
    final l10n = AppLocalizations.of(context);
    final selected = time == widget.selected;
    final off = widget.provider.alertStatusOf(time) == SoundStatus.silent;
    final fg = selected
        ? AppColors.darkEmerald
        : AppColors.adaptiveInk(context);
    final at = widget.provider.timeOf(time);
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected
            ? AppColors.softGold
            : AppColors.adaptiveCard(context, lightAlpha: .8),
        borderRadius: BorderRadius.circular(18),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: ValueKey('time_${time.name}'),
          onTap: () => widget.onSelected(time),
          child: Container(
            constraints: const BoxConstraints(minWidth: 76),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
            child: Column(
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (time.prayer == null)
                      AppIcon(Icons.wb_twilight_rounded, size: 18, color: fg)
                    else
                      SvgPicture.asset(
                        'assets/images/icon/prayer/ic_${time.name}.svg',
                        width: 18,
                        height: 18,
                        colorFilter: ColorFilter.mode(fg, BlendMode.srcIn),
                      ),
                    if (off) ...[
                      const SizedBox(width: 4),
                      AppIcon(
                        Icons.notifications_off_rounded,
                        size: 13,
                        color: fg.withValues(alpha: .6),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  _name(l10n, time),
                  style: TextStyle(
                    color: fg,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (at != null)
                  Text(
                    DateFormat(l10n.hhMmA, l10n.localeName).format(at),
                    style: TextStyle(
                      color: fg.withValues(alpha: .75),
                      fontSize: 11,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The adhan screen in small, as it will open, beside the two switches and the
/// kind of sound.
class _Hero extends StatelessWidget {
  const _Hero({
    required this.name,
    required this.at,
    required this.picture,
    required this.on,
    required this.vibrate,
    required this.onPreview,
    required this.onNotify,
    required this.onVibrate,
    required this.mode,
    required this.onMode,
  });

  final String name;
  final DateTime? at;
  final String picture;
  final bool on;
  final bool vibrate;
  final VoidCallback onPreview;
  final ValueChanged<bool> onNotify;
  final ValueChanged<bool> onVibrate;
  final _SoundMode mode;
  final ValueChanged<_SoundMode> onMode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.emerald, AppColors.darkEmerald],
        ),
        border: Border.all(color: AppColors.softGold.withValues(alpha: .45)),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _phone(context, l10n),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Both stay on one line of a fixed height, shrinking if they
                  // must: the card keeps its size from one time to the next.
                  _line(
                    context,
                    name,
                    AppBarTextStyles.title(context, color: Colors.white),
                  ),
                  const SizedBox(height: 2),
                  _line(
                    context,
                    l10n.prayerAlertAppliesTo(name),
                    TextStyle(
                      color: Colors.white.withValues(alpha: .75),
                      fontSize: 12,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _Toggle(
                          key: const ValueKey('toggle_notify'),
                          icon: Icons.notifications_rounded,
                          offIcon: Icons.notifications_off_rounded,
                          label: l10n.prayerAlertNotify,
                          value: on,
                          onChanged: onNotify,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _Toggle(
                          key: const ValueKey('toggle_vibrate'),
                          icon: Icons.vibration_rounded,
                          offIcon: Icons.smartphone_rounded,
                          label: l10n.prayerAlertVibrate,
                          hint: l10n.prayerAlertVibrateNote,
                          value: vibrate,
                          onChanged: on ? onVibrate : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  _SoundBar(mode: mode, onChanged: on ? onMode : null),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _line(BuildContext context, String text, TextStyle style) => SizedBox(
    height:
        MediaQuery.textScalerOf(context).scale(style.fontSize!) *
        (style.height ?? 1.3),
    child: FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: Text(text, maxLines: 1, style: style),
    ),
  );

  Widget _phone(BuildContext context, AppLocalizations l10n) {
    const shadow = [Shadow(color: Colors.black87, blurRadius: 6)];
    final at = this.at;
    return Semantics(
      button: mode == _SoundMode.adhan,
      label: l10n.adhanPreview,
      excludeSemantics: true,
      child: GestureDetector(
        key: const ValueKey('preview'),
        // Only the adhan opens a screen; the others look as drawn here.
        onTap: mode == _SoundMode.adhan ? onPreview : null,
        child: Container(
          width: 108,
          constraints: const BoxConstraints(minHeight: 204),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.black, width: 3.5),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: .35),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (mode == _SoundMode.adhan)
                  _PictureView(picture, width: 330)
                else
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [AppColors.darkEmerald, Colors.black],
                      ),
                    ),
                  ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: .3),
                        Colors.transparent,
                        Colors.black.withValues(alpha: .5),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 22,
                  left: 4,
                  right: 4,
                  child: MediaQuery.withNoTextScaling(
                    child: Column(
                      children: [
                        Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            shadows: shadow,
                          ),
                        ),
                        if (at != null)
                          Text(
                            DateFormat('HH:mm').format(at),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              height: 1.15,
                              fontWeight: FontWeight.w800,
                              shadows: shadow,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                if (mode == _SoundMode.adhan)
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: .5),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 5,
                          ),
                          child: MediaQuery.withNoTextScaling(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const AppIcon(
                                  Icons.visibility_rounded,
                                  color: Colors.white,
                                  size: 13,
                                ),
                                const SizedBox(width: 4),
                                Flexible(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      l10n.adhanPreview,
                                      maxLines: 1,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                else
                  Positioned(
                    top: 84,
                    left: 5,
                    right: 5,
                    child: MediaQuery.withNoTextScaling(
                      child: _MiniNotification(
                        title: l10n.prayerTimeArrived(name),
                        picture: mode.showsPicture ? picture : null,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// What a prayer without the adhan screen shows: a small notification, with
/// the picture for the chime (PrayerReminder.kt).
class _MiniNotification extends StatelessWidget {
  const _MiniNotification({required this.title, required this.picture});

  final String title;
  final String? picture;

  @override
  Widget build(BuildContext context) {
    final picture = this.picture;
    return Container(
      key: const ValueKey('mini_notification'),
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .92),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              AppIcon(
                Icons.nightlight_round,
                size: 10,
                color: AppColors.darkEmerald,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 7.5,
                    height: 1.2,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          if (picture != null) ...[
            const SizedBox(height: 4),
            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: AspectRatio(
                aspectRatio: 2,
                child: _PictureView(picture, width: 330),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Silent, a ding, a chime or the adhan: one is always lit.
class _SoundBar extends StatelessWidget {
  const _SoundBar({required this.mode, required this.onChanged});

  final _SoundMode mode;

  /// Null: cannot be changed now.
  final ValueChanged<_SoundMode>? onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: onChanged == null ? .45 : 1,
      child: Material(
        color: Colors.white.withValues(alpha: .07),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Row(
            children: [
              for (final m in _SoundMode.values)
                Expanded(child: _segment(l10n, m)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _segment(AppLocalizations l10n, _SoundMode m) {
    final selected = m == mode;
    final color = selected ? AppColors.darkEmerald : Colors.white;
    final tap = onChanged == null ? null : () => onChanged!(m);
    return Semantics(
      button: true,
      selected: selected,
      enabled: tap != null,
      label: m.fullLabel(l10n),
      excludeSemantics: true,
      onTap: tap,
      child: Material(
        color: selected ? AppColors.softGold : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: ValueKey('mode_${m.name}'),
          onTap: tap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 7),
            child: Column(
              children: [
                AppIcon(m.icon, size: 20, color: color),
                const SizedBox(height: 3),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    m.label(l10n),
                    maxLines: 1,
                    softWrap: false,
                    style: TextStyle(
                      color: color,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A switch as a tile that lights up.
class _Toggle extends StatelessWidget {
  const _Toggle({
    super.key,
    required this.icon,
    required this.offIcon,
    required this.label,
    required this.value,
    required this.onChanged,
    this.hint,
  });

  final IconData icon;
  final IconData offIcon;
  final String label;
  final String? hint;
  final bool value;

  /// Null: cannot be changed now.
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lit = value && onChanged != null;
    // Half the card is too narrow there for an icon beside the words.
    final stacked = MediaQuery.sizeOf(context).width < 380;
    final badge = AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: lit ? AppColors.softGold : Colors.white.withValues(alpha: .12),
      ),
      child: AppIcon(
        value ? icon : offIcon,
        size: 16,
        color: lit ? AppColors.darkEmerald : Colors.white,
      ),
    );
    // Long words shrink to fit. One line each: the card takes its height from
    // them, before they are shrunk.
    Widget line(String text, Color color, FontWeight weight) => FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(
        text,
        maxLines: 1,
        softWrap: false,
        style: TextStyle(color: color, fontSize: 11.5, fontWeight: weight),
      ),
    );
    final words = Column(
      crossAxisAlignment: stacked
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        line(label, Colors.white, FontWeight.w700),
        line(
          value ? l10n.prayerAlertOn : l10n.prayerAlertOff,
          lit ? AppColors.softGold : Colors.white.withValues(alpha: .6),
          FontWeight.w600,
        ),
      ],
    );
    return Semantics(
      toggled: value,
      enabled: onChanged != null,
      label: label,
      hint: hint,
      excludeSemantics: true,
      onTap: onChanged == null ? null : () => onChanged!(!value),
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: onChanged == null ? .45 : 1,
        child: Material(
          color: Colors.white.withValues(alpha: lit ? .18 : .07),
          borderRadius: BorderRadius.circular(16),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onChanged == null ? null : () => onChanged!(!value),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              child: stacked
                  ? Column(children: [badge, const SizedBox(height: 4), words])
                  : Row(
                      children: [
                        badge,
                        const SizedBox(width: 6),
                        Expanded(child: words),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
    child: Row(
      children: [
        Transform.rotate(
          angle: .785,
          child: Container(width: 8, height: 8, color: _accent(context)),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: AppColors.adaptiveInk(context),
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    ),
  );
}

/// Lets what scrolls under the times fade out instead of being cut off.
class _TopFade extends StatelessWidget {
  const _TopFade({required this.child});

  static const height = 18.0;

  final Widget child;

  @override
  Widget build(BuildContext context) => ShaderMask(
    blendMode: BlendMode.dstIn,
    shaderCallback: (rect) => const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Colors.transparent, Colors.black],
    ).createShader(Rect.fromLTWH(0, 0, rect.width, height)),
    child: child,
  );
}

/// The picture [asset], decoded small.
class _PictureView extends StatelessWidget {
  const _PictureView(this.asset, {required this.width});

  final String asset;

  /// Decoded width in pixels.
  final int width;

  @override
  Widget build(BuildContext context) => Image(
    image: ResizeImage(AssetImage(asset), width: width),
    fit: BoxFit.cover,
  );
}

/// A pointed mihrab arch over straight sides.
class _ArchBorder extends ShapeBorder {
  const _ArchBorder({this.side = BorderSide.none});

  final BorderSide side;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      getOuterPath(rect);

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    const foot = Radius.circular(12);
    final spring = rect.top + rect.width * .62;
    return Path()
      ..moveTo(rect.center.dx, rect.top)
      ..cubicTo(
        rect.center.dx + rect.width * .14,
        rect.top + rect.width * .17,
        rect.right,
        rect.top + rect.width * .2,
        rect.right,
        spring,
      )
      ..lineTo(rect.right, rect.bottom - foot.y)
      ..arcToPoint(Offset(rect.right - foot.x, rect.bottom), radius: foot)
      ..lineTo(rect.left + foot.x, rect.bottom)
      ..arcToPoint(Offset(rect.left, rect.bottom - foot.y), radius: foot)
      ..lineTo(rect.left, spring)
      ..cubicTo(
        rect.left,
        rect.top + rect.width * .2,
        rect.center.dx - rect.width * .14,
        rect.top + rect.width * .17,
        rect.center.dx,
        rect.top,
      )
      ..close();
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    if (side == BorderSide.none) return;
    canvas.drawPath(
      getOuterPath(rect.deflate(side.width / 2)),
      side.toPaint()..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  ShapeBorder scale(double t) => _ArchBorder(side: side.scale(t));
}

class _Arch extends StatelessWidget {
  const _Arch({
    super.key,
    required this.asset,
    required this.selected,
    required this.locked,
    required this.onTap,
  });

  final String asset;
  final bool selected;
  final bool locked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accent = _accent(context);
    return Semantics(
      button: true,
      selected: selected,
      label: asset.split('/').last.split('.').first.replaceAll('_', ' '),
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Expanded(
              child: Container(
                width: 88,
                foregroundDecoration: ShapeDecoration(
                  shape: _ArchBorder(
                    side: BorderSide(
                      color: selected
                          ? accent
                          : AppColors.softGold.withValues(alpha: .35),
                      width: selected ? 3 : 1,
                    ),
                  ),
                ),
                child: ClipPath(
                  clipper: const ShapeBorderClipper(shape: _ArchBorder()),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      _PictureView(asset, width: 260),
                      if (locked)
                        ColoredBox(
                          color: Colors.black.withValues(alpha: .4),
                          child: const AppIcon(
                            Icons.lock_rounded,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: selected ? 22 : 5,
              height: 5,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: selected ? 1 : .3),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The surface of a sound, with a lit edge when chosen.
class _SoundSurface extends StatelessWidget {
  const _SoundSurface({
    required this.selected,
    required this.onTap,
    required this.padding,
    required this.child,
  });

  final bool selected;
  final VoidCallback onTap;
  final EdgeInsetsGeometry padding;
  final Widget child;

  @override
  Widget build(BuildContext context) => Semantics(
    selected: selected,
    button: true,
    child: Material(
      color: AppColors.adaptiveCard(context, lightAlpha: .92),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: selected
              ? _accent(context)
              : AppColors.adaptiveBorder(context),
          width: selected ? 2 : 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: padding, child: child),
      ),
    ),
  );
}

class _AdhanRow extends StatelessWidget {
  const _AdhanRow({
    super.key,
    required this.title,
    required this.note,
    required this.selected,
    required this.onTap,
    required this.onPreview,
    this.flag,
    this.progress,
  });

  final String title;
  final String note;
  final String? flag;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback onPreview;

  /// Given while this one plays.
  final Stream<double>? progress;

  @override
  Widget build(BuildContext context) {
    final ink = AppColors.adaptiveInk(context);
    final accent = _accent(context);
    final playing = progress != null;
    return _SoundSurface(
      selected: selected,
      onTap: onTap,
      padding: const EdgeInsetsDirectional.fromSTEB(10, 10, 14, 10),
      child: Row(
        children: [
          // The play button, with the preview's progress around it.
          SizedBox.square(
            dimension: 48,
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (playing)
                  StreamBuilder<double>(
                    stream: progress,
                    builder: (context, at) => SizedBox.square(
                      dimension: 46,
                      child: CircularProgressIndicator(
                        value: at.data ?? 0,
                        strokeWidth: 3,
                        color: accent,
                        backgroundColor: accent.withValues(alpha: .2),
                      ),
                    ),
                  ),
                IconButton.filled(
                  onPressed: onPreview,
                  tooltip: AppLocalizations.of(context).adhanPreview,
                  style: IconButton.styleFrom(
                    backgroundColor: accent.withValues(alpha: .18),
                    foregroundColor: accent,
                    minimumSize: const Size.square(38),
                    fixedSize: const Size.square(38),
                    padding: EdgeInsets.zero,
                  ),
                  icon: AppIcon(
                    playing ? Icons.stop_rounded : Icons.play_arrow_rounded,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  flag == null ? title : '$title  $flag',
                  style: TextStyle(
                    color: ink,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  note,
                  style: TextStyle(
                    color: AppColors.adaptiveSecondaryText(context),
                    fontSize: 12,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          AppIcon(
            selected
                ? Icons.check_circle_rounded
                : Icons.radio_button_unchecked_rounded,
            color: selected ? accent : ink.withValues(alpha: .35),
          ),
        ],
      ),
    );
  }
}
