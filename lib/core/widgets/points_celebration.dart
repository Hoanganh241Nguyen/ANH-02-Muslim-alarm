import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';

import '../services/audio_player_dispose.dart';
import '../../language/generated/app_localizations.dart';
import '../constants/app_colors.dart';

/// Celebrates points just earned (e.g. after a rewarded ad) in an Islamic
/// geometric style: soft gold light rays, a bevelled gold eight-pointed star
/// rosette (Rub el Hizb) around an emerald medallion with inlaid stars, a
/// light sweep across it, girih rings spreading out, stars, crescents and
/// glints bursting and drifting down, and the points counting up above a
/// gold-framed cartouche.
///
/// Deliberately no Quranic or devotional text: points are an app reward,
/// not a good deed. Closes itself after a moment or on tap.
///
/// [unit], [title] and [total] replace the points texts, for other rewards
/// (e.g. the hasanat doubled by the prayer x2 ad); [balance] is then unused.
Future<void> showPointsCelebration(
  BuildContext context, {
  required int points,
  int balance = 0,
  String? unit,
  String? title,
  String? total,
}) {
  HapticFeedback.mediumImpact();
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: Colors.black.withValues(alpha: .7),
    transitionDuration: const Duration(milliseconds: 220),
    pageBuilder: (_, _, _) => _PointsCelebration(
      points: points,
      balance: balance,
      unit: unit,
      title: title,
      total: total,
    ),
    transitionBuilder: (_, animation, _, child) =>
        FadeTransition(opacity: animation, child: child),
  );
}

const double _w = 340;
const double _h = 500;
const Offset _centre = Offset(_w / 2, 175);
const double _medal = 210;

class _PointsCelebration extends StatefulWidget {
  const _PointsCelebration({
    required this.points,
    required this.balance,
    this.unit,
    this.title,
    this.total,
  });

  final int points;
  final int balance;
  final String? unit;
  final String? title;
  final String? total;

  @override
  State<_PointsCelebration> createState() => _PointsCelebrationState();
}

