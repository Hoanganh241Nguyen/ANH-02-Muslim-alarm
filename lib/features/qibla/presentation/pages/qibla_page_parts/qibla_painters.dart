part of '../qibla_page.dart';

class MapLinePainter extends CustomPainter {
  final Position? userPosition;

  MapLinePainter({this.userPosition});

  static const double _kaabaLat = 21.422487;
  static const double _kaabaLng = 39.826206;
  static const double _mapAspectRatio = 2.0;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.successGreen
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;

    final startLat = userPosition?.latitude ?? 21.0285;
    final startLng = userPosition?.longitude ?? 105.8542;
    final userOffset = _projectLatLng(startLat, startLng, size);
    final kaabaOffset = _projectLatLng(_kaabaLat, _kaabaLng, size);
    final path = _buildGreatCirclePath(
      startLat: startLat,
      startLng: startLng,
      endLat: _kaabaLat,
      endLng: _kaabaLng,
      size: size,
    );

    // Dotted line effect
    const double dashWidth = 8;
    const double dashSpace = 6;
    canvas.save();
    canvas.clipRect(Offset.zero & size);
    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        canvas.drawPath(
          metric.extractPath(distance, distance + dashWidth),
          paint,
        );
        distance += dashWidth + dashSpace;
      }
    }
    canvas.restore();

    // Origin Point (User)
    canvas.drawCircle(userOffset, 6, Paint()..color = Colors.blueAccent);
    canvas.drawCircle(userOffset, 3, Paint()..color = Colors.white);

    // Target Point (Mecca)
    canvas.drawCircle(kaabaOffset, 8, Paint()..color = Colors.orangeAccent);
    canvas.drawCircle(kaabaOffset, 5, Paint()..color = Colors.white);

    // Pulse effect for Mecca
    final pulsePaint = Paint()
      ..color = Colors.orangeAccent.withValues(alpha: 0.3)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(kaabaOffset, 12, pulsePaint);
  }

  @override
  bool shouldRepaint(MapLinePainter oldDelegate) =>
      oldDelegate.userPosition != userPosition;

  Offset _projectLatLng(double lat, double lng, Size size) {
    final mapWidth = math.min(size.width, size.height * _mapAspectRatio);
    final mapHeight = mapWidth / _mapAspectRatio;
    final left = (size.width - mapWidth) / 2;
    final top = (size.height - mapHeight) / 2;

    final x = left + ((lng + 180) / 360) * mapWidth;
    final y = top + ((90 - lat) / 180) * mapHeight;
    return Offset(x, y);
  }

  Path _buildGreatCirclePath({
    required double startLat,
    required double startLng,
    required double endLat,
    required double endLng,
    required Size size,
  }) {
    final points = <Offset>[];
    const steps = 80;
    final lat1 = _toRadians(startLat);
    final lng1 = _toRadians(startLng);
    final lat2 = _toRadians(endLat);
    final lng2 = _toRadians(endLng);
    final delta =
        2 *
        math.asin(
          math.sqrt(
            math.pow(math.sin((lat2 - lat1) / 2), 2) +
                math.cos(lat1) *
                    math.cos(lat2) *
                    math.pow(math.sin((lng2 - lng1) / 2), 2),
          ),
        );
    final sinDelta = math.sin(delta);

    for (var i = 0; i <= steps; i++) {
      final fraction = i / steps;
      double lat;
      double lng;

      if (sinDelta.abs() < 0.000001) {
        lat = startLat + (endLat - startLat) * fraction;
        lng = startLng + (endLng - startLng) * fraction;
      } else {
        final a = math.sin((1 - fraction) * delta) / sinDelta;
        final b = math.sin(fraction * delta) / sinDelta;
        final x =
            a * math.cos(lat1) * math.cos(lng1) +
            b * math.cos(lat2) * math.cos(lng2);
        final y =
            a * math.cos(lat1) * math.sin(lng1) +
            b * math.cos(lat2) * math.sin(lng2);
        final z = a * math.sin(lat1) + b * math.sin(lat2);

        lat = _toDegrees(math.atan2(z, math.sqrt(x * x + y * y)));
        lng = _toDegrees(math.atan2(y, x));
      }

      points.add(_projectLatLng(lat, lng, size));
    }

    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (final point in points.skip(1)) {
      path.lineTo(point.dx, point.dy);
    }
    return path;
  }

  double _toRadians(double degrees) => degrees * math.pi / 180;

  double _toDegrees(double radians) => radians * 180 / math.pi;
}

