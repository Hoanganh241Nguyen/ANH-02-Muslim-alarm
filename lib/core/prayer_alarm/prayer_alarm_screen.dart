import 'dart:async';

import 'dart:ui' show FontFeature, ImageFilter;

import 'package:flutter/material.dart';

import '../ads/ads_service.dart';
import 'package:intl/intl.dart';

import '../ads/ad_unit_ids.dart';
import '../ads/base_banner_ad.dart';
import '../theme/app_skin.dart';
import '../theme/skin_controller.dart';
import '../services/analytics_service.dart';
import '../../features/home/domain/entities/alert_time.dart';
import '../../language/generated/app_localizations.dart';
import 'adhan_background.dart';
import 'prayer_alarm_controller.dart';
import 'prayer_alarm_model.dart';
import '../widgets/app_icon.dart';

/// What the alarm screen's buttons open in the app once the athan stopped.
abstract final class PrayerAlarmTarget {
  /// Marks the prayer as prayed (prayer tracker).
  static const pray = 'pray';
  static const quran = 'quran';
  static const qibla = 'qibla';
}

class PrayerAlarmScreen extends StatefulWidget {
  const PrayerAlarmScreen({
    super.key,
    required this.alarm,
    this.preview = false,
    this.background,
  });

  final PrayerAlarmModel alarm;

  /// Preview only: the picture to show instead of the chosen one (a locked
  /// one can be tried before it is unlocked).
  final String? background;

  /// Shown from Settings to try a background: silent, and every button just
  /// closes it.
  final bool preview;

  /// How many adhan screens are open now. No full screen ad ever shows over
  /// one (docs/ads_plan.md R5), whatever Remote Config says.
  static int openCount = 0;

  /// Set by the app's own engine: saves a "vibrate only" choice at once
  /// when the athan screen is shown inside the app. The separate alarm
  /// engine leaves it null; the app picks the choice up on its next resume.
  static Future<void> Function()? onVibrateOnlyChosen;

  /// Set by the app's own engine: opens [target] (see [PrayerAlarmTarget])
  /// for [alarm] once the in-app athan screen has closed. The separate
  /// alarm engine leaves it null and asks native to open the app on it.
  static void Function(String target, PrayerAlarmModel alarm)? onOpenTarget;

  /// Completes once the bottom banner may load (the alarm engine sets up
  /// Remote Config and the ads SDK itself, see alarmMain).
  static Future<void> adsReady = Future.value();

  @override
  State<PrayerAlarmScreen> createState() => _PrayerAlarmScreenState();
}

class _PrayerAlarmScreenState extends State<PrayerAlarmScreen> {
  late final PrayerAlarmController _controller;

  @override
  void initState() {
    super.initState();
    PrayerAlarmScreen.openCount++;
    // Closing the athan back to Home is no page exit: no interstitial.
    if (!widget.preview) AdsService.instance.claimNextExit();
    _controller = PrayerAlarmController(alarm: widget.alarm);
    if (widget.preview) return;
    AnalyticsService().trackScreenView(
      'prayer_alarm',
      source: 'native_alarm',
      params: {
        'prayer': widget.alarm.prayerName,
        'sound_asset': widget.alarm.soundAsset,
      },
    );
    unawaited(
      _controller.startSound().catchError((
        Object error,
        StackTrace stackTrace,
      ) {
        debugPrint('Could not start prayer alarm sound: $error');
      }),
    );
  }

