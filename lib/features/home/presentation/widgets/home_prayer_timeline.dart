import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../prayer_alert/prayer_alert_page.dart';
import '../../../prayer_tracker/data/prayer_tracker_store.dart';
import '../../../prayer_tracker/presentation/widgets/prayer_check_button.dart';
import '../../domain/entities/alert_time.dart';
import '../../domain/entities/prayer_time.dart';
import '../providers/prayer_time_provider.dart';
import '../../../../core/widgets/app_icon.dart';

/// Today's five prayers, and sunrise (a sun: nothing to mark, as it is no
/// prayer), on the Home banner as a slim timeline: name and
/// time, a dot on a line that marks the prayer when tapped (gold check =
/// prayed, ring with a check = due, gold ring = next, small ring = ahead),
/// and an icon of how each prayer alerts (off, vibrate, silent, ding, chime,
/// adhan), which opens its alert settings ([PrayerAlertPage]). It replaces
/// the old list of five prayer cards.
class HomePrayerTimeline extends StatelessWidget {
  const HomePrayerTimeline({
    super.key,
    required this.provider,
    this.onBell = PrayerAlertPage.open,
  });

  final PrayerTimeProvider provider;

  /// The bell of a prayer, or of sunrise, was tapped.
  final void Function(BuildContext context, AlertTime time) onBell;

  static String prayerName(AppLocalizations l10n, PrayerType type) =>
      switch (type) {
        PrayerType.fajr => l10n.fajr,
        PrayerType.dhuhr => l10n.dhuhr,
        PrayerType.asr => l10n.asr,
        PrayerType.maghrib => l10n.maghrib,
        PrayerType.isha => l10n.isha,
      };

