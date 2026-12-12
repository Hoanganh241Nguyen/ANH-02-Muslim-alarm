import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/art_card.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../prayer_tracker/data/prayer_tracker_store.dart';
import '../../domain/entities/prayer_time.dart';
import 'streak_badge.dart';
import '../../../../core/widgets/app_icon.dart';

/// Today's prayers marked so far, on a row of five lamps: a ring of five
/// arcs, a hint that the banner's dots mark them, and the streak of complete
/// days. [onTap] opens the Prayer Tracker.
class PrayedTodayCard extends StatelessWidget {
  const PrayedTodayCard({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final store = PrayerTrackerStore.instance..ensureLoaded();
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);
        final excused = store.isExcused(today);
        final count = store.prayedCount(today);
        final title = excused ? l10n.periodExcusedDay : l10n.prayedToday(count);
        return Semantics(
          button: true,
          label: '$title, ${l10n.prayerTracker}',
          child: ArtCard(
            art: CardArt.prayersToday,
            radius: 22,
            minHeight: 104,
            highlight: !excused && count == 5,
            padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 6, 12),
            onTap: onTap,
            child: Row(
              children: [
                _Ring(
                  prayed: [
                    for (final p in PrayerType.values) store.isPrayed(today, p),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.body(
                          context,
                          size: 14.5,
                          weight: FontWeight.w800,
                          color: OnArt.title,
                          shadows: OnArt.shadow,
                        ).copyWith(height: 1.2),
                      ),
                      if (!excused && count < 5) ...[
                        const SizedBox(height: 3),
                        Text(
                          l10n.tapTimelineToMark,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.body(
                            context,
                            size: 12,
                            color: OnArt.caption,
                            shadows: OnArt.shadow,
                          ).copyWith(height: 1.25),
                        ),
                      ],
                      const SizedBox(height: 7),
                      StreakBadge(store.currentStreak(now)),
                    ],
                  ),
                ),
                const ArtChevron(),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Five arcs round a mosque, one for each prayer in its order; lit in gold
/// when it has been prayed.
class _Ring extends StatelessWidget {
  const _Ring({required this.prayed});

  final List<bool> prayed;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: 58,
    child: CustomPaint(
      painter: _RingPainter(prayed),
      child: const AppIcon(Icons.mosque_rounded, color: OnArt.gold, size: 30),
    ),
  );
}

class _RingPainter extends CustomPainter {
  const _RingPainter(this.prayed);

  final List<bool> prayed;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final rect = Rect.fromCircle(center: c, radius: size.width / 2 - 3);
    canvas.drawCircle(
      c,
      size.width / 2 - 3,
      Paint()..color = const Color(0x66000000),
    );
    final step = 2 * math.pi / prayed.length;
    const gap = .3;
    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 5;
    for (var i = 0; i < prayed.length; i++) {
      canvas.drawArc(
        rect,
        -math.pi / 2 + i * step + gap / 2,
        step - gap,
        false,
        arc
          ..color = prayed[i]
              ? OnArt.gold
              : Colors.white.withValues(alpha: .26),
      );
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) {
    for (var i = 0; i < prayed.length; i++) {
      if (old.prayed[i] != prayed[i]) return true;
    }
    return false;
  }
}
