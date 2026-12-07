import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Ornamental frame drawn around the surah title in the Quran reader.
/// All styles are free; they follow the skin's accent color.
class TitleFrame extends StatelessWidget {
  const TitleFrame({
    super.key,
    required this.style,
    required this.color,
    required this.child,
    this.fill,
  });

  /// Number of styles, including 0 = no frame.
  static const int count = 9;

  final int style;
  final Color color;
  final Color? fill;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (style <= 0 || style >= count) return child;
    return CustomPaint(
      painter: TitleFramePainter(style: style, color: color, fill: fill),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          _horizontalPadding(style),
          style == 3 ? 22 : (style == 8 ? 11 : 9),
          _horizontalPadding(style),
          style == 8 ? 11 : 9,
        ),
        // Shrink the text to fit rather than cut it off.
        child: FittedBox(fit: BoxFit.scaleDown, child: child),
      ),
    );
  }

  static double _horizontalPadding(int style) => switch (style) {
    5 || 6 => 36,
    7 => 22,
    8 => 32,
    1 || 4 => 30,
    _ => 20,
  };
}

class TitleFramePainter extends CustomPainter {
  TitleFramePainter({required this.style, required this.color, this.fill});

  final int style;
  final Color color;
  final Color? fill;

  Paint get _line => Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.3
    ..color = color
    ..strokeJoin = StrokeJoin.round;

  Paint get _thin => Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = .8
    ..color = color.withValues(alpha: .6);

  Paint get _dot => Paint()..color = color;

  Paint get _fill => Paint()..color = fill ?? color.withValues(alpha: .08);

  @override
  void paint(Canvas canvas, Size size) {
    final r = Offset.zero & size;
    switch (style) {
      case 1:
        _cartouche(canvas, r);
      case 2:
        _classic(canvas, r);
      case 3:
        _mihrab(canvas, r);
      case 4:
        _lobed(canvas, r);
      case 5:
        _starEnds(canvas, r);
      case 6:
        _scrolls(canvas, r);
      case 7:
        _beads(canvas, r);
      case 8:
        _royal(canvas, r);
    }
  }

  /// Elongated hexagon with pointed ends, doubled.
  Path _cartouchePath(Rect r, double inset) {
    final tip = r.height / 2;
    final rr = r.deflate(inset);
    return Path()
      ..moveTo(rr.left, rr.center.dy)
      ..lineTo(rr.left + tip, rr.top)
      ..lineTo(rr.right - tip, rr.top)
      ..lineTo(rr.right, rr.center.dy)
      ..lineTo(rr.right - tip, rr.bottom)
      ..lineTo(rr.left + tip, rr.bottom)
      ..close();
  }

  void _cartouche(Canvas canvas, Rect r) {
    canvas.drawPath(_cartouchePath(r, 1), _fill);
    canvas.drawPath(_cartouchePath(r, 1), _line);
    canvas.drawPath(_cartouchePath(r, 5), _thin);
    _diamond(canvas, Offset(r.left + 8, r.center.dy), 3);
    _diamond(canvas, Offset(r.right - 8, r.center.dy), 3);
  }

  void _classic(Canvas canvas, Rect r) {
    final outer = RRect.fromRectAndRadius(
      r.deflate(1),
      const Radius.circular(6),
    );
    canvas.drawRRect(outer, _fill);
    canvas.drawRRect(outer, _line);
    canvas.drawRRect(
      RRect.fromRectAndRadius(r.deflate(5), const Radius.circular(3)),
      _thin,
    );
    for (final c in [r.topLeft, r.topRight, r.bottomLeft, r.bottomRight]) {
      final p = Offset(
        c.dx == r.left ? r.left + 5 : r.right - 5,
        c.dy == r.top ? r.top + 5 : r.bottom - 5,
      );
      canvas.drawCircle(p, 2.2, _dot);
    }
    _diamond(canvas, Offset(r.left + 1, r.center.dy), 4.5);
    _diamond(canvas, Offset(r.right - 1, r.center.dy), 4.5);
    _diamond(canvas, Offset(r.center.dx, r.top + 1), 3.5);
    _diamond(canvas, Offset(r.center.dx, r.bottom - 1), 3.5);
  }

