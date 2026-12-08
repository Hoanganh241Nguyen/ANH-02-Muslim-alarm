part of '../home_page.dart';

/// Asks to turn off battery optimisation so adhan alarms ring on time.
/// Shown from MainPage's startup queue; completes when it is closed.
Future<void> showBatteryOptimizationDialog(BuildContext context) {
  {
    final l10n = AppLocalizations.of(context);
    return showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: .6),
      builder: (context) {
        final palette = _BatteryDialogPalette.of(context);
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 22),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 360),
            decoration: BoxDecoration(
              color: palette.background,
              borderRadius: BorderRadius.circular(28),
              border: palette.isDark
                  ? Border.all(
                      color: AppColors.softGold.withValues(alpha: 0.18),
                    )
                  : null,
              boxShadow: [
                BoxShadow(
                  color: palette.isDark
                      ? Colors.black.withValues(alpha: 0.4)
                      : AppColors.ink.withValues(alpha: 0.18),
                  blurRadius: 34,
                  offset: const Offset(0, 18),
                ),
              ],
            ),
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 22, 22, 18),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Align(
                        alignment: Alignment.center,
                        child: Image.asset(
                          'assets/images/icon/ic_battery_dialog.webp',
                          width: 96,
                          height: 96,
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        l10n.optimizeAdhanPerformance,
                        textAlign: TextAlign.center,
                        style: AppTypography.sectionTitle(
                          context,
                          color: palette.text,
                          size: 21,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.keepPrayerCallsReliableEvenWhenTheApp,
                        textAlign: TextAlign.center,
                        style: AppTypography.body(
                          context,
                          color: palette.text.withValues(alpha: 0.88),
                          size: 13,
                          weight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Container(
                        height: 1,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              AppColors.gold.withValues(alpha: 0.45),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: palette.groupFill,
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(
                            color: palette.accent.withValues(alpha: 0.1),
                          ),
                        ),
                        child: Column(
                          children: [
                            _buildInstructionItem(
                              context,
                              step: '1',
                              icon: SvgPicture.asset(
                                'assets/images/icon/ic_battery.svg',
                                width: 30,
                                height: 30,
                                fit: BoxFit.contain,
                              ),
                              title: l10n.disableBatteryOptimization,
                              subtitle: l10n.allowTheAppToRunInTheBackground,
                            ),
                            const SizedBox(height: 10),
                            _buildInstructionItem(
                              context,
                              step: '2',
                              icon: Icon(
                                AppIcons.sync,
                                color: palette.accent,
                                size: 30,
                              ),
                              title: l10n.enableAutoStart,
                              subtitle:
                                  l10n.recommendedForXiaomiOppoVivoAndHuawei,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            AnalyticsService().trackButtonTap(
                              'home',
                              'battery_dialog_later',
                            );
                            Navigator.pop(context);
                          },
                          child: Text(
                            l10n.later.toUpperCase(),
                            style: AppTypography.caption(
                              context,
                              color: palette.accent,
                              size: 12,
                              weight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 2),
                      OutlinedButton.icon(
                        onPressed: () async {
                          AnalyticsService().trackButtonTap(
                            'home',
                            'disable_battery_optimization',
                          );
                          await BatteryService.requestIgnoreBatteryOptimizations();
                          if (context.mounted) Navigator.pop(context);
                        },
                        icon: const Icon(AppIcons.shield, size: 20),
                        label: Text(
                          l10n.disableOptimization.toUpperCase(),
                          style: AppTypography.caption(
                            context,
                            size: 12,
                            weight: FontWeight.w900,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: palette.accent,
                          side: BorderSide(
                            color: palette.accent.withValues(alpha: 0.75),
                          ),
                          minimumSize: const Size(double.infinity, 46),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton.icon(
                        onPressed: () async {
                          AnalyticsService().trackButtonTap(
                            'home',
                            'open_autostart_settings',
                          );
                          await BatteryService.openAutostartSettings();
                          if (context.mounted) Navigator.pop(context);
                        },
                        icon: const Icon(AppIcons.rocketLaunch, size: 20),
                        label: Text(
                          l10n.openAutoStart.toUpperCase(),
                          style: AppTypography.caption(
                            context,
                            color: palette.onAccent,
                            size: 12,
                            weight: FontWeight.w900,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: palette.accent,
                          foregroundColor: palette.onAccent,
                          elevation: 0,
                          minimumSize: const Size(double.infinity, 48),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  right: 12,
                  top: 12,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: palette.isDark
                            ? Colors.white.withValues(alpha: 0.14)
                            : AppColors.ink.withValues(alpha: 0.9),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        AppIcons.close,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

Widget _buildInstructionItem(
  BuildContext context, {
  required String step,
  required Widget icon,
  required String title,
  required String subtitle,
}) {
  final palette = _BatteryDialogPalette.of(context);
  return Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: palette.itemFill,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: palette.accent.withValues(alpha: 0.08)),
    ),
    child: Row(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: palette.accent.withValues(
                  alpha: palette.isDark ? 0.12 : 0.08,
                ),
                shape: BoxShape.circle,
              ),
              child: Center(child: icon),
            ),
            Positioned(
              right: -2,
              top: -2,
              child: Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  color: palette.accent,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    step,
                    style: AppTypography.caption(
                      context,
                      color: palette.onAccent,
                      size: 10,
                      weight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTypography.body(
                  context,
                  color: palette.text,
                  size: 13,
                  weight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: AppTypography.caption(
                  context,
                  color: palette.text.withValues(alpha: 0.82),
                  size: 12,
                  weight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

/// Battery dialog colors: the original ivory look in light mode, the night
/// emerald + gold look (as in Settings) in dark mode.
class _BatteryDialogPalette {
  const _BatteryDialogPalette._({
    required this.isDark,
    required this.background,
    required this.text,
    required this.accent,
    required this.onAccent,
    required this.groupFill,
    required this.itemFill,
  });

  factory _BatteryDialogPalette.of(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    if (isDark) {
      return _BatteryDialogPalette._(
        isDark: true,
        background: AppColors.quranDarkBg,
        text: Colors.white,
        accent: AppColors.softGold,
        onAccent: AppColors.darkBackground,
        groupFill: Colors.white.withValues(alpha: 0.04),
        itemFill: AppColors.darkCard.withValues(alpha: 0.86),
      );
    }
    return _BatteryDialogPalette._(
      isDark: false,
      background: AppColors.selectorBg,
      text: AppColors.ink,
      accent: AppColors.emerald,
      onAccent: Colors.white,
      groupFill: Colors.white.withValues(alpha: 0.38),
      itemFill: Colors.white.withValues(alpha: 0.72),
    );
  }

  final bool isDark;
  final Color background;
  final Color text;
  final Color accent;
  final Color onAccent;
  final Color groupFill;
  final Color itemFill;
}
