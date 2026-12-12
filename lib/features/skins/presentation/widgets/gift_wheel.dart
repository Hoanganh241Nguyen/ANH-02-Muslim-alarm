import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/services/gift_wheel_service.dart';

/// Turns of the wheel (1 = a full circle) that end with slice [index] centred
/// under the pointer, at least [spins] full circles on from [from].
double wheelTurnsFor(int index, {required double from, int spins = 5}) =>
    from.ceilToDouble() + spins - index / GiftWheelService.prizes.length;

/// The slice under the pointer once the wheel has turned [turns].
int wheelSliceAt(double turns) {
  final n = GiftWheelService.prizes.length;
  return (-turns * n).round() % n;
}

/// Share of the wheel's radius taken by the turning disc; the rest is the
/// fixed rim.
const double _discShare = .8;

/// Jewel tones of the slices; the top prize is the one ruby.
const _emerald = Color(0xFF0E6B52);
const _lapis = Color(0xFF1F4A94);
const _ruby = Color(0xFF9B1F3C);
const _night = Color(0xFF04140F);

/// Gold on every skin: some have a teal or lilac accent, which does not read
/// as metal.
const _goldBase = Color(0xFFECC96B);

/// The gift wheel as a mosque ornament: a mihrab arch in every slice, a rim
/// of girih stars and lamps, a khatam star with a crescent in the middle.
/// Only the disc turns, by [turns]; the rim, hub and pointer stay still. The
/// lamps on the rim keep blinking, faster while it turns.
/// Geometry only, no Quran text or sacred names on a game of chance.
class GiftWheel extends StatefulWidget {
  const GiftWheel({super.key, required this.turns});

  final Animation<double> turns;

  @override
  State<GiftWheel> createState() => _GiftWheelState();
}

class _GiftWheelState extends State<GiftWheel> {
  /// Flips every [_blinkEvery]: a timer, so the screen only redraws then.
  final ValueNotifier<int> _blink = ValueNotifier(0);
  static const _blinkEvery = Duration(milliseconds: 450);
  Timer? _timer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _timer?.cancel();
      _timer = null;
    } else {
      _timer ??= Timer.periodic(_blinkEvery, (_) => _blink.value++);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _blink.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final turns = widget.turns;
    final gold = _Gold(_goldBase);
    final font = DefaultTextStyle.of(context).style.fontFamily;
    return ExcludeSemantics(
      child: AspectRatio(
        aspectRatio: 1,
        child: Stack(
          fit: StackFit.expand,
          children: [
            RepaintBoundary(child: CustomPaint(painter: _GlowPainter(gold))),
            RotationTransition(
              turns: turns,
              child: RepaintBoundary(
                child: CustomPaint(painter: _DiscPainter(gold, font)),
              ),
            ),
            RepaintBoundary(child: CustomPaint(painter: _RimPainter(gold))),
            // On its own: the lamps change as the wheel turns.
            RepaintBoundary(
              child: CustomPaint(painter: _LampsPainter(gold, turns, _blink)),
            ),
            RepaintBoundary(child: CustomPaint(painter: _FrontPainter(gold))),
          ],
        ),
      ),
    );
  }
}

/// Shades of one gold, for a metal look.
class _Gold {
  _Gold(this.base)
    : light = Color.lerp(base, Colors.white, .6)!,
      dark = Color.lerp(base, const Color(0xFF5A3A0C), .55)!;

  final Color base;
  final Color light;
  final Color dark;

  Shader metal(Rect rect) => SweepGradient(
    colors: [base, light, base, dark, base, light, base, dark, base],
  ).createShader(rect);

  Shader vertical(Rect rect) => LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [light, base, dark],
    stops: const [0, .5, 1],
  ).createShader(rect);

  @override
  bool operator ==(Object other) => other is _Gold && other.base == base;

  @override
  int get hashCode => base.hashCode;
}

/// A star of [points] points round [centre], its first point up.
Path _starPath(Offset centre, double outer, double inner, {int points = 8}) {
  final path = Path();
  for (var i = 0; i < points * 2; i++) {
    final at =
        centre +
        Offset.fromDirection(
          -math.pi / 2 + math.pi / points * i,
          i.isEven ? outer : inner,
        );
    i == 0 ? path.moveTo(at.dx, at.dy) : path.lineTo(at.dx, at.dy);
  }
  return path..close();
}

/// The khatam: the eight-pointed star made by two crossed squares.
Path _khatam(Offset centre, double r) => _starPath(centre, r, r * .765);