  /// Rectangle whose top rises into a pointed arch, like a mihrab.
  void _mihrab(Canvas canvas, Rect r) {
    Path arch(double inset) {
      final rr = r.deflate(inset);
      final peak = rr.top;
      // The arch lives in a fixed band above the text (see the top padding
      // in TitleFrame), so its lines never cross the title.
      final shoulder = rr.top + 13;
      final cx = rr.center.dx;
      return Path()
        ..moveTo(rr.left, rr.bottom)
        ..lineTo(rr.left, shoulder)
        ..lineTo(cx - 26, shoulder)
        ..quadraticBezierTo(cx - 10, shoulder, cx, peak)
        ..quadraticBezierTo(cx + 10, shoulder, cx + 26, shoulder)
        ..lineTo(rr.right, shoulder)
        ..lineTo(rr.right, rr.bottom)
        ..close();
    }

    canvas.drawPath(arch(1), _fill);
    canvas.drawPath(arch(1), _line);
    canvas.drawPath(arch(5), _thin);
    canvas.drawCircle(Offset(r.center.dx, r.top + 1), 2.4, _dot);
  }

  /// Rounded body with scalloped (three-lobed) ends, Ottoman style.
  void _lobed(Canvas canvas, Rect r) {
    Path lobes(double inset) {
      final rr = r.deflate(inset);
      final h = rr.height;
      final lobe = h / 3;
      final body = Rect.fromLTRB(
        rr.left + lobe,
        rr.top,
        rr.right - lobe,
        rr.bottom,
      );
      final p = Path()..moveTo(body.left, body.top);
      p.lineTo(body.right, body.top);
      for (var i = 0; i < 3; i++) {
        p.arcToPoint(
          Offset(body.right, body.top + lobe * (i + 1)),
          radius: Radius.circular(lobe / 2),
        );
      }
      p.lineTo(body.left, body.bottom);
      for (var i = 0; i < 3; i++) {
        p.arcToPoint(
          Offset(body.left, body.bottom - lobe * (i + 1)),
          radius: Radius.circular(lobe / 2),
        );
      }
      return p..close();
    }

    canvas.drawPath(lobes(1), _fill);
    canvas.drawPath(lobes(1), _line);
    canvas.drawPath(lobes(5), _thin);
  }

  /// Plain double band with an eight-pointed star at each end.
  void _starEnds(Canvas canvas, Rect r) {
    // Fixed star size so the stars sit beside the text, never on it.
    const outer = 13.0;
    const inset = outer + 1;
    final band = Rect.fromLTRB(
      r.left + inset,
      r.top + 4,
      r.right - inset,
      r.bottom - 4,
    );
    canvas.drawRect(band, _fill);
    canvas.drawLine(band.topLeft, band.topRight, _line);
    canvas.drawLine(band.bottomLeft, band.bottomRight, _line);
    canvas.drawLine(
      band.topLeft + const Offset(0, 3),
      band.topRight + const Offset(0, 3),
      _thin,
    );
    canvas.drawLine(
      band.bottomLeft - const Offset(0, 3),
      band.bottomRight - const Offset(0, 3),
      _thin,
    );
    for (final c in [
      Offset(r.left + inset, r.center.dy),
      Offset(r.right - inset, r.center.dy),
    ]) {
      final star = _star(c, outer, outer * .68);
      canvas.drawPath(
        star,
        Paint()..color = (fill ?? color.withValues(alpha: .14)),
      );
      canvas.drawPath(star, _line);
      canvas.drawCircle(c, 2.4, _dot);
    }
  }

  /// Thin frame with curling vine scrolls on each side.
  void _scrolls(Canvas canvas, Rect r) {
    final h = r.height;
    final body = Rect.fromLTRB(
      r.left + 24,
      r.top + 3,
      r.right - 24,
      r.bottom - 3,
    );
    // Small corner radius: the curve must stay clear of the text, which
    // starts 12 px inside the body.
    final rrect = RRect.fromRectAndRadius(body, const Radius.circular(8));
    canvas.drawRRect(rrect, _fill);
    canvas.drawRRect(rrect, _line);
    for (final dir in [-1.0, 1.0]) {
      final x0 = dir < 0 ? body.left : body.right;
      final cy = r.center.dy;
      final p = Path()
        ..moveTo(x0, cy)
        ..cubicTo(
          x0 + dir * 10,
          cy - h * .45,
          x0 + dir * 22,
          cy - h * .2,
          x0 + dir * 14,
          cy,
        )
        ..cubicTo(
          x0 + dir * 8,
          cy + h * .14,
          x0 + dir * 4,
          cy + h * .02,
          x0 + dir * 9,
          cy - h * .06,
        );
      canvas.drawPath(p, _line);
      final q = Path()
        ..moveTo(x0, cy)
        ..cubicTo(
          x0 + dir * 10,
          cy + h * .45,
          x0 + dir * 22,
          cy + h * .2,
          x0 + dir * 14,
          cy,
        );
      canvas.drawPath(q, _thin);
      // Small leaves.
      _leaf(canvas, Offset(x0 + dir * 18, cy - h * .32), dir * .6);
      _leaf(canvas, Offset(x0 + dir * 18, cy + h * .32), -dir * .6);
    }
  }

