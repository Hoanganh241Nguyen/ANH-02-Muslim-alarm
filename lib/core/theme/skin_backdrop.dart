import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui show Image, PictureRecorder;
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import 'app_skin.dart';

/// Full-screen background of a skin: the original artwork for the default
/// skin, a gradient plus a painted Islamic motif for the others.
class SkinBackdropView extends StatelessWidget {
  const SkinBackdropView({
    super.key,
    required this.skin,
    this.cacheWidth,
    this.scale = 1,
  });

  final AppSkin skin;
  final int? cacheWidth;

  /// Motif scale for the painted fallback (smaller in previews).
  final double scale;

  /// Artwork for a skin, if one is bundled (drawn from the prompts in
  /// "Claude outputs/skin_background_prompts.md"). Without it the skin
  /// falls back to its painted motif.
  static String assetFor(AppSkin skin) =>
      'assets/images/skins/bg_${skin.id}.webp';

  @override
  Widget build(BuildContext context) {
    final painted = skin.backdrop == SkinBackdrop.image
        ? _image('assets/images/bg_darkmode.webp', null)
        : RepaintBoundary(
            child: CustomPaint(
              painter: SkinBackdropPainter(skin, scale: scale),
              child: const SizedBox.expand(),
            ),
          );
    final isDefault = skin.backdrop == SkinBackdrop.image;
    // Previews (scale < 1) show the artwork brighter, without blur.
    final preview = scale < 1;
    return Stack(
      fit: StackFit.expand,
      children: [
        if (isDefault || preview)
          _image(assetFor(skin), painted)
        else
          // The artwork is detailed; soften it so cards and text read
          // clearly on top. Blurred once into a bitmap, not every frame.
          _BlurredArtwork(
            asset: assetFor(skin),
            sigma: 2.2,
            cacheWidth: cacheWidth,
            fallback: painted,
          ),
        DecoratedBox(
          decoration: BoxDecoration(
            color: isDefault ? skin.background.withValues(alpha: 0.18) : null,
            gradient: isDefault
                ? null
                : LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      skin.background.withValues(alpha: preview ? .3 : .72),
                      skin.background.withValues(alpha: preview ? .25 : .62),
                      skin.background.withValues(alpha: preview ? .1 : .38),
                    ],
                    stops: const [0, .55, 1],
                  ),
          ),
        ),
      ],
    );
  }

  Widget _image(String asset, Widget? fallback) => Image.asset(
    asset,
    fit: BoxFit.cover,
    cacheWidth: cacheWidth,
    filterQuality: FilterQuality.low,
    gaplessPlayback: true,
    errorBuilder: fallback == null
        ? null
        : (context, error, stackTrace) => fallback,
  );
}

/// Skin artwork with its softening blur baked into a bitmap once.
///
/// An [ImageFiltered] over the full screen is cheap to build but Impeller
/// keeps no raster cache: it re-blurs the whole screen on every frame in
/// which anything on screen changes (the countdown each second, an ad
/// shimmer, a scroll). Baked, each frame only draws a bitmap. Until the
/// bitmap is ready (the first frame or two), the live blur shows.
class _BlurredArtwork extends StatefulWidget {
  const _BlurredArtwork({
    required this.asset,
    required this.sigma,
    required this.cacheWidth,
    required this.fallback,
  });

  final String asset;

  /// Blur radius in logical pixels, as [ImageFiltered] uses it.
  final double sigma;
  final int? cacheWidth;
  final Widget fallback;

  @override
  State<_BlurredArtwork> createState() => _BlurredArtworkState();
}

class _BlurredArtworkState extends State<_BlurredArtwork> {
  /// Baked bitmaps by asset, decode width and screen size; only the last
  /// few are kept (one skin shows at a time).
  static final Map<String, Future<ui.Image>> _baked = {};
  static const _keep = 3;

  String? _key;
  ui.Image? _image;
  bool _failed = false;

