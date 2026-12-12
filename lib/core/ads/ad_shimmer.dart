import 'package:flutter/material.dart';

/// Background of every ad slot: banners, native templates and their
/// shimmer (the native templates in res/layout use the same #F1F3F5).
const Color kAdBackground = Color(0xFFF1F3F5);

/// The large native pinned to the bottom (Home, PrayerScreenAds): flush with
/// the left, right and bottom edges, so only its top corners are round.
const BorderRadius kPinnedAdRadius = BorderRadius.vertical(
  top: Radius.circular(18),
);

/// Which ad the shimmer stands in for; each draws the blocks where that
/// layout puts its views, so the ad replaces it without a jump.
enum AdShimmerLayout {
  /// layout_native_template_high.xml: header (icon, "Ad" + headline,
  /// body), media, full-width call to action.
  high,

  /// layout_native_template_small.xml: the picture, then the brand row
  /// (icon, "Ad", advertiser), texts and the call to action in one column.
  small,

  /// layout_native_template_language.xml: icon, then the texts and the
  /// call to action in one column, on a dark card.
  language,

  /// layout_native_template_row.xml: icon, "Ad" + headline over one body
  /// line, the call to action at the end.
  row,

  /// layout_native_template_fullscreen.xml: media, then the info panel.
  fullscreen,

  /// A 320x50 banner: icon, two text lines, a button.
  banner,
}

class AdShimmer extends StatefulWidget {
  const AdShimmer({
    super.key,
    required this.height,
    this.backgroundColor = kAdBackground,
    this.borderRadius,
    this.layout = AdShimmerLayout.small,
    this.dark = false,
    this.headerEndInset = 0,
  });

  final double height;
  final Color backgroundColor;
  final BorderRadius? borderRadius;
  final AdShimmerLayout layout;

  /// Muted blocks for a dark, translucent card, so the shimmer does not
  /// flash light grey on a dark screen.
  final bool dark;

  /// Room kept at the end of the high template's header row (the collapse
  /// button drawn over the ad), as the template does.
  final double headerEndInset;

  @override
  State<AdShimmer> createState() => _AdShimmerState();
}

class _AdShimmerState extends State<AdShimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shimmer = AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (bounds) {
            final width = bounds.width == 0 ? 1.0 : bounds.width;
            final slide = _controller.value * width * 2 - width;
            return LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              // srcATop paints these over the opaque skeleton blocks: grey
              // blocks with a light band sweeping across them.
              colors: widget.dark
                  ? const [
                      _shimmerDarkBase,
                      _shimmerDarkHighlight,
                      _shimmerDarkBase,
                    ]
                  : const [_shimmerBase, _shimmerHighlight, _shimmerBase],
              stops: const [0.35, 0.5, 0.65],
              transform: _SlidingGradientTransform(slide),
            ).createShader(bounds);
          },
          child: child,
        );
      },
      child: _AdSkeleton(
        layout: widget.layout,
        headerEndInset: widget.headerEndInset,
      ),
    );

    // Dark: the same sweep, faded into translucent light blocks, on the card
    // the caller already paints (so no second background layer).
    final content = ColoredBox(
      color: widget.dark ? Colors.transparent : widget.backgroundColor,
      child: widget.dark ? Opacity(opacity: .22, child: shimmer) : shimmer,
    );

    return ClipRRect(
      borderRadius: widget.borderRadius ?? BorderRadius.zero,
      child: SizedBox(
        height: widget.height,
        width: double.infinity,
        child: content,
      ),
    );
  }
}

const _shimmerBase = Color(0xFFDADEE3);
const _shimmerHighlight = Color(0xFFF8F9FA);
// Opaque on purpose: srcATop keeps the blocks' alpha, and the Opacity
// around the dark shimmer does the fading.
const _shimmerDarkBase = Color(0xFFAEB9B6);
const _shimmerDarkHighlight = Color(0xFFFFFFFF);