  @override
  void didUpdateWidget(covariant PrayerAlarmScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.alarm.id != widget.alarm.id ||
        oldWidget.alarm.prayerName != widget.alarm.prayerName) {
      _controller.update(widget.alarm);
    }
  }

  @override
  void dispose() {
    PrayerAlarmScreen.openCount--;
    _controller.dispose();
    super.dispose();
  }

  // Set once the athan was stopped, so the screen may close.
  bool _allowPop = false;

  void _leave() {
    if (!mounted) return;
    setState(() => _allowPop = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) Navigator.of(context).maybePop();
    });
  }

  Future<void> _dismiss() async {
    if (widget.preview) return _leave();
    AnalyticsService().trackButtonTap(
      'prayer_alarm',
      'dismiss',
      params: {'prayer': _controller.alarm.prayerName},
    );
    await _controller.dismiss();
    _leave();
  }

  Future<void> _toggleMuted() async {
    if (widget.preview) return;
    AnalyticsService().trackButtonTap(
      'prayer_alarm',
      _controller.muted ? 'unmute' : 'mute',
      params: {'prayer': _controller.alarm.prayerName},
    );
    await _controller.toggleMuted();
  }

  /// Stops the athan and opens [target] in the app.
  Future<void> _open(String target) async {
    if (widget.preview) return _leave();
    final alarm = _controller.alarm;
    AnalyticsService().trackButtonTap(
      'prayer_alarm',
      'open_$target',
      params: {'prayer': alarm.prayerName},
    );
    final inApp = PrayerAlarmScreen.onOpenTarget;
    // Inside the app this only stops the athan; the alarm engine has native
    // open the app on the target.
    await _controller.openApp(target: inApp == null ? target : null);
    _leave();
    if (inApp != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => inApp(target, alarm));
    }
  }

  @override
  Widget build(BuildContext context) {
    final skin = SkinController.current;
    final l10n = AppLocalizations.of(context);

    // Back stops the athan like the close button: leaving the screen must
    // not leave it ringing with no way to stop it.
    return PopScope(
      canPop: _allowPop,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !_allowPop) _dismiss();
      },
      child: Scaffold(
        backgroundColor: skin.background,
        body: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final alarm = _controller.alarm;
            return Column(
              children: [
                Expanded(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      _Backdrop(
                        picture:
                            widget.background ??
                            AdhanBackground.current(alarm.prayerName),
                      ),
                      SafeArea(
                        bottom: false,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  _RoundButton(
                                    icon: Icons.close_rounded,
                                    tooltip: MaterialLocalizations.of(
                                      context,
                                    ).closeButtonTooltip,
                                    onPressed: _dismiss,
                                  ),
                                  const Spacer(),
                                  if (!widget.preview && !alarm.vibrateOnly)
                                    _RoundButton(
                                      icon: _controller.muted
                                          ? Icons.volume_off_rounded
                                          : Icons.volume_up_rounded,
                                      tooltip: _controller.muted
                                          ? l10n.alarmUnmute
                                          : l10n.alarmMute,
                                      onPressed: _toggleMuted,
                                    ),
                                ],
                              ),
                              const Spacer(flex: 2),
                              _PrayerHeading(
                                name: alarm.prayerNameLocalized,
                                time: DateFormat(
                                  'HH:mm',
                                ).format(alarm.scheduledTime),
                              ),
                              const Spacer(flex: 7),
                              // Nobody prays at sunrise itself.
                              if (!AlertTime.isSunrise(alarm.prayerName)) ...[
                                _PrimaryButton(
                                  label: l10n.alarmPrayNow,
                                  icon: Icons.self_improvement_rounded,
                                  skin: skin,
                                  onPressed: () =>
                                      _open(PrayerAlarmTarget.pray),
                                ),
                                const SizedBox(height: 12),
                              ],
                              Row(
                                children: [
                                  Expanded(
                                    child: _GlassButton(
                                      label: l10n.alarmReadQuran,
                                      icon: Icons.menu_book_rounded,
                                      onPressed: () =>
                                          _open(PrayerAlarmTarget.quran),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _GlassButton(
                                      label: l10n.alarmQiblaDirection,
                                      icon: Icons.explore_outlined,
                                      onPressed: () =>
                                          _open(PrayerAlarmTarget.qibla),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (!widget.preview) const _AlarmBanner(),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// The banner under the buttons, once the ads setup allows it.
class _AlarmBanner extends StatelessWidget {
  const _AlarmBanner();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: FutureBuilder<void>(
        future: PrayerAlarmScreen.adsReady,
        builder: (context, snapshot) =>
            snapshot.connectionState == ConnectionState.done
            ? const BaseBannerAd(type: ScreenAds.prayerAlarm)
            : const SizedBox.shrink(),
      ),
    );
  }
}

/// The chosen picture, darkened a little
/// at the top and bottom so the texts and buttons read clearly.
class _Backdrop extends StatelessWidget {
  const _Backdrop({required this.picture});

  final String picture;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(picture, fit: BoxFit.cover),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withValues(alpha: .35),
                Colors.black.withValues(alpha: .05),
                Colors.black.withValues(alpha: .1),
                Colors.black.withValues(alpha: .45),
              ],
              stops: const [0, .3, .65, 1],
            ),
          ),
        ),
      ],
    );
  }
}

/// Prayer name over its time, in white with a soft shadow.
class _PrayerHeading extends StatelessWidget {
  const _PrayerHeading({required this.name, required this.time});

  final String name;
  final String time;

  static const _shadow = [
    Shadow(color: Color(0x99000000), blurRadius: 14, offset: Offset(0, 2)),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          name,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 30,
            height: 1.1,
            fontWeight: FontWeight.w700,
            shadows: _shadow,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          time,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 60,
            height: 1,
            fontWeight: FontWeight.w800,
            letterSpacing: 1,
            fontFeatures: [FontFeature.tabularFigures()],
            shadows: _shadow,
          ),
        ),
      ],
    );
  }
}

/// Round translucent button of the top corners (close, speaker).
class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Material(
          color: Colors.black.withValues(alpha: .28),
          child: IconButton(
            tooltip: tooltip,
            onPressed: onPressed,
            icon: AppIcon(icon, color: Colors.white),
          ),
        ),
      ),
    );
  }
}

/// "Pray now": the main, filled button in the skin's brand color.
class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({
    required this.label,
    required this.icon,
    required this.skin,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final AppSkin skin;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(14);
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: radius,
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.lerp(skin.primary, Colors.white, .12)!,
              skin.primaryDeep,
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .25),
              blurRadius: 14,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: radius,
            onTap: onPressed,
            child: _ButtonLabel(label: label, icon: icon, fontSize: 17),
          ),
        ),
      ),
    );
  }
}

/// Quran / Qibla: translucent grey buttons side by side.
class _GlassButton extends StatelessWidget {
  const _GlassButton({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(14);
    return ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Material(
          color: Colors.black.withValues(alpha: .32),
          child: InkWell(
            onTap: onPressed,
            child: SizedBox(
              height: 50,
              child: _ButtonLabel(label: label, icon: icon, fontSize: 14.5),
            ),
          ),
        ),
      ),
    );
  }
}

class _ButtonLabel extends StatelessWidget {
  const _ButtonLabel({
    required this.label,
    required this.icon,
    required this.fontSize,
  });

  final String label;
  final IconData icon;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppIcon(icon, color: Colors.white, size: fontSize + 5),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white,
                fontSize: fontSize,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