/// A crescent of radius [r], opening to the upper right.
Path _crescent(Offset centre, double r) => Path.combine(
  PathOperation.difference,
  Path()..addOval(Rect.fromCircle(center: centre, radius: r)),
  Path()..addOval(
    Rect.fromCircle(center: centre + Offset(r * .36, -r * .2), radius: r * .8),
  ),
);

/// Soft light and a drop shadow behind the wheel.
class _GlowPainter extends CustomPainter {
  _GlowPainter(this.gold);

  final _Gold gold;

  @override
  void paint(Canvas canvas, Size size) {
    final centre = size.center(Offset.zero);
    final r = size.shortestSide / 2;
    canvas
      ..drawCircle(
        centre,
        r * .97,
        Paint()
          ..color = gold.base.withValues(alpha: .38)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * .13),
      )
      ..drawCircle(centre, r * .9, Paint()..color = _night);
  }

  @override
  bool shouldRepaint(_GlowPainter old) => old.gold != gold;
}

/// The turning disc: a girih ground with one mihrab arch per prize.
class _DiscPainter extends CustomPainter {
  _DiscPainter(this.gold, this.fontFamily);

  final _Gold gold;
  final String? fontFamily;

  /// The arch of one slice, pointing up from the hub, for a disc of radius 1.
  static Path _arch(double inset) {
    final w = .245 - inset;
    final foot = .08 - inset * .5;
    final apex = -.965 + inset * 1.7;
    return Path()
      ..moveTo(-foot, -.26 - inset)
      ..lineTo(-w, -.64)
      ..cubicTo(-w, -.82, -.1, -.83, 0, apex)
      ..cubicTo(.1, -.83, w, -.82, w, -.64)
      ..lineTo(foot, -.26 - inset)
      ..quadraticBezierTo(0, -.22 - inset, -foot, -.26 - inset)
      ..close();
  }

  @override
  void paint(Canvas canvas, Size size) {
    const prizes = GiftWheelService.prizes;
    final slice = 2 * math.pi / prizes.length;
    // From here on the disc has radius 1.
    final r = size.shortestSide / 2 * _discShare;
    const unit = Rect.fromLTRB(-1, -1, 1, 1);
    canvas
      ..translate(size.width / 2, size.height / 2)
      ..scale(r);

    canvas
      ..save()
      ..clipPath(Path()..addOval(unit))
      ..drawRect(
        unit,
        Paint()
          ..shader = const RadialGradient(
            colors: [Color(0xFF0C3A30), _night],
          ).createShader(unit),
      );
    _girih(canvas);
    canvas.restore();

    for (var i = 0; i < prizes.length; i++) {
      final prize = prizes[i];
      final best = prize.kind == WheelPrizeKind.points && prize.amount >= 100;
      final jewel = best
          ? _ruby
          : i.isEven
          ? _emerald
          : _lapis;
      canvas
        ..save()
        ..rotate(slice * i);
      _drawArch(canvas, jewel);
      // The prize as a small picture in the wide part of the arch, with how
      // much of it on a badge: points, spins, or days to use it.
      canvas
        ..save()
        ..translate(0, -.6)
        ..scale(1.2);
      _drawHalo(canvas);
      switch (prize.kind) {
        case WheelPrizeKind.points:
          _drawCoin(canvas, Offset.zero, .092);
        case WheelPrizeKind.spins:
          _drawMiniWheel(canvas);
        case WheelPrizeKind.skin:
          _drawSkin(canvas);
        case WheelPrizeKind.bead:
          _drawTasbih(canvas);
      }
      _drawBadge(canvas, '${prize.amount}');
      canvas
        ..restore()
        ..restore();
    }

    // Gold ribs between the arches, each ending in a star at the rim.
    for (var i = 0; i < prizes.length; i++) {
      canvas
        ..save()
        ..rotate(slice * (i + .5))
        ..drawRect(
          const Rect.fromLTRB(-.009, -1, .009, -.2),
          Paint()
            ..shader = LinearGradient(
              colors: [gold.dark, gold.light, gold.dark],
            ).createShader(const Rect.fromLTRB(-.009, -1, .009, 0)),
        )
        ..drawPath(
          _khatam(const Offset(0, -.885), .078),
          Paint()..color = _night,
        )
        ..drawPath(
          _khatam(const Offset(0, -.885), .062),
          Paint()
            ..shader = gold.vertical(const Rect.fromLTRB(-.1, -.95, .1, -.82)),
        )
        ..drawCircle(const Offset(0, -.885), .022, Paint()..color = _ruby)
        ..restore();
    }
  }