  void _ensure(Size size) {
    if (!size.isFinite || size.isEmpty) return;
    final key =
        '${widget.asset}|${widget.cacheWidth}|${widget.sigma}|'
        '${size.width.round()}x${size.height.round()}';
    if (key == _key) return;
    _key = key;
    _image = null;
    _failed = false;
    var future = _baked.remove(key);
    future ??= _bake(widget.asset, widget.cacheWidth, size, widget.sigma);
    // Most recent last; drop the oldest beyond [_keep].
    _baked[key] = future;
    while (_baked.length > _keep) {
      _baked.remove(_baked.keys.first);
    }
    future.then(
      (image) {
        if (mounted && _key == key) setState(() => _image = image);
      },
      onError: (Object _) {
        _baked.remove(key);
        if (mounted && _key == key) setState(() => _failed = true);
      },
    );
  }

  static Future<ui.Image> _bake(
    String asset,
    int? cacheWidth,
    Size size,
    double sigma,
  ) async {
    final provider = ResizeImage.resizeIfNeeded(
      cacheWidth,
      null,
      AssetImage(asset),
    );
    final loaded = Completer<ImageInfo>();
    final stream = provider.resolve(ImageConfiguration.empty);
    final listener = ImageStreamListener(
      (info, _) {
        if (!loaded.isCompleted) loaded.complete(info);
      },
      onError: (error, stack) {
        if (!loaded.isCompleted) loaded.completeError(error, stack);
      },
    );
    stream.addListener(listener);
    final ImageInfo info;
    try {
      info = await loaded.future;
    } finally {
      stream.removeListener(listener);
    }
    final source = info.image;
    try {
      final w = source.width;
      final h = source.height;
      // Drawn with BoxFit.cover: one image pixel spans `cover` logical
      // pixels, so the blur in image pixels is sigma / cover.
      final cover = math.max(size.width / w, size.height / h);
      final s = sigma / cover;
      final recorder = ui.PictureRecorder();
      Canvas(recorder).drawImage(
        source,
        Offset.zero,
        Paint()
          ..imageFilter = ImageFilter.blur(
            sigmaX: s,
            sigmaY: s,
            tileMode: TileMode.clamp,
          ),
      );
      final picture = recorder.endRecording();
      try {
        return await picture.toImage(w, h);
      } finally {
        picture.dispose();
      }
    } finally {
      info.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_failed) return widget.fallback;
    return LayoutBuilder(
      builder: (context, box) {
        _ensure(box.biggest);
        final image = _image;
        if (image != null) {
          return RawImage(
            image: image,
            fit: BoxFit.cover,
            filterQuality: FilterQuality.low,
          );
        }
        return ImageFiltered(
          imageFilter: ImageFilter.blur(
            sigmaX: widget.sigma,
            sigmaY: widget.sigma,
          ),
          child: Image.asset(
            widget.asset,
            fit: BoxFit.cover,
            cacheWidth: widget.cacheWidth,
            filterQuality: FilterQuality.low,
            gaplessPlayback: true,
            errorBuilder: (context, error, stackTrace) => widget.fallback,
          ),
        );
      },
    );
  }
}

class SkinBackdropPainter extends CustomPainter {
  SkinBackdropPainter(this.skin, {this.scale = 1});

  final AppSkin skin;

