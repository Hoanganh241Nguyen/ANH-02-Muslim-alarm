import 'package:flutter/material.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_skin.dart';
import '../../../../core/theme/skin_backdrop.dart';
import '../../../../core/theme/skin_controller.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../../core/widgets/app_icon.dart';

/// Preview of the prayer-time skin as four hanging panels (tranh tứ bình),
/// each the real skin it switches to: Fajr, Dhuhr, Maghrib and Isha, framed
/// in that skin's accent, so it reads at a glance as "this theme changes
/// through the day". The panel of the period now is framed brighter.
class PrayerPeriodsPreview extends StatelessWidget {
  const PrayerPeriodsPreview({super.key});

  /// Prayer period (0 Fajr .. 4 Isha) shown by each panel; Asr shares the
  /// Dhuhr panel.
  static const _periods = [0, 1, 3, 4];

  /// Panel of the period now.
  static int currentPanel() {
    final skin = SkinController.periodSkinAt(
      DateTime.now(),
      SkinController.prayerTimes?.call(),
    );
    final period = AppSkins.prayerPeriodSkins.entries
        .firstWhere(
          (e) => e.value == skin.id,
          orElse: () => const MapEntry(1, ''),
        )
        .key;
    return const [0, 1, 1, 2, 3][period];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final labels = [l10n.fajr, l10n.dhuhr, l10n.maghrib, l10n.isha];
    const icons = [
      AppIcons.fajr,
      Icons.wb_sunny_rounded,
      Icons.wb_twilight_rounded,
      Icons.nightlight_round,
    ];
    final current = currentPanel();
    final gold = AppColors.softGold;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: ColoredBox(
        color: const Color(0xFF0B0E1A),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(6, 10, 6, 6),
          child: Row(
            children: [
              for (var i = 0; i < 4; i++) ...[
                if (i > 0) const SizedBox(width: 4),
                Expanded(
                  child: _Panel(
                    skin: AppSkins.byId(
                      AppSkins.prayerPeriodSkins[_periods[i]],
                    ),
                    label: labels[i],
                    icon: icons[i],
                    now: i == current,
                    cord: gold,
                    cacheWidth: (90 * dpr).round(),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({
    required this.skin,
    required this.label,
    required this.icon,
    required this.now,
    required this.cord,
    required this.cacheWidth,
  });

  final AppSkin skin;
  final String label;
  final IconData icon;
  final bool now;
  final Color cord;
  final int cacheWidth;

  @override
  Widget build(BuildContext context) {
    final accent = skin.accent;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Hanging cord and knob above the panel.
        Positioned(
          top: -7,
          left: 0,
          right: 0,
          child: Column(
            children: [
              Container(
                width: 4,
                height: 4,
                decoration: BoxDecoration(color: cord, shape: BoxShape.circle),
              ),
              Container(width: 1, height: 3, color: cord.withValues(alpha: .6)),
            ],
          ),
        ),
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              boxShadow: now
                  ? [
                      BoxShadow(
                        color: accent.withValues(alpha: .6),
                        blurRadius: 9,
                      ),
                    ]
                  : null,
            ),
            // Frame drawn over the picture, in this skin's accent.
            foregroundDecoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: accent.withValues(alpha: now ? 1 : .55),
                width: now ? 1.8 : 1,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  SkinBackdropView(
                    skin: skin,
                    scale: .5,
                    cacheWidth: cacheWidth,
                  ),
                  // Shade under the name; the skin's own accent shows below.
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          skin.background.withValues(alpha: 0),
                          skin.background.withValues(alpha: .85),
                        ],
                        stops: const [.55, 1],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(3, 8, 3, 6),
                    child: Column(
                      children: [
                        AppIcon(icon, size: 14, color: accent),
                        const Spacer(),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            label,
                            maxLines: 1,
                            style: TextStyle(
                              color: skin.text,
                              fontSize: 9.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        // The skin's button color, as a small bar.
                        Container(
                          height: 4,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            color: accent,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
