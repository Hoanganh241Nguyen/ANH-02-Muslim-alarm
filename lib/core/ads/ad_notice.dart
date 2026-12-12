import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../language/generated/app_localizations.dart';
import '../theme/skin_controller.dart';

/// The full screen shown for a moment before an interstitial, so the ad never
/// appears by surprise: a khatam rosette turning under a mihrab arch, in the
/// colours of the skin. Just a notice: nothing to tap.
class AdNotice extends StatefulWidget {
  const AdNotice({super.key});

  @override
  State<AdNotice> createState() => _AdNoticeState();
}

class _AdNoticeState extends State<AdNotice> with TickerProviderStateMixin {
  late final AnimationController _enter = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 260),
  )..forward();
  late final AnimationController _turn = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _enter.value = 1;
      _turn.stop();
    } else if (!_turn.isAnimating) {
      _turn.repeat();
    }
  }

  @override
  void dispose() {
    _enter.dispose();
    _turn.dispose();
    super.dispose();
  }

  static const _gold = Color(0xFFECC96B);

  @override
  Widget build(BuildContext context) {
    final skin = SkinController.current;
    final glow = Color.lerp(skin.primaryDeep, Colors.black, .12)!;
    final night = Color.lerp(skin.primaryDeep, Colors.black, .8)!;
    return AbsorbPointer(
      child: FadeTransition(
        opacity: CurvedAnimation(parent: _enter, curve: Curves.easeOut),
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(0, -.12),
              radius: .95,
              colors: [glow, night],
            ),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              const RepaintBoundary(child: CustomPaint(painter: _Lattice())),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 210,
                      height: 270,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          const Positioned.fill(
                            child: CustomPaint(painter: _Mihrab()),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 34),
                            child: RepaintBoundary(
                              child: SizedBox.square(
                                dimension: 138,
                                child: CustomPaint(painter: _Rosette(_turn)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 26),
                    Text(
                      AppLocalizations.of(context).adOpening,
                      textAlign: TextAlign.center,
                      style:
                          (Theme.of(context).textTheme.titleMedium ??
                                  const TextStyle())
                              .copyWith(
                                color: const Color(0xFFF8E9C2),
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                decoration: TextDecoration.none,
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

Path _khatam(Offset c, double r, double turn, {double inner = .7654}) {
  final path = Path();
  for (var i = 0; i < 16; i++) {
    final p =
        c +
        Offset.fromDirection(turn + i * math.pi / 8, i.isEven ? r : r * inner);
    i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
  }
  return path..close();
}

/// Stars joined by crosses, barely there, fading towards the middle.
class _Lattice extends CustomPainter {
  const _Lattice();

  @override
  void paint(Canvas canvas, Size size) {
    const cell = 64.0;
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final middle = size.center(Offset.zero);
    for (var y = 0.0; y <= size.height + cell; y += cell) {
      for (
        var x = size.width / 2 % cell - cell;
        x <= size.width + cell;
        x += cell
      ) {
        final c = Offset(x, y);
        final away = ((c - middle).distance / (size.height * .5)).clamp(
          0.0,
          1.0,
        );
        line.color = _AdNoticeState._gold.withValues(alpha: .02 + .13 * away);
        canvas.drawPath(_khatam(c, cell / 2, 0), line);
      }
    }
  }

  @override
  bool shouldRepaint(_Lattice oldDelegate) => false;
}

/// A double-lined niche with a crescent on its tip.
class _Mihrab extends CustomPainter {
  const _Mihrab();

  Path _arch(Rect r) {
    final spring = r.top + r.width * .62;
    final rise = spring - r.top;
    return Path()
      ..moveTo(r.left, r.bottom)
      ..lineTo(r.left, spring)
      ..cubicTo(
        r.left,
        spring - rise * .6,
        r.center.dx - r.width * .16,
        r.top + rise * .32,
        r.center.dx,
        r.top,
      )
      ..cubicTo(
        r.center.dx + r.width * .16,
        r.top + rise * .32,
        r.right,
        spring - rise * .6,
        r.right,
        spring,
      )
      ..lineTo(r.right, r.bottom)
      ..close();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final outer = Rect.fromLTRB(2, 30, size.width - 2, size.height - 2);
    final shape = _arch(outer);
    canvas.drawPath(
      shape,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFFECC96B).withValues(alpha: .2),
            const Color(0xFFECC96B).withValues(alpha: .02),
          ],
        ).createShader(outer),
    );
    final gold = Paint()
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = 2.4
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFFFF0C4), Color(0xFFD9A441), Color(0xFF8A6224)],
      ).createShader(outer);
    canvas.drawPath(shape, gold);
    canvas.drawPath(
      _arch(outer.deflate(9).translate(0, 2)),
      gold..strokeWidth = 1,
    );
    // The crescent.
    final c = Offset(size.width / 2, 14);
    canvas.drawPath(
      Path.combine(
        PathOperation.difference,
        Path()..addOval(Rect.fromCircle(center: c, radius: 10)),
        Path()..addOval(
          Rect.fromCircle(center: c + const Offset(3.6, -3.6), radius: 8.2),
        ),
      ),
      Paint()..color = const Color(0xFFFBDD93),
    );
  }

  @override
  bool shouldRepaint(_Mihrab oldDelegate) => false;
}

/// Two stars turning against each other around a still jewel, with eight
/// lights running round the rim.
class _Rosette extends CustomPainter {
  _Rosette(this.turn) : super(repaint: turn);

  final Animation<double> turn;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2;
    final t = turn.value * 2 * math.pi;
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = RadialGradient(
          colors: [
            const Color(0xFFECC96B).withValues(alpha: .34),
            const Color(0xFFECC96B).withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(
      _khatam(c, r * .8, t / 4),
      line
        ..strokeWidth = 2.2
        ..color = const Color(0xFFECC96B),
    );
    canvas.drawPath(
      _khatam(c, r * .56, -t / 4 + math.pi / 8),
      line
        ..strokeWidth = 1.5
        ..color = const Color(0xFFF8DF9B),
    );
    canvas.drawPath(
      _khatam(c, r * .27, math.pi / 8, inner: .64),
      Paint()..color = const Color(0xFFFFF0C4),
    );
    for (var i = 0; i < 8; i++) {
      // Lit one after the other, going round.
      final phase = (turn.value * 5 - i / 8) % 1;
      canvas.drawCircle(
        c + Offset.fromDirection(-math.pi / 2 + i * math.pi / 4, r * .95),
        3.2,
        Paint()
          ..color = const Color(
            0xFFFFF0C4,
          ).withValues(alpha: .2 + .8 * (1 - phase) * (1 - phase)),
      );
    }
  }

  @override
  bool shouldRepaint(_Rosette oldDelegate) => oldDelegate.turn != turn;
}