  /// Faint lattice of khatam stars and the crosses between them.
  void _girih(Canvas canvas) {
    const step = .2;
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = .007
      ..color = gold.base.withValues(alpha: .42);
    for (var y = -5; y <= 5; y++) {
      for (var x = -5; x <= 5; x++) {
        final at = Offset(x * step, y * step);
        canvas
          ..drawPath(_khatam(at, step * .5), line)
          ..drawCircle(at, step * .12, line);
      }
    }
  }

  void _drawArch(Canvas canvas, Color jewel) {
    const bounds = Rect.fromLTRB(-.32, -.97, .32, -.22);
    final outer = _arch(0);
    canvas
      ..drawPath(
        outer.shift(const Offset(0, .012)),
        Paint()
          ..color = Colors.black.withValues(alpha: .55)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, .02),
      )
      ..drawPath(outer, Paint()..shader = gold.vertical(bounds))
      ..drawPath(
        _arch(.02),
        Paint()
          ..shader = RadialGradient(
            center: const Alignment(0, -.15),
            radius: .75,
            colors: [
              Color.lerp(jewel, Colors.white, .22)!,
              jewel,
              Color.lerp(jewel, Colors.black, .55)!,
            ],
            stops: const [0, .45, 1],
          ).createShader(bounds),
      )
      // The thin inner line of a carved niche.
      ..drawPath(
        _arch(.046),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = .006
          ..color = gold.light.withValues(alpha: .55),
      );
  }

  /// Lamplight behind a prize.
  void _drawHalo(Canvas canvas) => canvas.drawCircle(
    Offset.zero,
    .12,
    Paint()
      ..color = const Color(0xFFFFE3A0).withValues(alpha: .26)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, .05),
  );

  static Paint _soft(double alpha, double blur) => Paint()
    ..color = Colors.black.withValues(alpha: alpha)
    ..maskFilter = MaskFilter.blur(BlurStyle.normal, blur);

  /// A thick gold coin with a khatam struck into it.
  void _drawCoin(Canvas canvas, Offset at, double r) {
    final rect = Rect.fromCircle(center: at, radius: r);
    final star = _khatam(at, r * .5);
    canvas
      ..drawCircle(at + Offset(0, r * .26), r, _soft(.5, r * .2))
      ..drawCircle(at + Offset(0, r * .15), r, Paint()..color = gold.dark)
      ..drawCircle(
        at,
        r,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [gold.light, gold.base, const Color(0xFFD39A35)],
          ).createShader(rect),
      )
      ..drawCircle(
        at,
        r * .76,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = r * .08
          ..color = gold.dark.withValues(alpha: .7),
      )
      ..drawPath(
        star.shift(Offset(0, r * .07)),
        Paint()..color = gold.light.withValues(alpha: .9),
      )
      ..drawPath(star, Paint()..color = const Color(0xFFA06A1C));
  }

  /// One more spin: the wheel itself, in small, with an arrow round it.
  void _drawMiniWheel(Canvas canvas) {
    const r = .062;
    const colors = [_emerald, Color(0xFFF6E7C1), _ruby, Color(0xFFF6E7C1)];
    final box = Rect.fromCircle(center: Offset.zero, radius: r);
    canvas
      ..drawCircle(const Offset(0, .014), r * 1.15, _soft(.5, .014))
      ..drawCircle(
        Offset.zero,
        r * 1.16,
        Paint()..shader = gold.vertical(box.inflate(r * .16)),
      );
    for (var i = 0; i < 8; i++) {
      canvas.drawArc(
        box,
        math.pi / 4 * i - math.pi / 8,
        math.pi / 4,
        true,
        Paint()..color = colors[i % colors.length],
      );
    }
    canvas
      ..drawCircle(Offset.zero, r * .3, Paint()..color = gold.dark)
      ..drawCircle(Offset.zero, r * .22, Paint()..color = gold.light);

    const ring = .104;
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = .015
      ..strokeCap = StrokeCap.round
      ..color = gold.light;
    for (final start in [-math.pi * .86, math.pi * .14]) {
      const sweep = math.pi * .56;
      final end = start + sweep;
      final tip = Offset.fromDirection(end, ring);
      final along = Offset.fromDirection(end + math.pi / 2);
      final out = Offset.fromDirection(end);
      canvas
        ..drawArc(
          Rect.fromCircle(center: Offset.zero, radius: ring),
          start,
          sweep,
          false,
          line,
        )
        ..drawPath(
          Path()
            ..moveTo(tip.dx + along.dx * .034, tip.dy + along.dy * .034)
            ..lineTo(tip.dx + out.dx * .024, tip.dy + out.dy * .024)
            ..lineTo(tip.dx - out.dx * .024, tip.dy - out.dy * .024)
            ..close(),
          Paint()..color = gold.light,
        );
    }
  }

  /// A skin: a phone showing a mosque at dusk, in front of another one.
  void _drawSkin(Canvas canvas) {
    void phone(double angle, Offset at, List<Color> sky, {bool front = false}) {
      const frame = Rect.fromLTRB(-.058, -.098, .058, .098);
      final glass = RRect.fromRectAndRadius(
        frame.deflate(.009),
        const Radius.circular(.014),
      );
      canvas
        ..save()
        ..translate(at.dx, at.dy)
        ..rotate(angle)
        ..drawRRect(
          RRect.fromRectAndRadius(
            frame.shift(const Offset(0, .012)),
            const Radius.circular(.022),
          ),
          _soft(.5, .014),
        )
        ..drawRRect(
          RRect.fromRectAndRadius(frame, const Radius.circular(.022)),
          Paint()..shader = gold.vertical(frame),
        )
        ..save()
        ..clipRRect(glass)
        ..drawRect(
          frame,
          Paint()
            ..shader = LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: sky,
            ).createShader(frame),
        );
      if (front) {
        final dark = Paint()..color = const Color(0xFF14122E);
        canvas
          ..drawPath(
            _crescent(const Offset(-.004, -.052), .019),
            Paint()..color = const Color(0xFFFFF3CF),
          )
          // Dome, hall and two minarets.
          ..drawPath(
            Path()
              ..moveTo(-.027, .044)
              ..cubicTo(-.036, .012, -.008, .008, 0, -.014)
              ..cubicTo(.008, .008, .036, .012, .027, .044)
              ..close(),
            dark,
          )
          ..drawRect(const Rect.fromLTRB(-.06, .042, .06, .1), dark)
          ..drawRect(const Rect.fromLTRB(-.043, .006, -.035, .06), dark)
          ..drawRect(const Rect.fromLTRB(.035, .006, .043, .06), dark)
          ..drawCircle(const Offset(-.039, .004), .0062, dark)
          ..drawCircle(const Offset(.039, .004), .0062, dark)
          ..drawRRect(
            RRect.fromRectAndCorners(
              const Rect.fromLTRB(-.01, .058, .01, .1),
              topLeft: const Radius.circular(.01),
              topRight: const Radius.circular(.01),
            ),
            Paint()..color = const Color(0xFFFFD98A),
          );
      }
      canvas
        ..restore()
        ..restore();
    }

    phone(.24, const Offset(.04, -.004), const [
      Color(0xFF1B8A6B),
      Color(0xFF0A3B30),
    ]);
    phone(-.1, const Offset(-.018, .004), const [
      Color(0xFF3A2F78),
      Color(0xFFD9688A),
      Color(0xFFFFC27A),
    ], front: true);
  }

  /// Prayer beads: a loop on a cord, with its long bead and tassel.
  void _drawTasbih(Canvas canvas) {
    const count = 14;
    const loop = Offset(0, -.026);
    Offset on(double angle) =>
        loop + Offset(math.cos(angle) * .078, math.sin(angle) * .07);
    final cord = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = .006
      ..color = gold.base;
    canvas.drawOval(
      Rect.fromCenter(center: loop, width: .156, height: .14),
      cord,
    );
    for (var i = 0; i < count; i++) {
      // The gap at the bottom is where the tassel hangs.
      final at = on(math.pi / 2 + 2 * math.pi / count * (i + .5));
      const r = .0168;
      canvas
        ..drawCircle(at + const Offset(0, .006), r, _soft(.45, .005))
        ..drawCircle(
          at,
          r,
          Paint()
            ..shader = const RadialGradient(
              center: Alignment(-.35, -.45),
              colors: [Color(0xFFD9FFF0), Color(0xFF35B58E), Color(0xFF0B4D3A)],
              stops: [0, .45, 1],
            ).createShader(Rect.fromCircle(center: at, radius: r)),
        );
    }
    final metal = Paint()
      ..shader = gold.vertical(const Rect.fromLTRB(-.02, .04, .02, .12));
    canvas
      ..drawOval(const Rect.fromLTRB(-.012, .038, .012, .076), metal)
      ..drawPath(
        Path()
          ..moveTo(-.008, .074)
          ..lineTo(.008, .074)
          ..lineTo(.021, .122)
          ..quadraticBezierTo(0, .13, -.021, .122)
          ..close(),
        metal,
      );
    for (final x in const [-.009, 0.0, .009]) {
      canvas.drawLine(
        Offset(x * .5, .084),
        Offset(x, .12),
        Paint()
          ..strokeWidth = .0035
          ..color = gold.dark.withValues(alpha: .7),
      );
    }
  }

  /// The count in a small red badge on the picture's top corner, like the one
  /// on an app icon; wider for longer numbers.
  void _drawBadge(Canvas canvas, String text) {
    // Laid out large and scaled down: text of a fraction of a pixel is not.
    const px = 200.0;
    const half = .038;
    final painter = TextPainter(
      textDirection: TextDirection.ltr,
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: Colors.white,
          fontFamily: fontFamily,
          fontSize: 11,
          height: 1,
          fontWeight: FontWeight.w800,
        ),
      ),
    )..layout();
    final w = math.max(half, painter.width / px / 2 + .017);
    const at = Offset(.082, -.084);
    final plate = RRect.fromRectAndRadius(
      Rect.fromCenter(center: at, width: w * 2, height: half * 2),
      const Radius.circular(half),
    );
    canvas
      ..drawRRect(plate.shift(const Offset(0, .008)), _soft(.5, .01))
      ..drawRRect(plate.inflate(.007), Paint()..color = const Color(0xFFFFF6DC))
      ..drawRRect(plate, Paint()..color = const Color(0xFFE5342F))
      ..save()
      ..translate(at.dx, at.dy)
      ..scale(1 / px);
    painter.paint(canvas, Offset(-painter.width / 2, -painter.height / 2));
    canvas.restore();
    painter.dispose();
  }

  @override
  bool shouldRepaint(_DiscPainter old) =>
      old.gold != gold || old.fontFamily != fontFamily;
}