  /// How far along the day is, in dot steps: 0 at the first time,
  /// `count - 1` at the last, fractional between two.
  static double _progress(
    List<DateTime> times,
    PrayerTime? next,
    DateTime now,
  ) {
    if (times.isEmpty) return 0;
    // The next one is the first of a day: nothing done yet.
    if (next?.type == PrayerType.values.first) return 0;
    final k = times.indexWhere((t) => t.isAfter(now));
    if (k < 0) return (times.length - 1).toDouble();
    if (k == 0) return 0;
    final prev = times[k - 1];
    final span = times[k].difference(prev).inSeconds;
    if (span <= 0) return k.toDouble();
    final done = now.difference(prev).inSeconds / span;
    return (k - 1) + done.clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final next = provider.nextPrayer;
    final store = PrayerTrackerStore.instance..ensureLoaded();
    final now = DateTime.now();

    // In the day's order; sunrise once it is known.
    final stops = [
      for (final time in AlertTime.values)
        if (provider.timeOf(time) case final at?) (time: time, at: at),
    ];

    Widget columns(Widget Function(AlertTime time, DateTime at) cell) {
      return Row(
        children: [for (final s in stops) Expanded(child: cell(s.time, s.at))],
      );
    }

    bool isNext(AlertTime time) => next != null && next.type == time.prayer;

    return ListenableBuilder(
      listenable: store,
      builder: (context, _) => Column(
        children: [
          columns(
            (time, at) => _Label(
              name: switch (time.prayer) {
                final prayer? => prayerName(l10n, prayer),
                null => l10n.sunriseShort,
              },
              time: DateFormat(l10n.hhMmA, l10n.localeName).format(at),
              isNext: isNext(time),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 36,
            child: Stack(
              children: [
                // Connectors run between the dots, leaving a gap around
                // each one; gold fills them up to "now", so the line shows
                // how far the day has gone toward the next prayer.
                Positioned.fill(
                  child: CustomPaint(
                    painter: _TrackPainter(
                      progress: _progress(
                        [for (final s in stops) s.at],
                        next,
                        now,
                      ),
                      count: stops.length,
                      gold: AppColors.softGold,
                    ),
                  ),
                ),
                columns((time, at) {
                  final prayer = time.prayer;
                  if (prayer == null) {
                    return _Sun(
                      risen: !at.isAfter(now),
                      onTap: () => onBell(context, time),
                    );
                  }
                  final day = DateTime(at.year, at.month, at.day);
                  // Tapping a dot marks the prayer (as the check buttons
                  // did); refused with a note before its time.
                  return Semantics(
                    button: true,
                    label: l10n.markAsPrayed(prayerName(l10n, prayer)),
                    excludeSemantics: true,
                    child: InkResponse(
                      radius: 22,
                      onTap: () => togglePrayerMark(
                        context,
                        prayer: prayer,
                        day: day,
                        startsAt: at,
                        source: 'home_timeline',
                      ),
                      child: SizedBox(
                        height: 36,
                        child: Center(
                          child: _Dot(
                            isNext: isNext(time),
                            isPrayed: store.isPrayed(day, prayer),
                            hasPassed: !at.isAfter(now),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 8),
          columns(
            (time, _) => Center(
              child: _Bell(time: time, provider: provider, onBell: onBell),
            ),
          ),
        ],
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label({required this.name, required this.time, required this.isNext});

  final String name;
  final String time;
  final bool isNext;

  @override
  Widget build(BuildContext context) {
    final color = isNext ? AppColors.softGold : Colors.white;
    return Column(
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            name,
            maxLines: 1,
            style: TextStyle(
              color: color.withValues(alpha: isNext ? 1 : .85),
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 2),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            time,
            maxLines: 1,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }
}

/// Sunrise on the line: gold once the sun is up. Nothing to mark.
class _Sun extends StatelessWidget {
  const _Sun({required this.risen, required this.onTap});

  final bool risen;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    // Its bell below says the same and is labelled.
    child: InkResponse(
      radius: 22,
      onTap: onTap,
      child: SizedBox(
        height: 36,
        child: Center(
          child: AppIcon(
            Icons.wb_sunny_rounded,
            size: 22,
            color: risen
                ? AppColors.softGold
                : Colors.white.withValues(alpha: .6),
          ),
        ),
      ),
    ),
  );
}

class _TrackPainter extends CustomPainter {
  _TrackPainter({
    required this.progress,
    required this.count,
    required this.gold,
  });

  final double progress;
  final int count;
  final Color gold;

  /// Space kept clear on each side of a dot's centre.
  static const double _gap = 18;
  static const double _thickness = 3;

  @override
  void paint(Canvas canvas, Size size) {
    if (count < 2) return;
    final cell = size.width / count;
    final y = size.height / 2;
    final base = Paint()
      ..color = Colors.white.withValues(alpha: .22)
      ..strokeWidth = _thickness
      ..strokeCap = StrokeCap.round;
    final fill = Paint()
      ..color = gold
      ..strokeWidth = _thickness
      ..strokeCap = StrokeCap.round;
    final glow = Paint()
      ..color = gold.withValues(alpha: .55)
      ..strokeWidth = _thickness + 3
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);

    for (var i = 0; i < count - 1; i++) {
      final x0 = cell * (i + .5) + _gap;
      final x1 = cell * (i + 1.5) - _gap;
      if (x1 <= x0) continue;
      canvas.drawLine(Offset(x0, y), Offset(x1, y), base);
      final f = (progress - i).clamp(0.0, 1.0);
      if (f <= 0) continue;
      final xf = x0 + (x1 - x0) * f;
      canvas.drawLine(Offset(x0, y), Offset(xf, y), glow);
      canvas.drawLine(Offset(x0, y), Offset(xf, y), fill);
      // A small bright head where "now" sits inside a gap.
      if (f < 1) {
        canvas.drawCircle(Offset(xf, y), 3.5, Paint()..color = gold);
        canvas.drawCircle(
          Offset(xf, y),
          1.5,
          Paint()..color = Colors.white.withValues(alpha: .9),
        );
      }
    }
  }

  @override
  bool shouldRepaint(_TrackPainter old) =>
      old.progress != progress || old.count != count || old.gold != gold;
}

class _Dot extends StatelessWidget {
  const _Dot({
    required this.isNext,
    required this.isPrayed,
    required this.hasPassed,
  });

  final bool isNext;
  final bool isPrayed;

  /// The prayer's time has come, so it can be marked.
  final bool hasPassed;

  @override
  Widget build(BuildContext context) {
    final gold = AppColors.softGold;
    final Widget child;
    if (isPrayed) {
      child = Container(
        key: const ValueKey('prayed'),
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color.lerp(gold, Colors.white, .35)!, gold],
          ),
          border: Border.all(
            color: Colors.white.withValues(alpha: .35),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(color: gold.withValues(alpha: .5), blurRadius: 10),
          ],
        ),
        child: AppIcon(
          Icons.check_rounded,
          size: 17,
          weight: 700,
          color: AppColors.darkBackground,
        ),
      );
    } else if (hasPassed) {
      // Due and not yet marked: a soft glass ring with a faint check
      // invites the tap.
      child = Container(
        key: const ValueKey('due'),
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: .10),
          shape: BoxShape.circle,
          border: Border.all(
            color: isNext ? gold : Colors.white.withValues(alpha: .85),
            width: 1.6,
          ),
        ),
        child: AppIcon(
          Icons.check_rounded,
          size: 15,
          color: Colors.white.withValues(alpha: .5),
        ),
      );
    } else if (isNext) {
      child = _NextDot(key: const ValueKey('next'), gold: gold);
    } else {
      // Still ahead.
      child = Container(
        key: const ValueKey('ahead'),
        width: 12,
        height: 12,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: .08),
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withValues(alpha: .55),
            width: 1.5,
          ),
        ),
      );
    }
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      transitionBuilder: (c, a) => ScaleTransition(
        scale: CurvedAnimation(parent: a, curve: Curves.easeOutBack),
        child: FadeTransition(opacity: a, child: c),
      ),
      child: child,
    );
  }
}

/// The coming prayer: a gold ring with a centre dot and a slow, breathing
/// halo around it.
class _NextDot extends StatefulWidget {
  const _NextDot({super.key, required this.gold});

  final Color gold;

  @override
  State<_NextDot> createState() => _NextDotState();
}

class _NextDotState extends State<_NextDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  )..repeat();

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gold = widget.gold;
    return SizedBox(
      width: 32,
      height: 32,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _pulse,
            builder: (context, _) {
              final t = Curves.easeOut.transform(_pulse.value);
              return Container(
                width: 20 + 12 * t,
                height: 20 + 12 * t,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: gold.withValues(alpha: .35 * (1 - t)),
                ),
              );
            },
          ),
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.darkBackground.withValues(alpha: .6),
              border: Border.all(color: gold, width: 2.5),
              boxShadow: [
                BoxShadow(color: gold.withValues(alpha: .55), blurRadius: 10),
              ],
            ),
            alignment: Alignment.center,
            child: Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(color: gold, shape: BoxShape.circle),
            ),
          ),
        ],
      ),
    );
  }
}