// ─────────────────────────────────────────────────────────────────────────
// Qibla compass — painted layers over the bezel and dial artwork
// (see CompassTheme). Sizes are expressed against a 320×320 reference.
// ─────────────────────────────────────────────────────────────────────────

/// Cardinal letters on small metal badges, painted on the turning dial.
class CardinalBadgesPainter extends CustomPainter {
  const CardinalBadgesPainter({required this.theme});

  final CompassTheme theme;

  @override
  void paint(Canvas canvas, Size size) {
    final m = theme.metal;
    final w = size.width;
    final c = Offset(w / 2, w / 2);
    final u = w / 320;
    final dialR = w / 2 * theme.dialScale;
    final at = dialR * .8;
    final badge = 12.5 * u;

    const letters = ['N', 'E', 'S', 'W'];
    for (var i = 0; i < 4; i++) {
      final a = -math.pi / 2 + i * math.pi / 2;
      final p = Offset(c.dx + at * math.cos(a), c.dy + at * math.sin(a));
      final north = i == 0;
      canvas.drawCircle(
        p.translate(0, 1.5 * u),
        badge,
        Paint()
          ..color = const Color(0x66000000)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, 2 * u),
      );
      canvas.drawCircle(
        p,
        badge,
        Paint()
          ..shader = RadialGradient(
            center: const Alignment(-.3, -.35),
            colors: north
                ? [Color.lerp(theme.north, Colors.white, .25)!, theme.north]
                : [m.light, m.mid],
          ).createShader(Rect.fromCircle(center: p, radius: badge)),
      );
      canvas.drawCircle(
        p,
        badge,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = (north ? 1.8 : 1.2) * u
          ..color = north ? m.mid : m.dark.withValues(alpha: .7),
      );
      // Keep the letter upright relative to the dial's north.
      canvas.save();
      canvas.translate(p.dx, p.dy);
      canvas.rotate(a + math.pi / 2);
      final tp = TextPainter(
        text: TextSpan(
          text: letters[i],
          style: TextStyle(
            color: north ? Colors.white : m.dark,
            fontSize: (north ? 14.5 : 13) * u,
            fontWeight: FontWeight.w900,
            fontFamily: 'serif',
            height: 1,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(-tp.width / 2, -tp.height / 2));
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(CardinalBadgesPainter oldDelegate) =>
      oldDelegate.theme != theme;
}

/// Rotating metal needle pointing toward the Qibla (green when aligned).
class QiblaNeedlePainter extends CustomPainter {
  const QiblaNeedlePainter({
    required this.isAligned,
    this.theme = CompassTheme.emerald,
  });

  final bool isAligned;
  final CompassTheme theme;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final c = Offset(w / 2, w / 2);
    final u = w / 320;
    double r(double v) => v * u;

    final tip = c.translate(0, -r(90));
    final halfW = r(10);
    final left = Path()
      ..moveTo(c.dx, c.dy)
      ..lineTo(c.dx - halfW, c.dy)
      ..lineTo(tip.dx, tip.dy)
      ..close();
    final right = Path()
      ..moveTo(c.dx, c.dy)
      ..lineTo(c.dx + halfW, c.dy)
      ..lineTo(tip.dx, tip.dy)
      ..close();
    final tail = Path()
      ..moveTo(c.dx - halfW, c.dy)
      ..lineTo(c.dx, c.dy + r(30))
      ..lineTo(c.dx + halfW, c.dy)
      ..close();

    final m = theme.metal;
    final Color lightA;
    final Color lightB;
    final Color darkA;
    final Color darkB;
    if (isAligned) {
      lightA = const Color(0xFF6EE7B7);
      lightB = const Color(0xFF10B981);
      darkA = const Color(0xFF059669);
      darkB = const Color(0xFF064E3B);
    } else {
      lightA = m.light;
      lightB = m.mid;
      darkA = Color.lerp(m.mid, m.dark, .45)!;
      darkB = m.dark;
    }

    final shadow = Paint()
      ..color = const Color(0x66000000)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, r(4));
    for (final part in [left, right, tail]) {
      canvas.drawPath(part.shift(Offset(r(1.5), r(4))), shadow);
    }

    final rect = Rect.fromPoints(tip, c.translate(0, r(30)));
    canvas.drawPath(
      left,
      Paint()
        ..shader = LinearGradient(colors: [lightA, lightB]).createShader(rect),
    );
    canvas.drawPath(
      right,
      Paint()
        ..shader = LinearGradient(colors: [darkA, darkB]).createShader(rect),
    );
    canvas.drawPath(
      tail,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color.lerp(m.dark, Colors.black, .2)!, m.dark],
        ).createShader(rect),
    );

