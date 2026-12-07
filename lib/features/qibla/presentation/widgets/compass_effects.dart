import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/compass_theme.dart';
import '../pages/qibla_page.dart';

/// Where an effect layer sits in the compass stack.
enum CompassEffectLayer {
  /// Behind the bezel: the Qibla halo.
  halo,

  /// On the turning dial: twinkling stars.
  dial,

  /// Over the bezel and dial, standing still: light sweep, astrolabe ring.
  bezel,
}

/// Live effects of a standalone compass (see [CompassEffect]), one layer
/// at a time so each can sit at its place in the compass stack. Stops when
/// the page is hidden (TickerMode) and stays still when the system asks
/// for less motion.
class CompassEffects extends StatefulWidget {
  const CompassEffects({
    super.key,
    required this.theme,
    required this.layer,
    required this.size,
    this.aligned = false,
  });

  final CompassTheme theme;
  final CompassEffectLayer layer;
  final double size;

  /// Pointing at the Qibla: turns the halo on.
  final bool aligned;

  /// Whether [theme] paints anything on [layer]; skip the widget if not.
  static bool has(CompassTheme theme, CompassEffectLayer layer) {
    final e = theme.effects;
    return switch (layer) {
      CompassEffectLayer.halo => e.contains(CompassEffect.alignGlow),
      CompassEffectLayer.dial => e.contains(CompassEffect.stars),
      CompassEffectLayer.bezel =>
        e.contains(CompassEffect.sweep) || e.contains(CompassEffect.astrolabe),
    };
  }

  @override
  State<CompassEffects> createState() => _CompassEffectsState();
}

class _CompassEffectsState extends State<CompassEffects>
    with SingleTickerProviderStateMixin {
  /// One slow loop; each effect runs at a whole multiple of it.
  late final AnimationController _clock = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 60),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _clock.stop();
    } else if (!_clock.isAnimating) {
      _clock.repeat();
    }
  }

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final paint = CustomPaint(
      size: Size.square(widget.size),
      painter: _EffectsPainter(
        theme: widget.theme,
        layer: widget.layer,
        clock: _clock,
      ),
    );
    final child = RepaintBoundary(child: IgnorePointer(child: paint));
    if (widget.layer != CompassEffectLayer.halo) return child;
    return AnimatedOpacity(
      opacity: widget.aligned ? 1 : 0,
      duration: const Duration(milliseconds: 350),
      child: child,
    );
  }
}

class _Star {
  const _Star(this.angle, this.distance, this.radius, this.phase);

  final double angle;

  /// Share of the dial radius.
  final double distance;

  /// Against the 320 px reference.
  final double radius;
  final double phase;
}

final List<_Star> _stars = () {
  final random = math.Random(7);
  return List.generate(46, (_) {
    return _Star(
      random.nextDouble() * math.pi * 2,
      math.sqrt(random.nextDouble()) * .9,
      .6 + random.nextDouble() * 1.3,
      random.nextDouble(),
    );
  });
}();

class _EffectsPainter extends CustomPainter {
  _EffectsPainter({
    required this.theme,
    required this.layer,
    required this.clock,
  }) : super(repaint: clock);

  final CompassTheme theme;
  final CompassEffectLayer layer;
  final Animation<double> clock;

  @override
  void paint(Canvas canvas, Size size) {
    final t = clock.value;
    final w = size.width;
    final c = Offset(w / 2, w / 2);
    final u = w / 320;
    final outer = w / 2;
    final dialR = outer * theme.dialScale;
    switch (layer) {
      case CompassEffectLayer.halo:
        _halo(canvas, c, outer, t);
      case CompassEffectLayer.dial:
        _starsOnDial(canvas, c, dialR, u, t);
      case CompassEffectLayer.bezel:
        if (theme.effects.contains(CompassEffect.astrolabe)) {
          _astrolabe(canvas, c, dialR, u, t);
        }
        if (theme.effects.contains(CompassEffect.sweep)) {
          _sweep(canvas, c, outer, dialR, t);
        }
    }
  }

  /// Pulse every 1.6 s.
  void _halo(Canvas canvas, Offset c, double outer, double t) {
    final pulse = .5 + .5 * math.sin(t * math.pi * 2 * 37.5);
    final radius = outer * 1.16;
    canvas.drawCircle(
      c,
      radius,
      Paint()
        ..shader = RadialGradient(
          colors: [
            theme.glow.withValues(alpha: 0),
            theme.glow.withValues(alpha: .35 + .3 * pulse),
            theme.glow.withValues(alpha: 0),
          ],
          stops: const [.78, .87, 1],
        ).createShader(Rect.fromCircle(center: c, radius: radius)),
    );
  }

  void _starsOnDial(Canvas canvas, Offset c, double dialR, double u, double t) {
    final dot = Paint();
    final ray = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = .7 * u;
    for (final star in _stars) {
      // Each star twinkles about every 3 s, out of step with the others.
      final s = math.sin(math.pi * (t * 20 + star.phase));
      final alpha = .2 + .8 * math.pow(s.abs(), 3);
      final p =
          c +
          Offset(math.cos(star.angle), math.sin(star.angle)) *
              (dialR * star.distance);
      final r = star.radius * u;
      dot.color = theme.glow.withValues(alpha: alpha * .9);
      canvas.drawCircle(p, r, dot);
      if (star.radius > 1.5) {
        ray.color = theme.glow.withValues(alpha: alpha * .7);
        final l = r * 3.2 * alpha;
        canvas
          ..drawLine(p.translate(-l, 0), p.translate(l, 0), ray)
          ..drawLine(p.translate(0, -l), p.translate(0, l), ray);
      }
    }
  }

