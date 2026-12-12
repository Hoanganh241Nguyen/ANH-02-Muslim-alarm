import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/services/premium_service.dart';
import '../../../../core/services/reward_points_service.dart';
import '../../../../core/theme/skin_controller.dart';
import '../../../../language/generated/app_localizations.dart';
import '../pages/skin_page.dart';
import '../../../../core/offline/offline_gate.dart';
import '../../../../core/offline/offline_guard.dart';
import '../../../../core/widgets/app_icon.dart';

/// Theme button for the Home app bar. Always lit (gold fill and border)
/// so the themes stay easy to find; until the user has opened the skins page
/// once it also glows, pulses with rings and wears a "NEW" tag. After that the
/// glow is left to Premium beside it, and a red dot shows while today's gift of points is waiting.
class SkinShortcutButton extends StatefulWidget {
  const SkinShortcutButton({super.key});

  @override
  State<SkinShortcutButton> createState() => _SkinShortcutButtonState();
}

class _SkinShortcutButtonState extends State<SkinShortcutButton>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    SkinController.instance.addListener(_syncPulse);
    PremiumService.instance.active.addListener(_syncPulse);
    _syncPulse();
  }

  void _syncPulse() {
    final highlight = _lit && !SkinController.instance.skinsSeen;
    if (highlight && !_pulse.isAnimating) {
      _pulse.repeat();
    } else if (!highlight && _pulse.isAnimating) {
      _pulse
        ..stop()
        ..value = 0;
    }
  }

  /// Back in the app, maybe on a new day: the gift dot may be due.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && mounted) setState(() {});
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    SkinController.instance.removeListener(_syncPulse);
    PremiumService.instance.active.removeListener(_syncPulse);
    _pulse.dispose();
    super.dispose();
  }

  /// Lit only while there are themes to sell: once Premium is bought every
  /// theme is open, so the button looks like the other header buttons.
  bool get _lit => !PremiumService.instance.isPremium;

  void _open() {
    final isNew = !SkinController.instance.skinsSeen;
    AnalyticsService().trackButtonTap(
      'home',
      'skins_shortcut',
      params: {'is_new': isNew},
    );
    SkinController.instance.markSkinsSeen();
    SkinPage.open(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = AppColors.softGold;
    return ListenableBuilder(
      listenable: Listenable.merge([
        SkinController.instance,
        PremiumService.instance.active,
        RewardPointsService.instance,
      ]),
      builder: (context, _) {
        final lit = _lit;
        final highlight = lit && !SkinController.instance.skinsSeen;
        final giftDot =
            lit && !highlight && RewardPointsService.instance.dailyGiftReady;
        return Tooltip(
          message: l10n.skinsTitle,
          child: OfflineDim(
            feature: OfflineFeature.skins,
            badgeInset: -4,
            badgeSize: 14,
            child: SizedBox(
              width: 42,
              height: 42,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  if (highlight)
                    // Two rings spreading out from the button, half a beat apart.
                    AnimatedBuilder(
                      animation: _pulse,
                      builder: (context, _) => CustomPaint(
                        size: const Size(42, 42),
                        painter: _RipplePainter(
                          progress: _pulse.value,
                          color: accent,
                        ),
                      ),
                    ),
                  if (highlight)
                    IgnorePointer(
                      child: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: accent.withValues(alpha: .45),
                              blurRadius: 14,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                      ),
                    ),
                  Material(
                    color: lit
                        ? Color.alphaBlend(
                            accent.withValues(alpha: .22),
                            AppColors.adaptiveCard(context, lightAlpha: .72),
                          )
                        : AppColors.adaptiveCard(context, lightAlpha: .72),
                    shape: lit
                        ? CircleBorder(
                            side: BorderSide(
                              color: accent.withValues(alpha: .7),
                            ),
                          )
                        : const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: _open,
                      child: SizedBox(
                        width: 42,
                        height: 42,
                        child: AppIcon(
                          AppIcons.palette,
                          color: accent,
                          size: 24,
                        ),
                      ),
                    ),
                  ),
                  if (giftDot)
                    PositionedDirectional(
                      top: 0,
                      end: 0,
                      child: IgnorePointer(
                        child: Container(
                          width: 11,
                          height: 11,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE5484D),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.darkBackground,
                              width: 1.4,
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (highlight)
                    PositionedDirectional(
                      top: -7,
                      end: -10,
                      child: IgnorePointer(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 1.5,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE5484D),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: AppColors.darkBackground,
                              width: 1.4,
                            ),
                          ),
                          child: Text(
                            l10n.newBadge,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 8.5,
                              fontWeight: FontWeight.w900,
                              height: 1.2,
                              letterSpacing: .3,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _RipplePainter extends CustomPainter {
  _RipplePainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final base = size.width / 2;
    for (final offset in [0.0, .5]) {
      final t = (progress + offset) % 1.0;
      final radius = base + t * 14;
      final alpha = (1 - t) * .55;
      canvas.drawCircle(
        center,
        radius,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.2 * (1 - t) + .6
          ..color = color.withValues(alpha: alpha),
      );
    }
  }

  @override
  bool shouldRepaint(_RipplePainter old) =>
      old.progress != progress || old.color != color;
}
