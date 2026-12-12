import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/reward_points_service.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../../core/widgets/app_icon.dart';

/// The round of daily gifts, every amount shown up front, and the button to
/// claim today's.
class DailyGiftCard extends StatelessWidget {
  const DailyGiftCard({super.key, required this.onClaim});

  final VoidCallback onClaim;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = AppColors.softGold;
    final points = RewardPointsService.instance;
    const gifts = RewardPointsService.dailyGifts;
    return ListenableBuilder(
      listenable: points,
      builder: (context, _) {
        final ready = points.dailyGiftReady;
        final claimed = points.dailyGiftsClaimed;
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.darkCard.withValues(alpha: .86),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: accent.withValues(alpha: ready ? .6 : .2),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  AppIcon(Icons.card_giftcard_rounded, color: accent, size: 22),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.dailyGiftTitle,
                      style: TextStyle(
                        color: AppColors.darkText,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  for (var i = 0; i < gifts.length; i++) ...[
                    if (i > 0) const SizedBox(width: 4),
                    Expanded(
                      child: _GiftTile(
                        label: l10n.dailyGiftDay(i + 1),
                        points: gifts[i],
                        claimed: i < claimed,
                        today: ready && i == claimed,
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 10),
              if (ready)
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: accent,
                    foregroundColor: AppColors.darkBackground,
                  ),
                  onPressed: onClaim,
                  child: Text(
                    l10n.dailyGiftClaim(gifts[claimed]),
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              Text(
                ready ? l10n.dailyGiftHint : l10n.inviteDoneToday,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.darkSecondaryText,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _GiftTile extends StatelessWidget {
  const _GiftTile({
    required this.label,
    required this.points,
    required this.claimed,
    required this.today,
  });

  final String label;
  final int points;
  final bool claimed;
  final bool today;

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.softGold;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 7),
      decoration: BoxDecoration(
        color: accent.withValues(
          alpha: today
              ? .24
              : claimed
              ? .12
              : .04,
        ),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          width: today ? 1.5 : 1,
          color: accent.withValues(alpha: today ? .9 : .15),
        ),
      ),
      child: Column(
        children: [
          // Long labels shrink: seven tiles share a phone's width.
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label,
              maxLines: 1,
              style: TextStyle(
                color: AppColors.darkSecondaryText,
                fontSize: 10.5,
              ),
            ),
          ),
          const SizedBox(height: 4),
          AppIcon(
            claimed ? Icons.check_circle_rounded : Icons.stars_rounded,
            color: accent.withValues(alpha: claimed || today ? 1 : .5),
            size: 18,
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              '+$points',
              maxLines: 1,
              style: TextStyle(
                color: accent,
                fontSize: 12.5,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