/// How the prayer (or sunrise) alerts (off, vibrate, silent, ding, chime, adhan), as set on
/// its alert page, which a tap opens. A small badge: it vibrates too.
class _Bell extends StatelessWidget {
  const _Bell({
    required this.time,
    required this.provider,
    required this.onBell,
  });

  final AlertTime time;
  final PrayerTimeProvider provider;
  final void Function(BuildContext context, AlertTime time) onBell;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final look = alertLook(l10n, provider, time);
    final name = switch (time.prayer) {
      final prayer? => HomePrayerTimeline.prayerName(l10n, prayer),
      null => l10n.prayerAlertSunrise,
    };

    return Semantics(
      button: true,
      label: '$name: ${look.label}',
      excludeSemantics: true,
      child: InkResponse(
        radius: 22,
        onTap: () => onBell(context, time),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 32,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: look.on
                    ? Colors.white.withValues(alpha: .16)
                    : Colors.black.withValues(alpha: .18),
                borderRadius: BorderRadius.circular(14),
              ),
              child: AppIcon(
                look.icon,
                size: 19,
                color: look.on
                    ? Colors.white
                    : Colors.white.withValues(alpha: .55),
              ),
            ),
            if (look.vibrates)
              PositionedDirectional(
                end: -5,
                bottom: -4,
                child: Container(
                  key: ValueKey('vibrates_${time.name}'),
                  width: 15,
                  height: 15,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.softGold,
                    shape: BoxShape.circle,
                  ),
                  child: AppIcon(
                    Icons.vibration_rounded,
                    size: 10,
                    color: AppColors.darkBackground,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
