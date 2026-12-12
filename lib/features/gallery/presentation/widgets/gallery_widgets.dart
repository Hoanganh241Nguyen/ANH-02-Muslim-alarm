import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/tool_page.dart';

import '../../../../language/generated/app_localizations.dart';
import '../../data/gallery_models.dart';
import '../../../../core/widgets/app_icon.dart';

/// Gallery colours, following the app theme and skin (the pages sit on
/// the app background like the other tools).
class GalleryColors {
  const GalleryColors._({
    required this.dark,
    required this.surface,
    required this.tile,
    required this.shimmerHighlight,
    required this.text,
    required this.muted,
    required this.accent,
    required this.onAccent,
  });

  factory GalleryColors.of(BuildContext context) {
    final dark = AppColors.isDark(context);
    final accent = AppColors.adaptiveAccent(context);
    return GalleryColors._(
      dark: dark,
      surface: dark ? AppColors.darkCard : Colors.white,
      tile: dark
          ? Colors.white.withValues(alpha: .07)
          : Colors.white.withValues(alpha: .7),
      shimmerHighlight: dark
          ? Colors.white.withValues(alpha: .16)
          : Colors.white,
      text: AppColors.adaptiveText(context),
      muted: AppColors.adaptiveSecondaryText(context),
      accent: accent,
      onAccent: dark ? Colors.black : Colors.white,
    );
  }

  final bool dark;
  final Color surface;
  final Color tile;
  final Color shimmerHighlight;
  final Color text;
  final Color muted;
  final Color accent;
  final Color onAccent;

  SystemUiOverlayStyle get statusBar =>
      dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark;
}

/// The app background behind a gallery page.
class GalleryScaffold extends StatelessWidget {
  const GalleryScaffold({super.key, required this.appBar, required this.body});

  final PreferredSizeWidget appBar;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    final c = GalleryColors.of(context);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: c.statusBar,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const AppBackground(),
          Scaffold(
            backgroundColor: Colors.transparent,
            appBar: appBar,
            body: body,
          ),
        ],
      ),
    );
  }
}

/// Name of a category in the app language (the data's own name otherwise).
String galleryCategoryLabel(AppLocalizations l10n, GalleryCategory? c) {
  if (c == null) return l10n.galleryTabAll;
  return switch (c.id) {
    'ramadan' => l10n.galleryRamadan,
    'jumma' => l10n.galleryJumma,
    'hajj' => l10n.galleryHajj,
    'eid_al_adha' => l10n.galleryEidAdha,
    'eid_al_fitr' => l10n.galleryEidFitr,
    'quotes' => l10n.galleryQuotes,
    _ => c.name,
  };
}

/// A pulsing block shown while an image loads.
class GalleryShimmer extends StatefulWidget {
  const GalleryShimmer({super.key, this.borderRadius = 12});

  final double borderRadius;

  @override
  State<GalleryShimmer> createState() => _GalleryShimmerState();
}

class _GalleryShimmerState extends State<GalleryShimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: 1300),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = GalleryColors.of(context);
    final tile = colors.tile;
    final highlight = colors.shimmerHighlight;
    // Only the gradient changes per frame; its box is a repaint boundary so
    // the shimmer does not repaint the rest of the grid.
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final t = _c.value * 3 - 1; // sweep from left of the tile to right
          return DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              gradient: LinearGradient(
                begin: Alignment(t - 1, -0.3),
                end: Alignment(t + 1, 0.3),
                colors: [tile, highlight, tile],
              ),
            ),
            child: const SizedBox.expand(),
          );
        },
      ),
    );
  }
}

/// Decode width of every card thumbnail (grid, detail strip, placeholder):
/// one size, so a thumbnail is decoded once and shared from the image cache.
const int galleryThumbWidth = 330;

/// The provider [GalleryImage] shows for [url] at [cacheWidth], for
/// [precacheImage] (same cache key, so the widget finds it ready).
ImageProvider galleryImageProvider(String url, {int? cacheWidth}) {
  final asset = galleryAssetPath(url);
  return ResizeImage.resizeIfNeeded(
    cacheWidth,
    null,
    asset != null ? AssetImage(asset) : CachedNetworkImageProvider(url),
  );
}

/// A card image from the app's assets or the network (cached on disk),
/// with [placeholder] until it is ready and [error] if it fails.
class GalleryImage extends StatelessWidget {
  const GalleryImage({
    super.key,
    required this.url,
    required this.placeholder,
    required this.error,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.cacheWidth,
  });