  /// Motif scale; previews use a smaller one so the pattern reads at
  /// thumbnail size.
  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final radial =
        skin.backdrop == SkinBackdrop.arabesque ||
        skin.backdrop == SkinBackdrop.image;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = radial
            ? RadialGradient(
                center: const Alignment(0, -.85),
                radius: 1.15,
                colors: [skin.gradientTop, skin.background],
                stops: const [0, .75],
              ).createShader(rect)
            : LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [skin.gradientTop, skin.background],
                stops: const [0, .72],
              ).createShader(rect),
    );

    switch (skin.backdrop) {
      case SkinBackdrop.image:
        break;
      case SkinBackdrop.dunes:
        _dunes(canvas, size);
      case SkinBackdrop.stars:
        _stars(canvas, size, count: 46);
        _crescent(
          canvas,
          Offset(size.width * .8, size.height * .1),
          20 * scale,
        );
      case SkinBackdrop.arches:
        _arches(canvas, size);
      case SkinBackdrop.girih:
        _girih(canvas, size, alpha: .13);
      case SkinBackdrop.arabesque:
        _arabesque(canvas, size);
      case SkinBackdrop.lattice:
        _lattice(canvas, size);
      case SkinBackdrop.ramadan:
        _girih(canvas, size, alpha: .06);
        _stars(canvas, size, count: 30);
        _crescent(
          canvas,
          Offset(size.width * .72, size.height * .12),
          22 * scale,
        );
        _lanterns(canvas, size);
        _skyline(canvas, size);
    }
  }

  Paint _stroke(double alpha, [double width = 1]) => Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = width * scale.clamp(.6, 1)
    ..color = skin.accent.withValues(alpha: alpha);

  void _dunes(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final far = Path()
      ..moveTo(0, h * .8)
      ..quadraticBezierTo(w * .3, h * .73, w * .55, h * .79)
      ..quadraticBezierTo(w * .8, h * .84, w, h * .77)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    final near = Path()
      ..moveTo(0, h * .88)
      ..quadraticBezierTo(w * .35, h * .82, w * .65, h * .89)
      ..quadraticBezierTo(w * .85, h * .93, w, h * .87)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(far, Paint()..color = Colors.black.withValues(alpha: .22));
    canvas.drawPath(near, Paint()..color = Colors.black.withValues(alpha: .3));
    // Sun glow behind the dunes.
    canvas.drawCircle(
      Offset(w * .72, h * .76),
      w * .28,
      Paint()
        ..shader =
            RadialGradient(
              colors: [
                skin.accent.withValues(alpha: .22),
                skin.accent.withValues(alpha: 0),
              ],
            ).createShader(
              Rect.fromCircle(
                center: Offset(w * .72, h * .76),
                radius: w * .28,
              ),
            ),
    );
    canvas.drawPath(far, _stroke(.18));
  }

  void _stars(Canvas canvas, Size size, {required int count}) {
    final random = math.Random(7);
    final paint = Paint();
    for (var i = 0; i < count; i++) {
      final dx = random.nextDouble() * size.width;
      final dy = random.nextDouble() * size.height * .55;
      final r = (.5 + random.nextDouble() * 1.1) * scale.clamp(.6, 1);
      paint.color = Colors.white.withValues(
        alpha: .25 + random.nextDouble() * .5,
      );
      canvas.drawCircle(Offset(dx, dy), r, paint);
    }
  }

  void _crescent(Canvas canvas, Offset center, double r) {
    final outer = Path()..addOval(Rect.fromCircle(center: center, radius: r));
    final inner = Path()
      ..addOval(
        Rect.fromCircle(
          center: center + Offset(r * .42, -r * .22),
          radius: r * .86,
        ),
      );
    final moon = Path.combine(PathOperation.difference, outer, inner);
    canvas.drawCircle(
      center,
      r * 2.4,
      Paint()
        ..shader = RadialGradient(
          colors: [
            skin.accent.withValues(alpha: .18),
            skin.accent.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: center, radius: r * 2.4)),
    );
    canvas.drawPath(moon, Paint()..color = skin.accent.withValues(alpha: .9));
  }

  void _arches(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    void row(double baseY, double archW, double alpha) {
      final paint = _stroke(alpha, 1.4);
      for (var x = -archW / 2; x < w + archW; x += archW) {
        final path = Path()
          ..moveTo(x + archW * .08, h)
          ..lineTo(x + archW * .08, baseY)
          // Horseshoe arch: the curve swells wider than its posts.
          ..cubicTo(
            x - archW * .08,
            baseY - archW * .55,
            x + archW * .5,
            baseY - archW * .95,
            x + archW * .5,
            baseY - archW * .95,
          )
          ..cubicTo(
            x + archW * .5,
            baseY - archW * .95,
            x + archW * 1.08,
            baseY - archW * .55,
            x + archW * .92,
            baseY,
          )
          ..lineTo(x + archW * .92, h);
        canvas.drawPath(path, paint);
      }
    }

    row(h * .8, w / 3.2, .26);
    row(h * .9, w / 5.5, .14);
    _girih(canvas, Size(w, h * .45), alpha: .05);
  }

  /// Eight-pointed star tiling: two squares at 45 degrees in each cell, with
  /// lines joining neighbouring stars.
  void _girih(Canvas canvas, Size size, {required double alpha}) {
    final cell = 56.0 * scale;
    final paint = _stroke(alpha);
    final r = cell * .36;
    for (var y = 0.0; y < size.height + cell; y += cell) {
      for (var x = 0.0; x < size.width + cell; x += cell) {
        final c = Offset(x, y);
        final star = Path();
        for (var i = 0; i < 16; i++) {
          final angle = i * math.pi / 8 - math.pi / 2;
          final radius = i.isEven ? r : r * .62;
          final p = c + Offset(math.cos(angle), math.sin(angle)) * radius;
          i == 0 ? star.moveTo(p.dx, p.dy) : star.lineTo(p.dx, p.dy);
        }
        star.close();
        canvas.drawPath(star, paint);
        canvas.drawLine(c + Offset(r, 0), c + Offset(cell - r, 0), paint);
        canvas.drawLine(c + Offset(0, r), c + Offset(0, cell - r), paint);
        canvas.drawRect(
          Rect.fromCenter(
            center: c + Offset(cell / 2, cell / 2),
            width: cell * .2,
            height: cell * .2,
          ),
          paint,
        );
      }
    }
  }

  void _arabesque(Canvas canvas, Size size) {
    final cell = 48.0 * scale;
    final paint = _stroke(.11);
    for (var y = 0.0; y < size.height + cell; y += cell) {
      for (var x = 0.0; x < size.width + cell; x += cell) {
        canvas.drawCircle(Offset(x, y), cell / 2, paint);
        canvas.drawCircle(Offset(x + cell / 2, y + cell / 2), cell / 2, paint);
      }
    }
    final glow = Offset(size.width * .5, size.height * .22);
    canvas.drawCircle(
      glow,
      size.width * .7,
      Paint()
        ..shader = RadialGradient(
          colors: [
            skin.accent.withValues(alpha: .14),
            skin.accent.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: glow, radius: size.width * .7)),
    );
  }

  void _lattice(Canvas canvas, Size size) {
    final cell = 30.0 * scale;
    final paint = _stroke(.16);
    final dot = Paint()..color = skin.accent.withValues(alpha: .26);
    for (var y = 0.0; y < size.height + cell; y += cell) {
      for (var x = 0.0; x < size.width + cell; x += cell) {
        final path = Path()
          ..moveTo(x + cell / 2, y)
          ..lineTo(x + cell, y + cell / 2)
          ..lineTo(x + cell / 2, y + cell)
          ..lineTo(x, y + cell / 2)
          ..close();
        canvas.drawPath(path, paint);
        canvas.drawCircle(
          Offset(x + cell / 2, y + cell / 2),
          1.6 * scale.clamp(.6, 1),
          dot,
        );
      }
    }
    // Gold vignette from the edges, then a fine double frame.
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          radius: .9,
          colors: [Colors.transparent, Colors.black.withValues(alpha: .55)],
        ).createShader(rect),
    );
    final inset = 8.0 * scale;
    final frame = RRect.fromRectAndRadius(
      rect.deflate(inset),
      Radius.circular(26 * scale),
    );
    canvas.drawRRect(frame, _stroke(.45, 1.2));
    canvas.drawRRect(frame.deflate(4 * scale), _stroke(.2, .8));
  }

  void _lanterns(Canvas canvas, Size size) {
    final w = size.width;
    final s = scale;
    void lantern(double x, double drop, double height) {
      final top = drop;
      final glowCenter = Offset(x, top + height * .55);
      canvas.drawCircle(
        glowCenter,
        height * 1.3,
        Paint()
          ..shader =
              RadialGradient(
                colors: [
                  skin.accent.withValues(alpha: .28),
                  skin.accent.withValues(alpha: 0),
                ],
              ).createShader(
                Rect.fromCircle(center: glowCenter, radius: height * 1.3),
              ),
      );
      canvas.drawLine(Offset(x, 0), Offset(x, top), _stroke(.45, .8));
      final bodyW = height * .62;
      final body = Path()
        ..moveTo(x, top)
        ..lineTo(x + bodyW * .3, top + height * .18)
        ..lineTo(x + bodyW / 2, top + height * .3)
        ..lineTo(x + bodyW / 2, top + height * .78)
        ..lineTo(x + bodyW * .25, top + height)
        ..lineTo(x - bodyW * .25, top + height)
        ..lineTo(x - bodyW / 2, top + height * .78)
        ..lineTo(x - bodyW / 2, top + height * .3)
        ..lineTo(x - bodyW * .3, top + height * .18)
        ..close();
      canvas.drawPath(
        body,
        Paint()..color = skin.accent.withValues(alpha: .72),
      );
      canvas.drawRect(
        Rect.fromLTRB(
          x - bodyW * .3,
          top + height * .36,
          x + bodyW * .3,
          top + height * .72,
        ),
        Paint()..color = const Color(0xFFFFF4C9).withValues(alpha: .85),
      );
    }

    lantern(w * .1, 70 * s, 36 * s);
    lantern(w * .22, 30 * s, 26 * s);
    lantern(w * .9, 52 * s, 32 * s);
  }

  void _skyline(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final base = h * .9;
    final u = w / 20;
    final path = Path()..moveTo(0, h);
    path.lineTo(0, base);
    // Left minaret.
    path
      ..lineTo(u * 2, base)
      ..lineTo(u * 2, base - u * 4.5)
      ..lineTo(u * 2.5, base - u * 5.4)
      ..lineTo(u * 3, base - u * 4.5)
      ..lineTo(u * 3, base);
    // Side dome.
    path
      ..lineTo(u * 4.5, base)
      ..lineTo(u * 4.5, base - u * 1.2)
      ..arcToPoint(
        Offset(u * 7.5, base - u * 1.2),
        radius: Radius.circular(u * 1.5),
      )
      ..lineTo(u * 7.5, base);
    // Main dome.
    path
      ..lineTo(u * 7.5, base - u * 1.6)
      ..cubicTo(
        u * 7.5,
        base - u * 4.4,
        u * 10,
        base - u * 4.6,
        u * 10,
        base - u * 5.6,
      )
      ..cubicTo(
        u * 10,
        base - u * 4.6,
        u * 12.5,
        base - u * 4.4,
        u * 12.5,
        base - u * 1.6,
      )
      ..lineTo(u * 12.5, base);
    // Side dome.
    path
      ..lineTo(u * 12.5, base - u * 1.2)
      ..arcToPoint(
        Offset(u * 15.5, base - u * 1.2),
        radius: Radius.circular(u * 1.5),
      )
      ..lineTo(u * 15.5, base);
    // Right minaret.
    path
      ..lineTo(u * 17, base)
      ..lineTo(u * 17, base - u * 4.5)
      ..lineTo(u * 17.5, base - u * 5.4)
      ..lineTo(u * 18, base - u * 4.5)
      ..lineTo(u * 18, base)
      ..lineTo(w, base)
      ..lineTo(w, h)
      ..close();
    canvas.drawPath(path, Paint()..color = Colors.black.withValues(alpha: .5));
    canvas.drawPath(path, _stroke(.3, 1));
    canvas.drawLine(
      Offset(u * 10, base - u * 5.6),
      Offset(u * 10, base - u * 6.4),
      _stroke(.6, 1.2),
    );
  }

  @override
  bool shouldRepaint(SkinBackdropPainter oldDelegate) =>
      oldDelegate.skin.id != skin.id || oldDelegate.scale != scale;
}
