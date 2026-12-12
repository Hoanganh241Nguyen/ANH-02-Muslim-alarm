import 'package:flutter/material.dart';

import '../../language/generated/app_localizations.dart';
import '../constants/app_colors.dart';
import '../services/analytics_service.dart';
import '../services/invite_service.dart';
import '../services/reward_points_service.dart';
import 'app_icon.dart';

/// Explains the invite rewards (Points for the user once a day, Points for
/// the friend who installs) and shares the link.
Future<void> showInviteFriendsSheet(
  BuildContext context, {
  required String from,
}) {
  AnalyticsService().trackEvent('invite_sheet_open', params: {'from': from});
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (sheetContext) => _InviteSheet(from: from),
  );
}

class _InviteSheet extends StatelessWidget {
  const _InviteSheet({required this.from});

  final String from;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final text = isDark ? Colors.white : AppColors.ink;
    final accent = isDark ? AppColors.softGold : AppColors.emerald;
    final points = RewardPointsService.instance;
    return SafeArea(
      top: false,
      child: Container(
        margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : Colors.white,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: accent.withValues(alpha: .25)),
        ),
        child: ListenableBuilder(
          listenable: points,
          builder: (context, _) {
            final doneToday = points.isDone(DailyTask.invite);
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: text.withValues(alpha: .2),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: accent.withValues(alpha: .15),
                  ),
                  child: AppIcon(
                    Icons.card_giftcard_rounded,
                    color: accent,
                    size: 34,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  l10n.inviteSheetTitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: text,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 16),
                _RewardRow(
                  icon: Icons.person_rounded,
                  label: l10n.inviteRewardYou,
                  points: InviteService.inviterPoints,
                  note: doneToday ? l10n.inviteDoneToday : null,
                  accent: accent,
                  text: text,
                ),
                const SizedBox(height: 10),
                _RewardRow(
                  icon: Icons.people_alt_rounded,
                  label: l10n.inviteRewardFriend,
                  points: InviteService.friendPoints,
                  accent: accent,
                  text: text,
                ),
                const SizedBox(height: 14),
                Text(
                  l10n.inviteSheetBody,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: text.withValues(alpha: .6),
                    fontSize: 12.5,
                    height: 1.4,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: Builder(
                    builder: (buttonContext) => FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: accent,
                        foregroundColor: isDark ? AppColors.ink : Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: () => InviteService.instance.share(
                        buttonContext,
                        from: from,
                      ),
                      icon: const AppIcon(Icons.share_rounded),
                      label: Text(
                        l10n.inviteShareButton,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _RewardRow extends StatelessWidget {
  const _RewardRow({
    required this.icon,
    required this.label,
    required this.points,
    required this.accent,
    required this.text,
    this.note,
  });

  final IconData icon;
  final String label;
  final int points;
  final String? note;
  final Color accent;
  final Color text;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: .08),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          AppIcon(icon, color: accent, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: text,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (note != null)
                  Text(
                    note!,
                    style: TextStyle(
                      color: text.withValues(alpha: .5),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
          ),
          Text(
            '+${l10n.pointsBalance(points)}',
            style: TextStyle(
              color: accent,
              fontSize: 15,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}