  /// A border of small beads, like a rosary.
  void _beads(Canvas canvas, Rect r) {
    // Radius 12 + 3 inset < 22 px side padding, so the beads never reach the text.
    final body = RRect.fromRectAndRadius(
      r.deflate(3),
      const Radius.circular(12),
    );
    canvas.drawRRect(body, _fill);
    final path = Path()..addRRect(body);
    for (final metric in path.computeMetrics()) {
      const step = 7.0;
      var i = 0;
      for (double d = 0; d < metric.length; d += step, i++) {
        final pos = metric.getTangentForOffset(d)!.position;
        canvas.drawCircle(pos, i % 5 == 0 ? 2.3 : 1.4, _dot);
      }
    }
  }

  /// Double frame with a crown peak, a bottom drop and star ends.
  void _royal(Canvas canvas, Rect r) {
    const starR = 11.0;
    const inset = starR + 1;
    final body = Rect.fromLTRB(
      r.left + inset,
      r.top + 7,
      r.right - inset,
      r.bottom - 7,
    );
    final outer = RRect.fromRectAndRadius(body, const Radius.circular(4));
    canvas.drawRRect(
      outer,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [color.withValues(alpha: .16), color.withValues(alpha: .04)],
        ).createShader(body),
    );
    canvas.drawRRect(outer, _line);
    canvas.drawRRect(outer.deflate(3.5), _thin);
    // Crown on top and drop below.
    final crown = Path()
      ..moveTo(r.center.dx - 16, body.top)
      ..quadraticBezierTo(r.center.dx - 6, body.top, r.center.dx, r.top + 1)
      ..quadraticBezierTo(
        r.center.dx + 6,
        body.top,
        r.center.dx + 16,
        body.top,
      );
    canvas.drawPath(
      crown,
      Paint()..color = (fill ?? Colors.black.withValues(alpha: .25)),
    );
    canvas.drawPath(crown, _line);
    final drop = Path()
      ..moveTo(r.center.dx - 16, body.bottom)
      ..quadraticBezierTo(
        r.center.dx - 6,
        body.bottom,
        r.center.dx,
        r.bottom - 1,
      )
      ..quadraticBezierTo(
        r.center.dx + 6,
        body.bottom,
        r.center.dx + 16,
        body.bottom,
      );
    canvas.drawPath(
      drop,
      Paint()..color = (fill ?? Colors.black.withValues(alpha: .25)),
    );
    canvas.drawPath(drop, _line);
    canvas.drawCircle(Offset(r.center.dx, r.top + 5), 1.8, _dot);
    for (final c in [
      Offset(r.left + inset, r.center.dy),
      Offset(r.right - inset, r.center.dy),
    ]) {
      final star = _star(c, starR, starR * .64);
      canvas.drawPath(star, Paint()..color = color.withValues(alpha: .9));
      canvas.drawCircle(
        c,
        3,
        Paint()..color = fill ?? Colors.black.withValues(alpha: .4),
      );
    }
  }

  Path _star(Offset c, double outer, double inner) {
    final p = Path();
    for (var i = 0; i < 16; i++) {
      final a = i * math.pi / 8 - math.pi / 2;
      final rad = i.isEven ? outer : inner;
      final pt = c + Offset(math.cos(a), math.sin(a)) * rad;
      i == 0 ? p.moveTo(pt.dx, pt.dy) : p.lineTo(pt.dx, pt.dy);
    }
    return p..close();
  }

  void _diamond(Canvas canvas, Offset c, double s) {
    canvas.drawPath(
      Path()
        ..moveTo(c.dx, c.dy - s)
        ..lineTo(c.dx + s, c.dy)
        ..lineTo(c.dx, c.dy + s)
        ..lineTo(c.dx - s, c.dy)
        ..close(),
      _dot,
    );
  }

  void _leaf(Canvas canvas, Offset c, double angle) {
    canvas.save();
    canvas.translate(c.dx, c.dy);
    canvas.rotate(angle);
    canvas.drawPath(
      Path()
        ..moveTo(-4, 0)
        ..quadraticBezierTo(0, -3, 4, 0)
        ..quadraticBezierTo(0, 3, -4, 0),
      _dot,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(TitleFramePainter old) =>
      old.style != style || old.color != color || old.fill != fill;
}
