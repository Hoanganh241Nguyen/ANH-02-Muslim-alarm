import 'dart:async';

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../onboarding/presentation/pages/onboarding_gate.dart';
import '../../../../core/widgets/app_icon.dart';

/// Memorize (Hifz) icon: an open book with a repeat badge, read as
/// "read it again and again".
class HifzIcon extends StatelessWidget {
  const HifzIcon({super.key, required this.color, required this.badgeColor});

  final Color color;
  final Color badgeColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 28,
      height: 26,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 0,
            top: 0,
            child: AppIcon(Icons.menu_book_rounded, color: color, size: 22),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: 15,
              height: 15,
              decoration: BoxDecoration(
                color: badgeColor,
                shape: BoxShape.circle,
                border: Border.all(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  width: 1.5,
                ),
              ),
              child: const AppIcon(
                Icons.repeat_rounded,
                color: Colors.white,
                size: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// One-time tip pointing at the Hifz button the first time someone opens
/// a surah.
///
/// Shown as a see-through route on top of the surah page as soon as the
/// page's open transition ends: back closes the tip (not the page under
/// it), and it is never shown once the page is leaving.
class HifzGuide {
  HifzGuide._();

  static const _seenKey = 'hifz_guide_seen';
  static Route<void>? _route;

  static bool get _seen {
    if (!Hive.isBoxOpen(OnboardingGate.boxName)) return true;
    return Hive.box(OnboardingGate.boxName).get(_seenKey) == true;
  }

  static void _markSeen() {
    if (Hive.isBoxOpen(OnboardingGate.boxName)) {
      Hive.box(OnboardingGate.boxName).put(_seenKey, true);
    }
  }

  /// Shows the tip under [anchor] unless it was seen before.
  static Future<void> maybeShow(BuildContext context, GlobalKey anchor) async {
    if (_seen || _route != null) return;
    final page = ModalRoute.of(context);
    // Wait only for the page's own open transition, not a fixed delay.
    final animation = page?.animation;
    if (animation != null && animation.status != AnimationStatus.completed) {
      final done = Completer<void>();
      void listener(AnimationStatus status) {
        if (status == AnimationStatus.completed ||
            status == AnimationStatus.dismissed ||
            status == AnimationStatus.reverse) {
          animation.removeStatusListener(listener);
          if (!done.isCompleted) done.complete();
        }
      }

      animation.addStatusListener(listener);
      await done.future;
    }
    // Leaving already (back pressed early) or something else on top.
    if (!context.mounted || _seen || _route != null) return;
    if (page != null && (!page.isCurrent || !page.isActive)) return;
    if (animation != null && animation.status != AnimationStatus.completed) {
      return;
    }
    final box = anchor.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.attached) return;
    final rect = box.localToGlobal(Offset.zero) & box.size;
    _markSeen();
    final navigator = Navigator.of(context);
    final route = PageRouteBuilder<void>(
      opaque: false,
      barrierColor: null,
      transitionDuration: Duration.zero,
      reverseTransitionDuration: Duration.zero,
      pageBuilder: (routeContext, _, _) => _HifzGuideOverlay(
        target: rect,
        onClose: () {
          if (_route != null && _route!.isActive) {
            Navigator.of(routeContext).removeRoute(_route!);
          }
          _route = null;
        },
      ),
    );
    _route = route;
    unawaited(
      navigator.push(route).whenComplete(() {
        if (identical(_route, route)) _route = null;
      }),
    );
  }

  /// Removes the tip, e.g. when the page closes.
  static void dismiss() {
    final route = _route;
    _route = null;
    if (route != null && route.isActive) {
      route.navigator?.removeRoute(route);
    }
  }
}

class _HifzGuideOverlay extends StatefulWidget {
  const _HifzGuideOverlay({required this.target, required this.onClose});

  final Rect target;
  final VoidCallback onClose;

