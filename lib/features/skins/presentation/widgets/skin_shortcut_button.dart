import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/theme/skin_controller.dart';
import '../../../../language/generated/app_localizations.dart';
import '../pages/skin_page.dart';

/// Theme button for the Home app bar. Always lit (gold fill, border and a
/// soft glow) so the themes stay easy to find; until the user has opened the
/// skins page once it also pulses with rings and wears a "NEW" tag.
class SkinShortcutButton extends StatefulWidget {
  const SkinShortcutButton({super.key});

  @override
  State<SkinShortcutButton> createState() => _SkinShortcutButtonState();
}

class _SkinShortcutButtonState extends State<SkinShortcutButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  );

  @override
  void initState() {
    super.initState();
    SkinController.instance.addListener(_syncPulse);
    _syncPulse();
  }

  void _syncPulse() {
    final highlight = !SkinController.instance.skinsSeen;
    if (highlight && !_pulse.isAnimating) {
      _pulse.repeat();
    } else if (!highlight && _pulse.isAnimating) {
      _pulse
        ..stop()
        ..value = 0;
    }
  }

  @override
  void dispose() {
    SkinController.instance.removeListener(_syncPulse);
    _pulse.dispose();
    super.dispose();
  }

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
      listenable: SkinController.instance,
      builder: (context, _) {
        final highlight = !SkinController.instance.skinsSeen;
        return Tooltip(
          message: l10n.skinsTitle,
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
                // Steady glow behind the button, there whether new or not.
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
                  color: Color.alphaBlend(
                    accent.withValues(alpha: .22),
                    AppColors.adaptiveCard(context, lightAlpha: .72),
                  ),
                  shape: CircleBorder(
                    side: BorderSide(color: accent.withValues(alpha: .7)),
                  ),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: _open,
                    child: SizedBox(
                      width: 42,
                      height: 42,
                      child: Icon(AppIcons.palette, color: accent, size: 21),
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