/// The still rim: gold edges round a dark band of interlaced stars.
class _RimPainter extends CustomPainter {
  _RimPainter(this.gold);

  final _Gold gold;

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..translate(size.width / 2, size.height / 2)
      ..scale(size.shortestSide / 2);
    const unit = Rect.fromLTRB(-1, -1, 1, 1);

    void ring(double radius, double width, Paint paint) => canvas.drawCircle(
      Offset.zero,
      radius,
      paint
        ..style = PaintingStyle.stroke
        ..strokeWidth = width,
    );

    // The rim's shadow on the disc, so the disc sits inside it.
    ring(
      _discShare - .01,
      .05,
      Paint()
        ..color = Colors.black.withValues(alpha: .55)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, .02),
    );
    ring(.89, .17, Paint()..color = const Color(0xFF07261F));

    // The band: two zigzags crossing, a star in every eye.
    const n = _LampsPainter.count;
    final weave = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = .009
      ..strokeJoin = StrokeJoin.round
      ..color = gold.base.withValues(alpha: .85);
    for (final phase in [0, 1]) {
      final path = Path();
      for (var i = 0; i <= n * 2; i++) {
        final at = Offset.fromDirection(
          -math.pi / 2 + math.pi / n * i,
          (i + phase).isEven ? .945 : .845,
        );
        i == 0 ? path.moveTo(at.dx, at.dy) : path.lineTo(at.dx, at.dy);
      }
      canvas.drawPath(path, weave);
    }

    ring(.975, .05, Paint()..shader = gold.metal(unit));
    ring(.998, .006, Paint()..color = gold.dark);
    ring(.95, .006, Paint()..color = gold.dark);
    ring(.815, .035, Paint()..shader = gold.metal(unit));
    ring(.797, .005, Paint()..color = gold.dark);

    // Pearls on both gold edges.
    for (var i = 0; i < n * 3; i++) {
      final angle = 2 * math.pi / (n * 3) * i;
      canvas
        ..drawCircle(
          Offset.fromDirection(angle, .975),
          .013,
          Paint()..color = gold.dark,
        )
        ..drawCircle(
          Offset.fromDirection(angle, .976) + const Offset(-.002, -.003),
          .009,
          Paint()..color = gold.light,
        );
    }
  }

  @override
  bool shouldRepaint(_RimPainter old) => old.gold != gold;
}