class _AdSkeleton extends StatelessWidget {
  const _AdSkeleton({required this.layout, required this.headerEndInset});

  final AdShimmerLayout layout;
  final double headerEndInset;

  /// "Ad" label and headline on one line, as in every template.
  static Widget _titleRow({double headline = 15}) => Row(
    children: [
      const _Block(width: 22, height: 14, radius: 4),
      const SizedBox(width: 6),
      Expanded(child: _Block(height: headline, radius: 4)),
    ],
  );

  /// Up to two body lines, the second shorter.
  static Widget _body() => const Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _Block(height: 11, radius: 4),
      SizedBox(height: 5),
      FractionallySizedBox(
        alignment: AlignmentDirectional.centerStart,
        widthFactor: .6,
        child: _Block(height: 11, radius: 4),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    switch (layout) {
      case AdShimmerLayout.high:
        return Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.only(end: headerEndInset),
                child: Row(
                  children: [
                    const _Block(width: 54, height: 54),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _titleRow(),
                          const SizedBox(height: 6),
                          _body(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              const Expanded(child: _Block(radius: 6)),
              const SizedBox(height: 10),
              const _Block(height: 38, radius: 10),
            ],
          ),
        );
      case AdShimmerLayout.small:
        return Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _Block(width: 128, radius: 14),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Row(
                      children: [
                        _Block(width: 24, height: 24),
                        SizedBox(width: 6),
                        _Block(width: 22, height: 14, radius: 4),
                        SizedBox(width: 6),
                        Expanded(child: _Block(height: 11, radius: 4)),
                        SizedBox(width: 18),
                      ],
                    ),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const _Block(height: 14, radius: 4),
                          const SizedBox(height: 6),
                          _body(),
                        ],
                      ),
                    ),
                    const _Block(height: 34, radius: 10),
                  ],
                ),
              ),
            ],
          ),
        );
      case AdShimmerLayout.language:
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              const _Block(width: 56, height: 56, radius: 12),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _titleRow(),
                    const SizedBox(height: 5),
                    _body(),
                    const SizedBox(height: 8),
                    const _Block(height: 32, radius: 12),
                  ],
                ),
              ),
            ],
          ),
        );
      case AdShimmerLayout.row:
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              const _Block(width: 44, height: 44, radius: 8),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _titleRow(headline: 14),
                    const SizedBox(height: 6),
                    const FractionallySizedBox(
                      alignment: AlignmentDirectional.centerStart,
                      widthFactor: .8,
                      child: _Block(height: 11, radius: 4),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              const _Block(width: 72, height: 34, radius: 10),
            ],
          ),
        );
      case AdShimmerLayout.fullscreen:
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Expanded(child: _Block()),
              const SizedBox(height: 18),
              Row(
                children: [
                  const _Block(width: 48, height: 48, radius: 12),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _titleRow(headline: 18),
                        const SizedBox(height: 8),
                        _body(),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const _Block(height: 48, radius: 26),
            ],
          ),
        );
      case AdShimmerLayout.banner:
        return Center(
          child: SizedBox(
            width: 320,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Row(
                children: [
                  const _Block(width: 38, height: 38, radius: 6),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _Block(height: 11, radius: 4),
                        SizedBox(height: 6),
                        FractionallySizedBox(
                          alignment: Alignment.centerLeft,
                          widthFactor: .6,
                          child: _Block(height: 10, radius: 4),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  const _Block(width: 64, height: 28, radius: 6),
                ],
              ),
            ),
          ),
        );
    }
  }
}

class _Block extends StatelessWidget {
  const _Block({this.width, this.height, this.radius = 8});

  final double? width;
  final double? height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        // Opaque: only the shape matters, the shimmer shader paints the color.
        color: Colors.black,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

class _SlidingGradientTransform extends GradientTransform {
  const _SlidingGradientTransform(this.slide);

  final double slide;

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) {
    return Matrix4.translationValues(slide, 0, 0);
  }
}