  /// Engraved ring just inside the dial edge, one turn a minute the other
  /// way round.
  void _astrolabe(Canvas canvas, Offset c, double dialR, double u, double t) {
    final m = theme.metal;
    final inner = dialR * .87;
    final outerR = dialR * .95;
    canvas
      ..save()
      ..translate(c.dx, c.dy)
      ..rotate(-t * math.pi * 2);
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1 * u
      ..color = m.mid.withValues(alpha: .85);
    canvas
      ..drawCircle(Offset.zero, inner, line)
      ..drawCircle(Offset.zero, outerR, line);
    final tick = Paint()
      ..strokeWidth = .8 * u
      ..color = m.light.withValues(alpha: .7);
    for (var i = 0; i < 48; i++) {
      final a = i * math.pi * 2 / 48;
      final d = Offset(math.cos(a), math.sin(a));
      final long = i % 6 == 0;
      canvas.drawLine(
        d * inner,
        d * (long ? outerR : inner + (outerR - inner) * .45),
        tick,
      );
    }
    final pointer = Paint()..color = m.mid;
    for (var i = 0; i < 8; i++) {
      final a = i * math.pi / 4 + math.pi / 8;
      final d = Offset(math.cos(a), math.sin(a));
      final n = Offset(-d.dy, d.dx);
      final tip = d * (outerR + 4 * u);
      canvas.drawPath(
        Path()
          ..moveTo(tip.dx, tip.dy)
          ..lineTo((d * outerR + n * 2.4 * u).dx, (d * outerR + n * 2.4 * u).dy)
          ..lineTo((d * (outerR - 4 * u)).dx, (d * (outerR - 4 * u)).dy)
          ..lineTo((d * outerR - n * 2.4 * u).dx, (d * outerR - n * 2.4 * u).dy)
          ..close(),
        pointer,
      );
    }
    canvas.restore();
  }

  /// A band of light round the bezel, one turn every 6 s.
  void _sweep(Canvas canvas, Offset c, double outer, double dialR, double t) {
    final ring = Path()
      ..fillType = PathFillType.evenOdd
      ..addOval(Rect.fromCircle(center: c, radius: outer * .985))
      ..addOval(Rect.fromCircle(center: c, radius: dialR));
    final angle = t * math.pi * 2 * 10;
    canvas.drawPath(
      ring,
      Paint()
        ..blendMode = BlendMode.plus
        ..shader = SweepGradient(
          colors: [
            theme.glow.withValues(alpha: 0),
            theme.glow.withValues(alpha: .22),
            Colors.white.withValues(alpha: .38),
            theme.glow.withValues(alpha: .22),
            theme.glow.withValues(alpha: 0),
          ],
          stops: const [0, .045, .07, .095, .14],
          transform: GradientRotation(angle),
        ).createShader(Rect.fromCircle(center: c, radius: outer)),
    );
  }

  @override
  bool shouldRepaint(_EffectsPainter old) =>
      old.theme != theme || old.layer != layer || old.clock != clock;
}

/// A still compass face (bezel, dial, letters, glass) for previews, with
/// its live effects when [animate] is on.
class CompassFace extends StatelessWidget {
  const CompassFace({
    super.key,
    required this.theme,
    required this.size,
    this.animate = false,
  });

  final CompassTheme theme;
  final double size;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    final dial = size * theme.dialScale;
    final cache = (size * MediaQuery.devicePixelRatioOf(context)).round();
    bool on(CompassEffectLayer layer) =>
        animate && CompassEffects.has(theme, layer);
    return SizedBox.square(
      dimension: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (on(CompassEffectLayer.halo))
            CompassEffects(
              theme: theme,
              layer: CompassEffectLayer.halo,
              size: size,
              aligned: true,
            ),
          Image.asset(
            theme.ringAsset,
            width: size,
            height: size,
            cacheWidth: cache,
            filterQuality: FilterQuality.medium,
            gaplessPlayback: true,
          ),
          Image.asset(
            theme.dialAsset,
            width: dial,
            height: dial,
            cacheWidth: cache,
            filterQuality: FilterQuality.medium,
            gaplessPlayback: true,
          ),
          if (on(CompassEffectLayer.dial))
            CompassEffects(
              theme: theme,
              layer: CompassEffectLayer.dial,
              size: size,
            ),
          CustomPaint(
            size: Size.square(size),
            painter: CardinalBadgesPainter(theme: theme),
          ),
          if (on(CompassEffectLayer.bezel))
            CompassEffects(
              theme: theme,
              layer: CompassEffectLayer.bezel,
              size: size,
            ),
          CustomPaint(
            size: Size.square(size),
            painter: CompassGlassPainter(theme: theme),
          ),
        ],
      ),
    );
  }
}