    // Bright central spine.
    canvas.drawLine(
      c,
      tip,
      Paint()
        ..strokeWidth = r(1)
        ..color = Colors.white.withValues(alpha: .6),
    );
  }

  @override
  bool shouldRepaint(QiblaNeedlePainter oldDelegate) =>
      oldDelegate.isAligned != isAligned || oldDelegate.theme != theme;
}

/// Top overlay: glossy glass sheen over the dial and the domed centre hub.
class CompassGlassPainter extends CustomPainter {
  const CompassGlassPainter({this.theme = CompassTheme.emerald});

  final CompassTheme theme;

  @override
  void paint(Canvas canvas, Size size) {
    final m = theme.metal;
    final w = size.width;
    final c = Offset(w / 2, w / 2);
    final u = w / 320;
    double r(double v) => v * u;
    final dialR = w / 2 * theme.dialScale;

    // Glass sheen over the upper face.
    canvas.save();
    canvas.clipPath(Path()..addOval(Rect.fromCircle(center: c, radius: dialR)));
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader =
            RadialGradient(
              colors: [
                Colors.white.withValues(alpha: theme.darkDial ? .12 : .22),
                const Color(0x00FFFFFF),
              ],
            ).createShader(
              Rect.fromCircle(
                center: c.translate(-dialR * .25, -dialR * .55),
                radius: dialR * 1.05,
              ),
            ),
    );
    canvas.restore();

    // Fixed marker at 12 o'clock: where the phone points.
    final tipY = c.dy - dialR + r(9);
    final marker = Path()
      ..moveTo(c.dx, tipY)
      ..lineTo(c.dx - r(8), tipY - r(14))
      ..lineTo(c.dx + r(8), tipY - r(14))
      ..close();
    canvas.drawPath(
      marker.shift(Offset(0, r(2))),
      Paint()
        ..color = const Color(0x77000000)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r(2.5)),
    );
    canvas.drawPath(
      marker,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [m.light, m.mid],
        ).createShader(marker.getBounds()),
    );
    canvas.drawPath(
      marker,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r(1.2)
        ..color = m.dark,
    );

    // Domed centre hub (rivet).
    canvas.drawCircle(
      c.translate(0, r(2)),
      r(15),
      Paint()
        ..color = const Color(0x66000000)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r(3)),
    );
    canvas.drawCircle(
      c,
      r(15),
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.3, -0.3),
          radius: 0.9,
          colors: [m.light, m.mid, Color.lerp(m.mid, m.dark, .4)!, m.dark],
          stops: const [0, 0.45, 0.78, 1],
        ).createShader(Rect.fromCircle(center: c, radius: r(15))),
    );
    canvas.drawCircle(
      c,
      r(15),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r(1)
        ..color = m.dark,
    );
    canvas.drawCircle(c, r(6), Paint()..color = theme.hubCore);
    canvas.drawCircle(
      c.translate(-r(4.5), -r(4.5)),
      r(2.6),
      Paint()..color = Colors.white.withValues(alpha: .75),
    );
  }

  @override
  bool shouldRepaint(CompassGlassPainter oldDelegate) =>
      oldDelegate.theme != theme;
}