  @override
  State<_HifzGuideOverlay> createState() => _HifzGuideOverlayState();
}

class _HifzGuideOverlayState extends State<_HifzGuideOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat();
  bool _closing = false;

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Future<void> _close() async {
    if (_closing) return;
    setState(() => _closing = true);
    await Future<void>.delayed(const Duration(milliseconds: 180));
    widget.onClose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final size = MediaQuery.sizeOf(context);
    final accent = AppColors.adaptiveAccent(context);
    final isDark = AppColors.isDark(context);
    final target = widget.target;
    final center = target.center;
    final radius = target.shortestSide / 2 + 6;
    const bubbleWidth = 260.0;
    final bubbleLeft = (center.dx - bubbleWidth + 40).clamp(
      12.0,
      size.width - bubbleWidth - 12,
    );
    final arrowX = center.dx - bubbleLeft;
    final bubbleTop = target.bottom + 14;
    final bubbleColor = isDark ? AppColors.darkCard : Colors.white;
    final textColor = AppColors.adaptiveInk(context);

    return AnimatedOpacity(
      opacity: _closing ? 0 : 1,
      duration: const Duration(milliseconds: 180),
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 260),
        builder: (context, t, child) => Opacity(opacity: t, child: child),
        child: Material(
          type: MaterialType.transparency,
          child: Stack(
            children: [
              // Dim everything but a hole around the button.
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: _close,
                  child: CustomPaint(
                    painter: _SpotlightPainter(center: center, radius: radius),
                  ),
                ),
              ),
              // Pulsing ring on the button.
              Positioned(
                left: center.dx - radius - 10,
                top: center.dy - radius - 10,
                width: (radius + 10) * 2,
                height: (radius + 10) * 2,
                child: IgnorePointer(
                  child: AnimatedBuilder(
                    animation: _c,
                    builder: (context, _) => CustomPaint(
                      painter: _PulsePainter(
                        t: _c.value,
                        radius: radius,
                        color: accent,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: bubbleLeft,
                top: bubbleTop,
                width: bubbleWidth,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        left: (arrowX - 9).clamp(14.0, bubbleWidth - 32),
                      ),
                      child: CustomPaint(
                        size: const Size(18, 9),
                        painter: _ArrowPainter(bubbleColor),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.fromLTRB(16, 14, 10, 8),
                      decoration: BoxDecoration(
                        color: bubbleColor,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: .25),
                            blurRadius: 18,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              HifzIcon(color: accent, badgeColor: accent),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  l10n.hifzTitle,
                                  style: TextStyle(
                                    color: textColor,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Padding(
                            padding: const EdgeInsets.only(right: 6),
                            child: Text(
                              l10n.hifzGuide,
                              style: TextStyle(
                                color: textColor.withValues(alpha: .78),
                                fontSize: 13.5,
                                height: 1.4,
                              ),
                            ),
                          ),
                          Align(
                            alignment: AlignmentDirectional.centerEnd,
                            child: TextButton(
                              onPressed: _close,
                              style: TextButton.styleFrom(
                                foregroundColor: accent,
                                textStyle: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              child: Text(l10n.gotIt),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SpotlightPainter extends CustomPainter {
  const _SpotlightPainter({required this.center, required this.radius});

  final Offset center;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(Offset.zero & size)
      ..addOval(Rect.fromCircle(center: center, radius: radius));
    canvas.drawPath(path, Paint()..color = Colors.black.withValues(alpha: .6));
  }

  @override
  bool shouldRepaint(_SpotlightPainter old) =>
      old.center != center || old.radius != radius;
}

class _PulsePainter extends CustomPainter {
  const _PulsePainter({
    required this.t,
    required this.radius,
    required this.color,
  });

  final double t;
  final double radius;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    canvas.drawCircle(
      c,
      radius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = color,
    );
    canvas.drawCircle(
      c,
      radius + 10 * t,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = color.withValues(alpha: (1 - t) * .8),
    );
  }

  @override
  bool shouldRepaint(_PulsePainter old) => old.t != t || old.color != color;
}

class _ArrowPainter extends CustomPainter {
  const _ArrowPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, size.height)
      ..lineTo(size.width / 2, 0)
      ..lineTo(size.width, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_ArrowPainter old) => old.color != color;
}