/// Lamps in the rim: every other one lit, swapping as the wheel turns.
class _LampsPainter extends CustomPainter {
  _LampsPainter(this.gold, this.turns, this.blink)
    : super(repaint: Listenable.merge([turns, blink]));

  static const int count = 24;

  final _Gold gold;
  final Animation<double> turns;
  final ValueNotifier<int> blink;

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..translate(size.width / 2, size.height / 2)
      ..scale(size.shortestSide / 2);
    final odd = ((turns.value * 12).floor() + blink.value).isOdd ? 1 : 0;
    for (var i = 0; i < count; i++) {
      final lit = (i + odd).isEven;
      final at = Offset.fromDirection(
        -math.pi / 2 + 2 * math.pi / count * (i + .5),
        .895,
      );
      if (lit) {
        canvas.drawCircle(
          at,
          .05,
          Paint()
            ..color = const Color(0xFFFFD98A).withValues(alpha: .6)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, .022),
        );
      }
      canvas
        ..drawPath(
          _khatam(at, .036),
          Paint()..color = lit ? const Color(0xFFFFF3CF) : gold.dark,
        )
        ..drawCircle(at, .013, Paint()..color = lit ? Colors.white : gold.base);
    }
  }

  @override
  bool shouldRepaint(_LampsPainter old) =>
      old.gold != gold || old.turns != turns;
}

