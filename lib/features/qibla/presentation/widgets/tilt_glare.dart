import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

/// Light reflected on the compass glass that slides as the phone tilts, as
/// if a lamp above caught the crystal and the metal rim.
///
/// Reads the accelerometer (gravity) while visible, smooths it, and paints
/// a soft hotspot, a diagonal glint across the glass and a spark on the
/// bezel. Holds still at its resting spot when the system asks for less
/// motion or the phone has no accelerometer.
class TiltGlare extends StatefulWidget {
  const TiltGlare({
    super.key,
    required this.size,
    required this.glassScale,
    this.fixedTilt,
  });

  /// Diameter of the whole compass (bezel included).
  final double size;

  /// Glass (dial) diameter as a share of [size].
  final double glassScale;

  /// Paints the light at this tilt (-1..1 per axis) without reading the
  /// sensor: previews and tests.
  final Offset? fixedTilt;

  @override
  State<TiltGlare> createState() => _TiltGlareState();
}

class _TiltGlareState extends State<TiltGlare> {
  /// Tilt in -1..1 on each axis: x right side up, y top edge up.
  late final ValueNotifier<Offset> _tilt = ValueNotifier(
    widget.fixedTilt ?? _rest,
  );

  /// Where the light sits on a phone held still at a usual reading angle.
  static const Offset _rest = Offset(-.2, -.5);

  StreamSubscription<AccelerometerEvent>? _sub;
  bool _wanted = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Listen only while on screen and while motion is allowed.
    final wanted =
        widget.fixedTilt == null &&
        TickerMode.valuesOf(context).enabled &&
        !MediaQuery.disableAnimationsOf(context);
    if (wanted == _wanted) return;
    _wanted = wanted;
    if (wanted) {
      _listen();
    } else {
      _sub?.cancel();
      _sub = null;
      _tilt.value = _rest;
    }
  }

  void _listen() {
    _sub = accelerometerEventStream(samplingPeriod: SensorInterval.uiInterval)
        .listen(
          (e) {
            const g = 9.81;
            // Gravity points down: with the left edge low x is positive,
            // so the raised right side catches the light.
            final target = Offset(
              (e.x / g).clamp(-1.0, 1.0),
              (-e.y / g).clamp(-1.0, 1.0),
            );
            final v = _tilt.value;
            // Low-pass: steady light that still follows the hand.
            _tilt.value = Offset(
              v.dx + (target.dx - v.dx) * .18,
              v.dy + (target.dy - v.dy) * .18,
            );
          },
          onError: (_) {
            _sub?.cancel();
            _sub = null;
          },
          cancelOnError: true,
        );
  }

  @override
  void dispose() {
    _sub?.cancel();
    _tilt.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: RepaintBoundary(
      child: CustomPaint(
        size: Size.square(widget.size),
        painter: _GlarePainter(tilt: _tilt, glassScale: widget.glassScale),
      ),
    ),
  );
}

/// Watch-crystal look: the bezel's shadow on the dial edge, a crisp
/// window-like reflection across the upper glass with a fainter one
/// opposite, and a thin lit edge where the crystal bends the light. Tilting
/// only nudges them (parallax), as on a real watch.
class _GlarePainter extends CustomPainter {
  _GlarePainter({required this.tilt, required this.glassScale})
    : super(repaint: tilt);

  final ValueNotifier<Offset> tilt;
  final double glassScale;

  @override
  void paint(Canvas canvas, Size size) {
    final t = tilt.value;
    final r = size.width / 2;
    final c = Offset(r, r);
    final g = r * glassScale;
    final glass = Rect.fromCircle(center: c, radius: g);
    final glassPath = Path()..addOval(glass);

    // Light comes from the raised side; the reflections slide a little
    // that way and turn with it.
    final shift = Offset(t.dx, t.dy) * g * .22;
    final tiltAngle = t.dx * .35;

    canvas.save();
    canvas.clipPath(glassPath);

    // 1. Bezel shadow falling on the dial rim, deeper away from the light.
    final shadowCentre = c - Offset(t.dx, t.dy) * g * .06;
    canvas.drawCircle(
      shadowCentre,
      g * 1.02,
      Paint()
        ..shader = RadialGradient(
          colors: const [
            Color(0x00000000),
            Color(0x00000000),
            Color(0x2B000000),
            Color(0x66000000),
          ],
          stops: const [0, .8, .93, 1],
        ).createShader(Rect.fromCircle(center: shadowCentre, radius: g * 1.02)),
    );

    // 2. Main reflection: the cap of the domed crystal, its lower edge a
    // crisp curve, bright at the top and fading down.
    canvas.save();
    canvas.translate(c.dx, c.dy);
    canvas.rotate(-.3 + tiltAngle);
    canvas.translate(-c.dx, -c.dy);
    final cap = Path.combine(
      PathOperation.intersect,
      Path()..addOval(glass.deflate(g * .035)),
      Path()..addOval(
        Rect.fromCircle(
          center: c + shift - Offset(0, g * 1.02),
          radius: g * 1.38,
        ),
      ),
    );
    final capTop = c.dy - g;
    final capBottom = c.dy + shift.dy + g * .36;
    canvas.drawPath(
      cap,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: const [
            Color(0x70F4FAFF),
            Color(0x29F4FAFF),
            Color(0x0FF4FAFF),
          ],
          stops: const [0, .55, 1],
        ).createShader(Rect.fromLTRB(c.dx - g, capTop, c.dx + g, capBottom)),
    );
    // Thin bright line right under the cap edge sells the glass.
    canvas.save();
    canvas.clipPath(Path()..addOval(glass.deflate(g * .035)));
    canvas.drawCircle(
      c + shift - Offset(0, g * 1.02),
      g * 1.38,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = const Color(0x40FFFFFF),
    );
    canvas.restore();

    // 3. Faint reflection hugging the bottom edge.
    final low = Path.combine(
      PathOperation.intersect,
      Path()..addOval(glass.deflate(g * .05)),
      Path()..addOval(
        Rect.fromCircle(
          center: c - shift * .6 + Offset(0, g * 1.25),
          radius: g * 1.02,
        ),
      ),
    );
    canvas.drawPath(
      low,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: const [Color(0x2EFFFFFF), Color(0x00FFFFFF)],
        ).createShader(Rect.fromLTWH(c.dx - g, c.dy + g * .6, g * 2, g * .4)),
    );
    canvas.restore();
    canvas.restore();

    // 4. Lit crystal edge: a hairline, bright toward the light, dark on the
    // far side.
    final lightAngle = math.atan2(t.dy, t.dx);
    canvas.drawCircle(
      c,
      g - .75,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..shader = SweepGradient(
          transform: GradientRotation(lightAngle - math.pi),
          colors: const [
            Color(0x26000000),
            Color(0x00FFFFFF),
            Color(0xB3FFFFFF),
            Color(0x00FFFFFF),
            Color(0x26000000),
          ],
          stops: const [0, .3, .5, .7, 1],
        ).createShader(glass),
    );
  }

  @override
  bool shouldRepaint(_GlarePainter old) => old.glassScale != glassScale;
}
