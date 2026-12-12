import 'dart:math' as math;

import 'package:flutter/material.dart';

/// The light of the scene, from the hour the dialog opens.
enum SceneSky {
  dawn([Color(0xFF1C3F63), Color(0xFF8A6A93), Color(0xFFF2B384)]),
  day([Color(0xFF0F6E73), Color(0xFF3FA08E), Color(0xFFD8E2B0)]),
  dusk([Color(0xFF2B2459), Color(0xFFA34F6E), Color(0xFFF6A95F)]),
  night([Color(0xFF061126), Color(0xFF0E2B4A), Color(0xFF1E5561)]);

  const SceneSky(this.colors);

  /// From the top of the sky down to the horizon.
  final List<Color> colors;

  static SceneSky at(DateTime now) => switch (now.hour) {
    >= 4 && < 7 => dawn,
    >= 7 && < 16 => day,
    >= 16 && < 19 => dusk,
    _ => night,
  };
}

/// A mosque on the horizon under the [sky] of the moment, melting into [base]
/// at the bottom. Drawn, so it is centred and sharp at any size.
class DiscoverScene extends StatelessWidget {
  const DiscoverScene({super.key, required this.sky, required this.base});

  final SceneSky sky;
  final Color base;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: RepaintBoundary(
      child: CustomPaint(
        size: Size.infinite,
        painter: _ScenePainter(sky, base),
      ),
    ),
  );
}

class _ScenePainter extends CustomPainter {
  const _ScenePainter(this.sky, this.base);

  final SceneSky sky;
  final Color base;

  bool get _night => sky == SceneSky.night;

  @override
  void paint(Canvas canvas, Size size) {
    final area = Offset.zero & size;
    canvas
      ..save()
      ..clipRect(area, doAntiAlias: false)
      ..drawRect(
        area,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: sky.colors,
            stops: const [0, .5, .88],
          ).createShader(area),
      )
      // The middle of the ground line; one unit is the scene's height.
      ..translate(size.width / 2, size.height)
      ..scale(size.height);
    final half = size.width / size.height / 2;

    _stars(canvas, half);
    _light(canvas);
    _skyline(canvas, half, Color.lerp(sky.colors[1], base, .45)!);
    _mosque(canvas, half);

    canvas
      ..drawRect(
        // Past the edge, so no thin line is left along the bottom.
        Rect.fromLTRB(-half, -.4, half, .05),
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [base.withValues(alpha: 0), base],
            stops: const [0, .85],
          ).createShader(Rect.fromLTRB(-half, -.4, half, 0)),
      )
      ..restore();
  }

  void _stars(Canvas canvas, double half) {
    if (sky == SceneSky.day) return;
    final random = math.Random(5);
    for (var i = 0; i < (_night ? 46 : 18); i++) {
      canvas.drawCircle(
        Offset(
          (random.nextDouble() * 2 - 1) * half,
          -1 + random.nextDouble() * (_night ? .55 : .35),
        ),
        .002 + random.nextDouble() * .004,
        Paint()
          ..color = Colors.white.withValues(
            alpha: .25 + random.nextDouble() * .6,
          ),
      );
    }
  }

  /// A crescent at night, else the sun low behind the dome.
  void _light(Canvas canvas) {
    final at = _night ? const Offset(.27, -.82) : const Offset(0, -.5);
    final r = _night ? .075 : .25;
    canvas.drawCircle(
      at,
      r * 2.2,
      Paint()
        ..shader = RadialGradient(
          colors: [
            const Color(0xFFFFE9B5).withValues(alpha: _night ? .35 : .6),
            const Color(0x00FFE9B5),
          ],
        ).createShader(Rect.fromCircle(center: at, radius: r * 2.2)),
    );
    if (!_night) {
      canvas.drawCircle(
        at,
        r,
        Paint()..color = const Color(0xFFFFF0C9).withValues(alpha: .75),
      );
      return;
    }
    canvas.drawPath(
      Path.combine(
        PathOperation.difference,
        Path()..addOval(Rect.fromCircle(center: at, radius: r)),
        Path()..addOval(
          Rect.fromCircle(
            center: at + Offset(r * .42, -r * .2),
            radius: r * .84,
          ),
        ),
      ),
      Paint()..color = const Color(0xFFFFEFC2),
    );
  }

  /// A pointed dome on [x], [width] wide, standing on [y].
  static void _dome(Path path, double x, double y, double width) {
    final w = width / 2;
    final h = width * .62;
    path
      ..moveTo(x - w, y)
      ..cubicTo(x - w * 1.2, y - h * .62, x - w * .4, y - h * .8, x, y - h)
      ..cubicTo(x + w * .4, y - h * .8, x + w * 1.2, y - h * .62, x + w, y)
      ..close()
      // The finial.
      ..addRect(Rect.fromLTRB(x - .003, y - h - .05, x + .003, y - h + .01))
      ..addOval(Rect.fromCircle(center: Offset(x, y - h - .02), radius: .009));
  }

  static void _minaret(Path path, double x, double top, double w) {
    path
      ..addRect(Rect.fromLTRB(x - w, top, x + w, 0))
      ..addRect(Rect.fromLTRB(x - w * 1.7, top + .1, x + w * 1.7, top + .118))
      ..addRect(Rect.fromLTRB(x - w * 1.5, top - .004, x + w * 1.5, top + .01))
      ..moveTo(x - w * 1.1, top)
      ..lineTo(x, top - .11)
      ..lineTo(x + w * 1.1, top)
      ..close();
  }

  /// Low roofs and domes far away.
  void _skyline(Canvas canvas, double half, Color color) {
    final path = Path();
    final random = math.Random(11);
    for (var x = -half - .1; x < half + .1;) {
      final w = .08 + random.nextDouble() * .1;
      final h = .24 + random.nextDouble() * .08;
      path.addRect(Rect.fromLTRB(x, -h, x + w + .002, 0));
      if (random.nextDouble() > .55) _dome(path, x + w / 2, -h, w * .7);
      x += w;
    }
    _minaret(path, -half * .78, -.5, .011);
    _minaret(path, half * .74, -.46, .011);
    canvas.drawPath(path, Paint()..color = color.withValues(alpha: .75));
  }

  void _mosque(Canvas canvas, double half) {
    final path = Path()..addRect(const Rect.fromLTRB(-.42, -.3, .42, 0));
    path.addRect(const Rect.fromLTRB(-.2, -.39, .2, -.2));
    _dome(path, 0, -.39, .36);
    _dome(path, -.31, -.3, .16);
    _dome(path, .31, -.3, .16);
    _minaret(path, -.48, -.7, .017);
    _minaret(path, .48, -.7, .017);
    const box = Rect.fromLTRB(-.5, -.8, .5, 0);
    canvas.drawPath(
      path,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.lerp(sky.colors[0], Colors.black, .45)!,
            Color.lerp(base, Colors.black, .25)!,
          ],
        ).createShader(box),
    );

    // Lit windows round the drum of the dome and in the side halls.
    final lamp = Paint()..color = const Color(0xFFFFD98A);
    void window(double x, double y, double w, double h) => canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(x - w / 2, y, w, h),
        topLeft: Radius.circular(w / 2),
        topRight: Radius.circular(w / 2),
      ),
      lamp,
    );
    for (var i = -2; i <= 2; i++) {
      window(i * .07, -.365, .02, .04);
    }
    for (final x in const [-.35, -.27, .27, .35]) {
      window(x, -.25, .024, .06);
    }
  }

  @override
  bool shouldRepaint(_ScenePainter old) => old.sky != sky || old.base != base;
}