/// In front of everything: the hub, the glass shine and the pointer.
class _FrontPainter extends CustomPainter {
  _FrontPainter(this.gold);

  final _Gold gold;

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..translate(size.width / 2, size.height / 2)
      ..scale(size.shortestSide / 2);
    _hub(canvas);
    _pointer(canvas);
  }

  void _hub(Canvas canvas) {
    Rect box(double r) => Rect.fromCircle(center: Offset.zero, radius: r);
    canvas
      ..drawCircle(
        const Offset(0, .015),
        .215,
        Paint()
          ..color = Colors.black.withValues(alpha: .6)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, .03),
      )
      // A sixteen-point sunburst, the khatam on it, then the night sky.
      ..drawPath(
        _starPath(Offset.zero, .235, .19, points: 16),
        Paint()..shader = gold.metal(box(.235)),
      )
      ..drawCircle(Offset.zero, .178, Paint()..color = const Color(0xFF07261F))
      ..drawPath(
        _khatam(Offset.zero, .172),
        Paint()..shader = gold.vertical(box(.172)),
      )
      ..drawPath(
        _khatam(Offset.zero, .142),
        Paint()
          ..shader = const RadialGradient(
            colors: [Color(0xFF17705A), Color(0xFF052019)],
          ).createShader(box(.142)),
      )
      ..drawPath(
        _crescent(const Offset(-.008, .006), .074),
        Paint()..shader = gold.vertical(box(.074)),
      )
      ..drawPath(
        _starPath(const Offset(.032, -.016), .03, .012, points: 5),
        Paint()..color = gold.light,
      );
  }

  /// A drop of ruby in gold, hung over the rim, under a small crescent.
  void _pointer(Canvas canvas) {
    Path drop(double inset) {
      final w = .088 - inset;
      return Path()
        ..moveTo(0, -.7 - inset * 2.2)
        ..cubicTo(-.02, -.78, -w, -.82, -w, -.895)
        ..arcToPoint(Offset(w, -.895), radius: Radius.circular(w))
        ..cubicTo(w, -.82, .02, -.78, 0, -.7 - inset * 2.2)
        ..close();
    }

    const bounds = Rect.fromLTRB(-.09, -.99, .09, -.7);
    canvas
      ..drawPath(
        drop(0).shift(const Offset(0, .018)),
        Paint()
          ..color = Colors.black.withValues(alpha: .6)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, .02),
      )
      ..drawPath(drop(0), Paint()..shader = gold.vertical(bounds))
      ..drawPath(
        drop(.022),
        Paint()
          ..shader = const RadialGradient(
            center: Alignment(-.2, -.45),
            radius: .8,
            colors: [Color(0xFFFF7A90), Color(0xFFC3244A), Color(0xFF5E0E24)],
            stops: [0, .4, 1],
          ).createShader(bounds),
      )
      ..drawOval(
        const Rect.fromLTRB(-.042, -.95, -.006, -.905),
        Paint()..color = Colors.white.withValues(alpha: .55),
      );
  }

  @override
  bool shouldRepaint(_FrontPainter old) => old.gold != gold;
}
