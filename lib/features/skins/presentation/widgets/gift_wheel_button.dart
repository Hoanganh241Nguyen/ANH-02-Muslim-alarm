import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/services/gift_wheel_service.dart';
import '../../../../core/services/premium_service.dart';
import '../../../../language/generated/app_localizations.dart';
import '../pages/gift_wheel_page.dart';

/// The way to the gift wheel on Home: a small gold wheel beside the city.
/// With a spin waiting it glows, shows how many, and turns once when Home
/// opens or the app comes back (never in a loop: this sits above the prayer
/// times). Hidden while the wheel is off and for Premium, who own everything
/// points can buy.
class GiftWheelButton extends StatefulWidget {
  const GiftWheelButton({super.key, this.onTap});

  /// As large as the bar's buttons, so it lines up under the last one.
  static const double size = 42;

  /// Opens the wheel; replaced in tests.
  final VoidCallback? onTap;

  @override
  State<GiftWheelButton> createState() => _GiftWheelButtonState();
}

class _GiftWheelButtonState extends State<GiftWheelButton>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late final AnimationController _turn = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _hint());
  }

  void _hint() {
    if (!mounted ||
        MediaQuery.disableAnimationsOf(context) ||
        GiftWheelService.instance.spins == 0) {
      return;
    }
    _turn.forward(from: 0);
  }

  /// Back in the app, maybe on a new day: the free spin may be due.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed || !mounted) return;
    setState(() {});
    _hint();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _turn.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final wheel = GiftWheelService.instance;
    return ListenableBuilder(
      listenable: Listenable.merge([wheel, PremiumService.instance.active]),
      builder: (context, _) {
        if (PremiumService.instance.isPremium) {
          return const SizedBox.shrink();
        }
        final spins = wheel.spins;
        return Padding(
          // Top and bottom: the scroll view above would cut the glow. The end
          // is the bar's own inset.
          padding: const EdgeInsetsDirectional.fromSTEB(0, 6, 9, 4),
          child: Tooltip(
            message: l10n.giftWheelTitle,
            excludeFromSemantics: true,
            child: Semantics(
              button: true,
              label: spins > 0
                  ? '${l10n.giftWheelTitle}, ${l10n.giftWheelSubtitleSpins(spins)}'
                  : l10n.giftWheelTitle,
              excludeSemantics: true,
              onTap: _open,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _open,
                child: SizedBox.square(
                  dimension: GiftWheelButton.size,
                  child: Stack(
                    clipBehavior: Clip.none,
                    fit: StackFit.expand,
                    children: [
                      if (spins > 0)
                        DecoratedBox(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: _gold.withValues(alpha: .45),
                                blurRadius: 10,
                              ),
                            ],
                          ),
                        ),
                      RotationTransition(
                        turns: CurvedAnimation(
                          parent: _turn,
                          curve: Curves.easeInOutCubic,
                        ),
                        child: const RepaintBoundary(
                          child: CustomPaint(painter: _MiniWheelPainter()),
                        ),
                      ),
                      const CustomPaint(painter: _MiniFrontPainter()),
                      if (spins > 0)
                        PositionedDirectional(
                          top: -3,
                          end: -5,
                          child: _Count(spins),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _open() =>
      (widget.onTap ??
      () => GiftWheelPage.open(context, source: 'home_button'))();
}

/// Spins waiting.
class _Count extends StatelessWidget {
  const _Count(this.spins);

  final int spins;

  @override
  Widget build(BuildContext context) => Container(
    constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
    padding: const EdgeInsets.symmetric(horizontal: 4),
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: const Color(0xFFE5484D),
      borderRadius: BorderRadius.circular(9),
      border: Border.all(color: _night, width: 1.4),
    ),
    child: Text(
      spins > 9 ? '9+' : '$spins',
      // Fixed: the badge is as small as the wheel lets it be.
      textScaler: TextScaler.noScaling,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 10.5,
        height: 1,
        fontWeight: FontWeight.w900,
      ),
    ),
  );
}

// The colours of the wheel itself (gift_wheel.dart), a little brighter to
// read at this size.
const _gold = Color(0xFFECC96B);
const _goldLight = Color(0xFFFFF0C4);
const _goldDark = Color(0xFF8A6224);
const _emerald = Color(0xFF12805F);
const _lapis = Color(0xFF2A5DB8);
const _ruby = Color(0xFFB9254A);
const _night = Color(0xFF04140F);

/// The turning part: eight jewel slices with gold lines.
class _MiniWheelPainter extends CustomPainter {
  const _MiniWheelPainter();

  static const _slices = 8;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2 * .84;
    final disc = Rect.fromCircle(center: c, radius: r);
    const step = 2 * math.pi / _slices;
    for (var i = 0; i < _slices; i++) {
      canvas.drawArc(
        disc,
        -math.pi / 2 - step / 2 + i * step,
        step,
        true,
        Paint()
          ..color = i == 0
              ? _ruby
              : i.isEven
              ? _emerald
              : _lapis,
      );
    }
    final line = Paint()
      ..color = _gold
      ..strokeWidth = size.width * .022;
    for (var i = 0; i < _slices; i++) {
      final a = -math.pi / 2 + step / 2 + i * step;
      canvas.drawLine(c, c + Offset.fromDirection(a, r), line);
      // A gold bead in each slice.
      canvas.drawCircle(
        c + Offset.fromDirection(a + step / 2, r * .68),
        size.width * .03,
        Paint()..color = _goldLight,
      );
    }
  }

  @override
  bool shouldRepaint(_MiniWheelPainter old) => false;
}

/// What stays still: the gold rim, the eight-pointed star in the middle and
/// the pointer.
class _MiniFrontPainter extends CustomPainter {
  const _MiniFrontPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final c = size.center(Offset.zero);
    final metal = const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [_goldLight, _gold, _goldDark, _gold],
      stops: [0, .35, .75, 1],
    ).createShader(Offset.zero & size);

    canvas.drawCircle(
      c,
      w * .445,
      Paint()
        ..shader = metal
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * .085,
    );

    final star = Path();
    for (var i = 0; i < 16; i++) {
      final p =
          c +
          Offset.fromDirection(
            -math.pi / 2 + i * math.pi / 8,
            w * (i.isEven ? .17 : .13),
          );
      i == 0 ? star.moveTo(p.dx, p.dy) : star.lineTo(p.dx, p.dy);
    }
    star.close();
    canvas
      ..drawPath(star, Paint()..shader = metal)
      ..drawCircle(c, w * .065, Paint()..color = _night);

    final pointer = Path()
      ..moveTo(c.dx - w * .1, -w * .015)
      ..lineTo(c.dx + w * .1, -w * .015)
      ..lineTo(c.dx, w * .2)
      ..close();
    canvas
      ..drawPath(pointer, Paint()..color = _goldLight)
      ..drawPath(
        pointer,
        Paint()
          ..color = _night
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * .025
          ..strokeJoin = StrokeJoin.round,
      );
  }

  @override
  bool shouldRepaint(_MiniFrontPainter old) => false;
}
