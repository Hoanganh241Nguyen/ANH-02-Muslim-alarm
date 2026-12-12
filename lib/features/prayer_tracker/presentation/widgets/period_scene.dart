import 'dart:math' as math;

import 'package:flutter/material.dart';

/// The background of the period mode card: a rose crescent behind a
/// blossoming branch, at the end of the card and fading out under the text.
/// Mirrored for right-to-left languages.
class PeriodScene extends StatelessWidget {
  const PeriodScene({super.key, required this.base});

  /// The card's color, left clear under the text.
  final Color base;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: RepaintBoundary(
      child: CustomPaint(
        size: Size.infinite,
        painter: _PeriodPainter(
          base,
          Directionality.of(context) == TextDirection.rtl,
        ),
      ),
    ),
  );
}

class _PeriodPainter extends CustomPainter {
  const _PeriodPainter(this.base, this.rtl);

  final Color base;
  final bool rtl;

  static const _rose = Color(0xFFF2A3BD);

  @override
  void paint(Canvas canvas, Size size) {
    final area = Offset.zero & size;
    canvas
      ..save()
      ..clipRect(area);
    if (rtl) {
      canvas
        ..translate(size.width, 0)
        ..scale(-1, 1);
    }
    canvas.drawRect(
      area,
      Paint()
        ..shader = LinearGradient(
          colors: [
            base,
            Color.lerp(base, const Color(0xFF5A2A4C), .55)!,
            const Color(0xFF7C3A5C),
          ],
          stops: const [.45, .78, 1],
        ).createShader(area),
    );

    // Always the same size, from the top end corner: a taller card (long or
    // enlarged text) must not push the moon into the words.
    canvas.translate(size.width, 0);
    _moon(canvas, const Offset(-73, 44), 20);
    _branch(canvas);
    _petals(canvas);
    canvas.restore();
  }

  void _moon(Canvas canvas, Offset at, double r) {
    final glow = Rect.fromCircle(center: at, radius: r * 2.3);
    canvas
      ..drawCircle(
        at,
        r * 2.3,
        Paint()
          ..shader = RadialGradient(
            colors: [_rose.withValues(alpha: .38), _rose.withValues(alpha: 0)],
          ).createShader(glow),
      )
      ..drawPath(
        Path.combine(
          PathOperation.difference,
          Path()..addOval(Rect.fromCircle(center: at, radius: r)),
          Path()..addOval(
            Rect.fromCircle(
              center: at + Offset(r * .42, -r * .16),
              radius: r * .82,
            ),
          ),
        ),
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFFE9DC), Color(0xFFF3B0BF)],
          ).createShader(Rect.fromCircle(center: at, radius: r)),
      );
  }

  void _branch(Canvas canvas) {
    final wood = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..color = const Color(0xFF3A1C33);
    canvas
      ..drawPath(
        Path()
          ..moveTo(6, 4)
          ..cubicTo(-24, 8, -44, 22, -84, 15),
        wood..strokeWidth = 2.4,
      )
      ..drawPath(
        Path()
          ..moveTo(-34, 14)
          ..cubicTo(-46, 22, -56, 32, -74, 34)
          ..moveTo(-14, 8)
          ..cubicTo(-22, 2, -32, 0, -42, 3),
        wood..strokeWidth = 1.4,
      );
    for (final (x, y, r, turn) in const [
      (-84.0, 15.0, 6.0, .2),
      (-62.0, 18.0, 8.0, .9),
      (-75.0, 35.0, 6.5, .5),
      (-40.0, 17.0, 9.0, .1),
      (-18.0, 8.0, 8.0, .7),
      (-44.0, 2.0, 5.5, .4),
    ]) {
      _flower(canvas, Offset(x, y), r, turn);
    }
    final bud = Paint()..color = const Color(0xFFE8829F);
    for (final at in const [Offset(-53, 29), Offset(-30, 1), Offset(-91, 12)]) {
      canvas.drawCircle(at, 2, bud);
    }
  }

  static void _flower(Canvas canvas, Offset at, double r, double turn) {
    final petal = Path()
      ..moveTo(0, 0)
      ..cubicTo(-r * .75, -r * .35, -r * .5, -r * 1.05, 0, -r * .88)
      ..cubicTo(r * .5, -r * 1.05, r * .75, -r * .35, 0, 0)
      ..close();
    final fill = Paint()
      ..shader = const RadialGradient(
        colors: [Color(0xFFF08FAE), Color(0xFFFFD9E2)],
        stops: [.1, .8],
      ).createShader(Rect.fromCircle(center: Offset.zero, radius: r));
    canvas
      ..save()
      ..translate(at.dx, at.dy)
      ..rotate(turn);
    for (var i = 0; i < 5; i++) {
      canvas
        ..drawPath(petal, fill)
        ..rotate(math.pi * 2 / 5);
    }
    canvas
      ..drawCircle(
        Offset.zero,
        r * .17,
        Paint()..color = const Color(0xFFF6CF7C),
      )
      ..restore();
  }

  void _petals(Canvas canvas) {
    for (final (x, y, turn) in const [
      (-126.0, 64.0, 1.9),
      (-88.0, 66.0, .3),
      (-70.0, 57.0, 2.5),
      (-24.0, 69.0, 1.2),
      (-12.0, 34.0, .8),
    ]) {
      canvas
        ..save()
        ..translate(x, y)
        ..rotate(turn)
        ..drawPath(
          Path()
            ..moveTo(0, -3.6)
            ..quadraticBezierTo(3.4, 0, 0, 3.6)
            ..quadraticBezierTo(-2.2, 0, 0, -3.6),
          Paint()..color = const Color(0xFFFFC7D5).withValues(alpha: .7),
        )
        ..restore();
    }
  }

  @override
  bool shouldRepaint(_PeriodPainter old) => old.base != base || old.rtl != rtl;
}