class _PointsCelebrationState extends State<_PointsCelebration>
    with TickerProviderStateMixin {
  /// The burst, rings, sweep and count: plays once.
  late final AnimationController _burst = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  );

  /// Slow turn of the rays and the rosette: loops.
  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 16),
  );

  late final List<_Particle> _particles = _makeParticles();
  bool _closed = false;

  /// A short soft chime as the medallion lands. It doesn't take audio
  /// focus, so a recitation playing elsewhere keeps going.
  final AudioPlayer _chime = AudioPlayer(handleAudioSessionActivation: false);

  @override
  void initState() {
    super.initState();
    _playChime();
    _burst.forward();
    _spin.repeat();
    Future<void>.delayed(const Duration(milliseconds: 3000), _close);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _burst.value = 1;
      _spin.stop();
    }
  }

  void _close() {
    if (_closed || !mounted) return;
    _closed = true;
    Navigator.of(context).maybePop();
  }

  Future<void> _playChime() async {
    try {
      await _chime.setAsset('assets/sounds/points_chime.m4a');
      await _chime.setVolume(.8);
      if (mounted) await _chime.play();
    } catch (_) {
      // No sound is fine: the celebration still shows.
    }
  }

  @override
  void dispose() {
    unawaited(_chime.disposeQuietly());
    _burst.dispose();
    _spin.dispose();
    super.dispose();
  }

  static List<_Particle> _makeParticles() {
    final random = math.Random();
    return List.generate(34, (i) {
      return _Particle(
        angle: random.nextDouble() * math.pi * 2,
        speed: .5 + random.nextDouble() * .6,
        size: 4.5 + random.nextDouble() * 7,
        spin: (random.nextDouble() - .5) * 6,
        kind: i % 5 == 0
            ? _Kind.crescent
            : i % 3 == 0
            ? _Kind.glint
            : _Kind.star,
        delay: random.nextDouble() * .14,
        warm: random.nextDouble(),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final gold = AppColors.softGold;
    final deep = AppColors.emerald;
    final pale = Color.lerp(gold, Colors.white, .7)!;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _close,
      child: Material(
        type: MaterialType.transparency,
        child: Center(
          child: FittedBox(
            child: AnimatedBuilder(
              animation: Listenable.merge([_burst, _spin]),
              builder: (context, _) {
                final t = _burst.value;
                final pop = Curves.elasticOut.transform(
                  (t / .42).clamp(0.0, 1.0),
                );
                final count =
                    (widget.points *
                            Curves.easeOutCubic.transform(
                              ((t - .15) / .45).clamp(0.0, 1.0),
                            ))
                        .round();
                final textIn = Curves.easeOutCubic.transform(
                  ((t - .3) / .3).clamp(0.0, 1.0),
                );
                return SizedBox(
                  width: _w,
                  height: _h,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned.fill(
                        child: CustomPaint(
                          painter: _BurstPainter(
                            t: t,
                            turn: _spin.value,
                            particles: _particles,
                            gold: gold,
                          ),
                        ),
                      ),
                      Positioned(
                        left: _centre.dx - _medal / 2,
                        top: _centre.dy - _medal / 2,
                        child: Transform.scale(
                          scale: .25 + .75 * pop,
                          child: SizedBox.square(
                            dimension: _medal,
                            child: CustomPaint(
                              painter: _MedallionPainter(
                                turn: _spin.value,
                                shine: ((t - .35) / .4).clamp(0.0, 1.0),
                                gold: gold,
                                deep: deep,
                              ),
                              child: Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    ShaderMask(
                                      blendMode: BlendMode.srcIn,
                                      shaderCallback: (r) => LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [
                                          Colors.white,
                                          pale,
                                          Color.lerp(gold, Colors.white, .2)!,
                                        ],
                                      ).createShader(r),
                                      child: Text(
                                        '+$count',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 46,
                                          fontWeight: FontWeight.w900,
                                          height: 1,
                                          shadows: [
                                            Shadow(
                                              color: Colors.black.withValues(
                                                alpha: .35,
                                              ),
                                              offset: const Offset(0, 2),
                                              blurRadius: 4,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      (widget.unit ?? l10n.pointsUnit)
                                          .toUpperCase(),
                                      style: TextStyle(
                                        color: pale,
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 2.2,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 312,
                        left: 14,
                        right: 14,
                        child: Opacity(
                          opacity: textIn,
                          child: Transform.translate(
                            offset: Offset(0, 16 * (1 - textIn)),
                            child: Column(
                              children: [
                                _Cartouche(
                                  gold: gold,
                                  deep: deep,
                                  title:
                                      widget.title ?? l10n.pointsCelebrateTitle,
                                  total:
                                      widget.total ??
                                      l10n.pointsCelebrateTotal(widget.balance),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  l10n.pointsCelebrateHint,
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: .5),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// Gold-framed panel with the title and the new total.
class _Cartouche extends StatelessWidget {
  const _Cartouche({
    required this.gold,
    required this.deep,
    required this.title,
    required this.total,
  });

  final Color gold;
  final Color deep;
  final String title;
  final String total;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _CartouchePainter(gold: gold, deep: deep),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(26, 16, 26, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color.lerp(gold, Colors.white, .2),
                fontSize: 22,
                fontWeight: FontWeight.w900,
                height: 1.15,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.fromLTRB(10, 5, 14, 5),
              decoration: BoxDecoration(
                color: gold.withValues(alpha: .16),
                borderRadius: BorderRadius.circular(99),
                border: Border.all(color: gold.withValues(alpha: .45)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox.square(
                    dimension: 18,
                    child: CustomPaint(
                      painter: PointsStarBadgePainter(
                        turn: 0,
                        gold: gold,
                        deep: deep,
                        glow: false,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      total,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CartouchePainter extends CustomPainter {
  _CartouchePainter({required this.gold, required this.deep});

  final Color gold;
  final Color deep;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final shape = _cartouche(rect);
    canvas.drawPath(
      shape,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.lerp(deep, Colors.black, .3)!,
            Color.lerp(deep, Colors.black, .62)!,
          ],
        ).createShader(rect),
    );
    // Faint star lattice inside.
    canvas.save();
    canvas.clipPath(shape);
    final lattice = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = .7
      ..color = gold.withValues(alpha: .09);
    for (var y = 0.0; y < size.height + 28; y += 28) {
      for (var x = 0.0; x < size.width + 28; x += 28) {
        canvas.drawPath(rubElHizbPath(Offset(x, y), 9, 0), lattice);
      }
    }
    canvas.restore();
    // Double gold frame.
    canvas.drawPath(
      shape,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..color = gold.withValues(alpha: .9),
    );
    canvas.drawPath(
      _cartouche(rect.deflate(5)),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = .8
        ..color = gold.withValues(alpha: .45),
    );
    // Small stars on the side points and the top and bottom centres.
    final starPaint = Paint()..color = gold;
    for (final p in [
      Offset(0, size.height / 2),
      Offset(size.width, size.height / 2),
      Offset(size.width / 2, 0),
      Offset(size.width / 2, size.height),
    ]) {
      canvas.drawPath(rubElHizbPath(p, 5.5, 0), starPaint);
    }
  }

  /// Rounded panel whose short sides come to a point, like a cartouche.
  static Path _cartouche(Rect r) {
    final notch = math.min(16.0, r.height / 3);
    return Path()
      ..moveTo(r.left + notch, r.top)
      ..lineTo(r.right - notch, r.top)
      ..quadraticBezierTo(r.right - 2, r.top + 2, r.right, r.center.dy)
      ..quadraticBezierTo(r.right - 2, r.bottom - 2, r.right - notch, r.bottom)
      ..lineTo(r.left + notch, r.bottom)
      ..quadraticBezierTo(r.left + 2, r.bottom - 2, r.left, r.center.dy)
      ..quadraticBezierTo(r.left + 2, r.top + 2, r.left + notch, r.top)
      ..close();
  }

  @override
  bool shouldRepaint(_CartouchePainter old) =>
      old.gold != gold || old.deep != deep;
}

enum _Kind { star, crescent, glint }

class _Particle {
  const _Particle({
    required this.angle,
    required this.speed,
    required this.size,
    required this.spin,
    required this.kind,
    required this.delay,
    required this.warm,
  });

  final double angle;
  final double speed;
  final double size;
  final double spin;
  final _Kind kind;
  final double delay;

  /// 0..1: how close to white this one is.
  final double warm;
}

/// Eight-pointed star made of two overlapping squares (Rub el Hizb).
Path rubElHizbPath(Offset c, double r, double rotation) {
  final squares = <Path>[];
  for (final base in [0.0, math.pi / 4]) {
    final square = Path();
    for (var i = 0; i < 4; i++) {
      final a = rotation + base + i * math.pi / 2;
      final p = c + Offset(math.cos(a), math.sin(a)) * r;
      i == 0 ? square.moveTo(p.dx, p.dy) : square.lineTo(p.dx, p.dy);
    }
    squares.add(square..close());
  }
  return Path.combine(PathOperation.union, squares[0], squares[1]);
}

/// Pointed eight-ray star, for small sparks.
Path _star8(Offset c, double r, double rotation) {
  final path = Path();
  for (var i = 0; i < 16; i++) {
    final a = rotation + i * math.pi / 8;
    final rr = i.isEven ? r : r * .42;
    final p = c + Offset(math.cos(a), math.sin(a)) * rr;
    i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
  }
  return path..close();
}

/// Four-ray glint: a thin bright cross that twinkles.
Path _glint(Offset c, double r) {
  final path = Path();
  for (var i = 0; i < 8; i++) {
    final a = i * math.pi / 4;
    final rr = i.isEven ? r : r * .16;
    final p = c + Offset(math.cos(a), math.sin(a)) * rr;
    i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
  }
  return path..close();
}

Path _crescent(Offset c, double r, double rotation) {
  final outer = Path()..addOval(Rect.fromCircle(center: c, radius: r));
  final cut = c + Offset(math.cos(rotation), math.sin(rotation)) * r * .45;
  final inner = Path()..addOval(Rect.fromCircle(center: cut, radius: r * .82));
  return Path.combine(PathOperation.difference, outer, inner);
}

/// A small gold Rub el Hizb with an emerald centre: the points badge, used
/// in the cartouche and the gain banner.
class PointsStarBadgePainter extends CustomPainter {
  PointsStarBadgePainter({
    required this.turn,
    required this.gold,
    required this.deep,
    this.glow = true,
  });

  final double turn;
  final Color gold;
  final Color deep;
  final bool glow;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2;
    final light = Color.lerp(gold, Colors.white, .5)!;
    final dark = Color.lerp(gold, Colors.black, .3)!;
    if (glow) {
      canvas.drawCircle(
        c,
        r * .8,
        Paint()
          ..color = gold.withValues(alpha: .45)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7),
      );
    }
    final star = rubElHizbPath(c, r * .96, turn * math.pi * 2);
    canvas.drawPath(
      star,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [light, gold, dark],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );
    canvas.drawCircle(c, r * .44, Paint()..color = deep);
    canvas.drawCircle(
      c,
      r * .44,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(1, r * .08)
        ..color = light,
    );
    canvas.drawCircle(c, r * .14, Paint()..color = light);
  }

  @override
  bool shouldRepaint(PointsStarBadgePainter old) =>
      old.turn != turn || old.gold != gold || old.deep != deep;
}

class _MedallionPainter extends CustomPainter {
  _MedallionPainter({
    required this.turn,
    required this.shine,
    required this.gold,
    required this.deep,
  });

  final double turn;
  final double shine;
  final Color gold;
  final Color deep;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2;
    final rot = turn * math.pi * 2;
    final light = Color.lerp(gold, Colors.white, .55)!;
    final mid = Color.lerp(gold, Colors.white, .15)!;
    final dark = Color.lerp(gold, Colors.black, .4)!;
    final box = Rect.fromCircle(center: c, radius: r);

    // Warm glow behind.
    canvas.drawCircle(
      c,
      r * .9,
      Paint()
        ..color = gold.withValues(alpha: .4)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 30),
    );

    // Back star, half a step round: with the front one, a 16-point rosette.
    final backRot = rot / 6 + math.pi / 8;
    final back = rubElHizbPath(c, r * .97, backRot);
    canvas.drawPath(
      back,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [mid, dark],
        ).createShader(box),
    );
    canvas.drawPath(
      back,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = dark,
    );

    // Front star: bevelled gold, lit from the top left.
    final frontRot = rot / 6;
    final front = rubElHizbPath(c, r * .9, frontRot);
    canvas.drawShadow(front, Colors.black, 4, false);
    canvas.drawPath(
      front,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [light, gold, dark, gold],
          stops: const [0, .4, .78, 1],
        ).createShader(box),
    );
    // Metallic shimmer turning over it.
    canvas.drawPath(
      front,
      Paint()
        ..blendMode = BlendMode.softLight
        ..shader = SweepGradient(
          transform: GradientRotation(rot),
          colors: const [
            Colors.white,
            Colors.black,
            Colors.white,
            Colors.black,
            Colors.white,
          ],
        ).createShader(box),
    );
    // Inlaid inner outline and the outer edge.
    canvas.drawPath(
      rubElHizbPath(c, r * .8, frontRot),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3
        ..color = dark.withValues(alpha: .8),
    );
    canvas.drawPath(
      front,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..color = light,
    );
    // A bead just inside each of the 16 points.
    final bead = Paint()..color = light;
    for (var i = 0; i < 8; i++) {
      final a = i * math.pi / 4;
      canvas.drawCircle(
        c + Offset(math.cos(frontRot + a), math.sin(frontRot + a)) * r * .8,
        2.6,
        bead,
      );
      canvas.drawCircle(
        c + Offset(math.cos(backRot + a), math.sin(backRot + a)) * r * .88,
        2,
        bead,
      );
    }

    // Emerald disc with a gold rim.
    final discR = r * .58;
    final disc = Rect.fromCircle(center: c, radius: discR);
    canvas.drawCircle(
      c,
      discR + 4,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [light, dark],
        ).createShader(disc.inflate(4)),
    );
    canvas.drawCircle(
      c,
      discR,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-.3, -.4),
          radius: 1.1,
          colors: [
            Color.lerp(deep, Colors.white, .22)!,
            deep,
            Color.lerp(deep, Colors.black, .45)!,
          ],
          stops: const [0, .55, 1],
        ).createShader(disc),
    );
    // Inlay: a ring of small stars and a counter-turning star.
    canvas.save();
    canvas.clipPath(Path()..addOval(disc));
    final inlay = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = gold.withValues(alpha: .26);
    for (var i = 0; i < 8; i++) {
      final a = -rot / 8 + i * math.pi / 4;
      canvas.drawPath(
        rubElHizbPath(
          c + Offset(math.cos(a), math.sin(a)) * discR * .82,
          discR * .2,
          a,
        ),
        inlay,
      );
    }
    canvas.drawPath(rubElHizbPath(c, discR * .66, -rot / 8), inlay);
    canvas.drawCircle(c, discR * .9, inlay);
    // Top gloss.
    final gloss = Rect.fromCenter(
      center: c + Offset(0, -discR * .55),
      width: discR * 1.5,
      height: discR * .8,
    );
    canvas.drawOval(
      gloss,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white.withValues(alpha: .16),
            Colors.white.withValues(alpha: 0),
          ],
        ).createShader(gloss),
    );
    canvas.restore();
    canvas.drawCircle(
      c,
      discR,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = dark,
    );

    // One bright sweep across the whole medallion as it lands.
    if (shine > 0 && shine < 1) {
      final x = c.dx - r * 1.6 + r * 3.2 * Curves.easeInOut.transform(shine);
      canvas.save();
      canvas.clipPath(
        Path.combine(
          PathOperation.union,
          back,
          Path()..addOval(disc.inflate(4)),
        ),
      );
      canvas.translate(x, c.dy);
      canvas.rotate(.5);
      final band = Rect.fromCenter(
        center: Offset.zero,
        width: r * .45,
        height: r * 3,
      );
      canvas.drawRect(
        band,
        Paint()
          ..shader = LinearGradient(
            colors: [
              Colors.white.withValues(alpha: 0),
              Colors.white.withValues(alpha: .55),
              Colors.white.withValues(alpha: 0),
            ],
          ).createShader(band),
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_MedallionPainter old) =>
      old.turn != turn ||
      old.shine != shine ||
      old.gold != gold ||
      old.deep != deep;
}

class _BurstPainter extends CustomPainter {
  _BurstPainter({
    required this.t,
    required this.turn,
    required this.particles,
    required this.gold,
  });

  final double t;
  final double turn;
  final List<_Particle> particles;
  final Color gold;

  @override
  void paint(Canvas canvas, Size size) {
    const c = _centre;
    final appear = Curves.easeOut.transform((t / .35).clamp(0.0, 1.0));
    final pale = Color.lerp(gold, Colors.white, .6)!;

    // Halo.
    final haloRect = Rect.fromCircle(center: c, radius: 190);
    canvas.drawCircle(
      c,
      190,
      Paint()
        ..shader = RadialGradient(
          colors: [
            gold.withValues(alpha: .32 * appear),
            gold.withValues(alpha: .08 * appear),
            gold.withValues(alpha: 0),
          ],
          stops: const [0, .45, 1],
        ).createShader(haloRect),
    );

    // Light rays, long and short in turn, slowly turning.
    if (appear > 0) {
      final rayRot = turn * math.pi * 2 / 3;
      for (var i = 0; i < 24; i++) {
        final a = rayRot + i * math.pi / 12;
        final long = i.isEven;
        final len = (long ? 175.0 : 125.0) * (.6 + .4 * appear);
        final half = long ? .07 : .045;
        final p0 = c + Offset(math.cos(a - half), math.sin(a - half)) * 70;
        final p1 = c + Offset(math.cos(a + half), math.sin(a + half)) * 70;
        final tip = c + Offset(math.cos(a), math.sin(a)) * len;
        final ray = Path()
          ..moveTo(p0.dx, p0.dy)
          ..lineTo(tip.dx, tip.dy)
          ..lineTo(p1.dx, p1.dy)
          ..close();
        canvas.drawPath(
          ray,
          Paint()
            ..shader = RadialGradient(
              colors: [
                pale.withValues(alpha: (long ? .3 : .2) * appear),
                pale.withValues(alpha: 0),
              ],
            ).createShader(Rect.fromCircle(center: c, radius: len)),
        );
      }
    }

    // Two girih rings of small stars spreading out and fading.
    for (final (start, count, base) in const [
      (0.0, 16, 85.0),
      (.12, 24, 95.0),
    ]) {
      final ringT = Curves.easeOutCubic.transform(
        ((t - start) / .7).clamp(0.0, 1.0),
      );
      final alpha = ringT == 0 ? 0.0 : (1 - ringT) * .85;
      if (alpha <= 0) continue;
      final ringR = base + ringT * 125;
      final line = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3
        ..color = gold.withValues(alpha: alpha);
      canvas.drawCircle(c, ringR, line);
      canvas.drawCircle(c, ringR - 11, line..strokeWidth = .7);
      final fill = Paint()..color = pale.withValues(alpha: alpha);
      for (var i = 0; i < count; i++) {
        final a = i * 2 * math.pi / count + ringT * (start == 0 ? .5 : -.5);
        final p = c + Offset(math.cos(a), math.sin(a)) * (ringR - 5.5);
        canvas.drawPath(rubElHizbPath(p, count == 16 ? 5 : 3.4, a), fill);
      }
    }

    // Stars, crescents and glints bursting out, then drifting down.
    for (final p in particles) {
      final local = ((t - p.delay) / (1 - p.delay)).clamp(0.0, 1.0);
      if (local <= 0) continue;
      final out = Curves.easeOutQuart.transform(local);
      final distance = 60 + out * 165 * p.speed;
      final fall = local * local * 110;
      final pos =
          c +
          Offset(math.cos(p.angle), math.sin(p.angle)) * distance +
          Offset(0, fall);
      var alpha = 1 - Curves.easeIn.transform(local);
      if (p.kind == _Kind.glint) {
        // Twinkle.
        alpha *= .5 + .5 * math.sin(local * 18 + p.angle * 5).abs();
      }
      if (alpha <= 0) continue;
      final rot = p.spin * local;
      final colour = Color.lerp(gold, Colors.white, .15 + p.warm * .5)!;
      final path = switch (p.kind) {
        _Kind.crescent => _crescent(pos, p.size * .85, rot),
        _Kind.glint => _glint(pos, p.size * 1.3),
        _Kind.star => _star8(pos, p.size, rot),
      };
      // Soft halo under each, then the shape.
      canvas.drawCircle(
        pos,
        p.size * 1.6,
        Paint()..color = gold.withValues(alpha: alpha * .14),
      );
      canvas.drawPath(path, Paint()..color = colour.withValues(alpha: alpha));
    }
  }

  @override
  bool shouldRepaint(_BurstPainter old) =>
      old.t != t || old.turn != turn || old.gold != gold;
}