  final String url;
  final BoxFit fit;
  final Alignment alignment;

  /// Decode width in pixels (thumbnails), null for full size.
  final int? cacheWidth;
  final WidgetBuilder placeholder;
  final WidgetBuilder error;

  @override
  Widget build(BuildContext context) {
    final asset = galleryAssetPath(url);
    if (asset != null) {
      return Image.asset(
        asset,
        fit: fit,
        alignment: alignment,
        cacheWidth: cacheWidth,
        gaplessPlayback: true,
        frameBuilder: (context, child, frame, sync) =>
            sync || frame != null ? child : placeholder(context),
        errorBuilder: (context, _, _) => error(context),
      );
    }
    return CachedNetworkImage(
      imageUrl: url,
      fit: fit,
      alignment: alignment,
      memCacheWidth: cacheWidth,
      fadeInDuration: const Duration(milliseconds: 180),
      placeholder: (context, _) => placeholder(context),
      errorWidget: (context, _, _) => error(context),
    );
  }
}

/// A square grid thumbnail.
class GalleryThumb extends StatelessWidget {
  const GalleryThumb({super.key, required this.card, required this.onTap});

  final GreetingCard card;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      image: true,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          fit: StackFit.expand,
          children: [
            GalleryImage(
              url: card.thumbnailUrl,
              cacheWidth: galleryThumbWidth,
              // Cards are 4:5 with the greeting at the top: keep it in view.
              alignment: Alignment.topCenter,
              placeholder: (_) => GalleryShimmer(),
              error: (_) => ColoredBox(
                color: GalleryColors.of(context).tile,
                child: AppIcon(
                  Icons.broken_image_outlined,
                  color: GalleryColors.of(context).muted,
                ),
              ),
            ),
            if (card.premium)
              const Positioned(top: 6, right: 6, child: GalleryDiamondBadge()),
            Material(
              type: MaterialType.transparency,
              child: InkWell(onTap: onTap),
            ),
          ],
        ),
      ),
    );
  }
}

/// Diamond on a premium card: a rich artwork that asks for one rewarded ad
/// before it is downloaded or shared.
class GalleryDiamondBadge extends StatelessWidget {
  const GalleryDiamondBadge({super.key, this.size = 24});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF8BE9FF), Color(0xFF3A7BFF), Color(0xFF8A4DFF)],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: .85)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF5AA8FF).withValues(alpha: .6),
            blurRadius: 8,
          ),
        ],
      ),
      child: AppIcon(
        Icons.diamond_rounded,
        color: Colors.white,
        size: size * .6,
      ),
    );
  }
}

/// Centered message with an optional action, scrollable so pull-to-refresh
/// still works on it.
class GalleryMessage extends StatelessWidget {
  const GalleryMessage({
    super.key,
    required this.icon,
    required this.text,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String text;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: box.maxHeight),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppIcon(
                    icon,
                    size: 52,
                    color: GalleryColors.of(context).muted,
                  ),
                  const SizedBox(height: 14),
                  Text(
                    text,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: GalleryColors.of(context).muted,
                      fontSize: 14.5,
                      height: 1.4,
                    ),
                  ),
                  if (actionLabel != null) ...[
                    const SizedBox(height: 18),
                    FilledButton.icon(
                      onPressed: onAction,
                      style: FilledButton.styleFrom(
                        backgroundColor: GalleryColors.of(context).accent,
                        foregroundColor: GalleryColors.of(context).onAccent,
                      ),
                      icon: const AppIcon(Icons.refresh_rounded),
                      label: Text(actionLabel!),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Short bar under the selected tab.
class ShortTabIndicator extends Decoration {
  const ShortTabIndicator({
    this.color = Colors.white,
    this.width = 18,
    this.height = 3,
  });

  final Color color;
  final double width;
  final double height;

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) => _Painter(this);
}

class _Painter extends BoxPainter {
  _Painter(this.d);

  final ShortTabIndicator d;

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration cfg) {
    final size = cfg.size;
    if (size == null) return;
    final rect = Rect.fromLTWH(
      offset.dx + (size.width - d.width) / 2,
      offset.dy + size.height - d.height - 4,
      d.width,
      d.height,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(d.height)),
      Paint()..color = d.color,
    );
  }
}
