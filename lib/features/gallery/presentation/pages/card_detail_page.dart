import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../core/services/analytics_service.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../data/gallery_media_service.dart';
import '../../data/gallery_models.dart';
import '../gallery_feed.dart';
import '../widgets/gallery_widgets.dart';

/// One card large, pinch to zoom; the other cards of its category in a strip
/// below, reached by swiping the card or tapping the strip. Download to
/// Photos or share it.
class CardDetailPage extends StatefulWidget {
  CardDetailPage({
    super.key,
    required this.feed,
    required this.initialCard,
    this.title,
    GalleryMediaService? media,
  }) : media = media ?? GalleryMediaService();

  /// The cards of [initialCard]'s category (loaded as far as needed).
  final GalleryFeed feed;
  final GreetingCard initialCard;

  /// Category name shown above the counter.
  final String? title;
  final GalleryMediaService media;

  @override
  State<CardDetailPage> createState() => _CardDetailPageState();
}

enum _Busy { none, download, share }

class _CardDetailPageState extends State<CardDetailPage> {
  PageController? _pager;
  final ScrollController _strip = ScrollController();
  int _index = 0;
  bool _zoomed = false;
  _Busy _busy = _Busy.none;
  double? _progress;

  GalleryFeed get feed => widget.feed;
  GreetingCard get _card => feed.items[_index];

  static const double _thumbW = 60;
  static const double _thumbGap = 8;

  @override
  void initState() {
    super.initState();
    _locateInitial();
  }

  /// Loads the category until the opened card is in it, then shows it.
  Future<void> _locateInitial() async {
    int find() => feed.items.indexWhere((c) => c.id == widget.initialCard.id);
    await feed.ensureLoaded();
    var i = find();
    while (i < 0 && feed.hasMore && feed.error == null && mounted) {
      await feed.loadMore();
      i = find();
    }
    if (!mounted) return;
    setState(() {
      _index = i < 0 ? 0 : i;
      _pager = PageController(initialPage: _index);
    });
    if (feed.items.isNotEmpty) _trackView();
    WidgetsBinding.instance.addPostFrameCallback((_) => _centerStrip(false));
  }

  @override
  void dispose() {
    _pager?.dispose();
    _strip.dispose();
    super.dispose();
  }

  /// Keeps the current thumbnail in the middle of the strip.
  void _centerStrip(bool animate) {
    if (!_strip.hasClients) return;
    final pos = _strip.position;
    final target =
        (_index * (_thumbW + _thumbGap) - (pos.viewportDimension - _thumbW) / 2)
            .clamp(0.0, pos.maxScrollExtent);
    if (animate) {
      _strip.animateTo(
        target,
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOut,
      );
    } else {
      _strip.jumpTo(target);
    }
  }

  void _select(int i) {
    final pager = _pager;
    if (pager == null || i == _index) return;
    if ((i - _index).abs() > 2) {
      pager.jumpToPage(i);
    } else {
      pager.animateToPage(
        i,
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOut,
      );
    }
  }

  Map<String, Object> _params(GreetingCard c) => {
    'card_id': c.id,
    'category': c.categoryId,
  };

  void _trackView() => AnalyticsService().trackEvent(
    'gallery_card_view',
    params: _params(_card),
  );

  void _onPage(int i) {
    setState(() {
      _index = i;
      _zoomed = false;
    });
    _trackView();
    _centerStrip(true);
    if (i >= feed.items.length - 3) feed.loadMore();
  }

  Future<void> _download() async {
    if (_busy != _Busy.none) return;
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final card = _card;
    setState(() {
      _busy = _Busy.download;
      _progress = null;
    });
    final result = await widget.media.saveToPhotos(
      card,
      onProgress: (p) {
        if (mounted) setState(() => _progress = p);
      },
    );
    if (!mounted) return;
    setState(() => _busy = _Busy.none);
    switch (result) {
      case GallerySaveResult.saved:
        AnalyticsService().trackEvent(
          'gallery_card_download',
          params: _params(card),
        );
        _toast(messenger, l10n.gallerySaved, Icons.check_circle_rounded);
      case GallerySaveResult.denied:
        await _showSettingsHint(l10n);
      case GallerySaveResult.failed:
        _toast(messenger, l10n.gallerySaveFailed, Icons.error_outline_rounded);
    }
  }

  Future<void> _share() async {
    if (_busy != _Busy.none) return;
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final card = _card;
    setState(() {
      _busy = _Busy.share;
      _progress = null;
    });
    try {
      await widget.media.share(
        card,
        text: l10n.galleryShareText(GalleryMediaService.album),
        onProgress: (p) {
          if (mounted) setState(() => _progress = p);
        },
      );
      AnalyticsService().trackEvent(
        'gallery_card_share',
        params: _params(card),
      );
    } catch (_) {
      _toast(messenger, l10n.galleryShareFailed, Icons.error_outline_rounded);
    } finally {
      if (mounted) setState(() => _busy = _Busy.none);
    }
  }

  void _toast(ScaffoldMessengerState m, String text, IconData icon) {
    m
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          // Above the Download / Share buttons, not over them.
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 84),
          backgroundColor: GalleryColors.of(context).surface,
          content: Row(
            children: [
              Icon(icon, color: GalleryColors.of(context).accent, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  text,
                  style: TextStyle(color: GalleryColors.of(context).text),
                ),
              ),
            ],
          ),
        ),
      );
  }

  Future<void> _showSettingsHint(AppLocalizations l10n) async {
    final open = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.galleryPermissionTitle),
        content: Text(l10n.galleryPermissionBody(GalleryMediaService.album)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(MaterialLocalizations.of(ctx).cancelButtonLabel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.galleryOpenSettings),
          ),
        ],
      ),
    );
    if (open == true) await Geolocator.openAppSettings();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = GalleryColors.of(context);
    return GalleryScaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        foregroundColor: colors.text,
        systemOverlayStyle: colors.statusBar,
        centerTitle: true,
        leading: IconButton(
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: ListenableBuilder(
          listenable: feed,
          builder: (_, _) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.title != null)
                Text(
                  widget.title!,
                  style: TextStyle(
                    color: colors.text,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              if (_pager != null && feed.items.isNotEmpty)
                Text(
                  '${_index + 1} / ${feed.items.length}'
                  '${feed.hasMore ? '+' : ''}',
                  style: TextStyle(
                    color: colors.muted,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: _pager == null
                ? Center(child: CircularProgressIndicator(color: colors.accent))
                : ListenableBuilder(
                    listenable: feed,
                    builder: (context, _) => PageView.builder(
                      controller: _pager,
                      physics: _zoomed
                          ? const NeverScrollableScrollPhysics()
                          : const PageScrollPhysics(),
                      itemCount: feed.items.length,
                      onPageChanged: _onPage,
                      itemBuilder: (_, i) => _ZoomableCard(
                        card: feed.items[i],
                        onZoomChanged: (z) {
                          if (z != _zoomed) setState(() => _zoomed = z);
                        },
                      ),
                    ),
                  ),
          ),
          if (_pager != null)
            SizedBox(
              height: _thumbW * 1.25 + 8,
              child: ListenableBuilder(
                listenable: feed,
                builder: (context, _) =>
                    NotificationListener<ScrollNotification>(
                      onNotification: (n) {
                        if (n.metrics.extentAfter < 200) feed.loadMore();
                        return false;
                      },
                      child: ListView.separated(
                        controller: _strip,
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        itemCount: feed.items.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(width: _thumbGap),
                        itemBuilder: (context, i) => _StripThumb(
                          card: feed.items[i],
                          selected: i == _index,
                          onTap: () => _select(i),
                        ),
                      ),
                    ),
              ),
            ),
          SafeArea(
            top: false,
            minimum: const EdgeInsets.fromLTRB(16, 10, 16, 16),
            child: Row(
              children: [
                Expanded(
                  child: _ActionButton(
                    icon: Icons.download_rounded,
                    label: _busy == _Busy.download
                        ? _progressLabel(l10n)
                        : l10n.galleryDownload,
                    busy: _busy == _Busy.download,
                    progress: _busy == _Busy.download ? _progress : null,
                    filled: true,
                    onPressed: _busy == _Busy.none ? _download : null,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _ActionButton(
                    icon: Icons.share_rounded,
                    label: _busy == _Busy.share
                        ? _progressLabel(l10n)
                        : l10n.galleryShare,
                    busy: _busy == _Busy.share,
                    progress: _busy == _Busy.share ? _progress : null,
                    filled: false,
                    onPressed: _busy == _Busy.none ? _share : null,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _progressLabel(AppLocalizations l10n) {
    final p = _progress;
    if (p == null) return l10n.galleryPreparing;
    return l10n.galleryDownloading((p * 100).clamp(0, 100).round());
  }
}

/// The full image, fitted, with pinch-zoom and double-tap to zoom.
class _ZoomableCard extends StatefulWidget {
  const _ZoomableCard({required this.card, required this.onZoomChanged});

  final GreetingCard card;
  final ValueChanged<bool> onZoomChanged;

  @override
  State<_ZoomableCard> createState() => _ZoomableCardState();
}

class _ZoomableCardState extends State<_ZoomableCard>
    with SingleTickerProviderStateMixin {
  final TransformationController _t = TransformationController();
  late final AnimationController _anim = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 220),
  );
  Animation<Matrix4>? _zoomAnim;
  TapDownDetails? _doubleTapAt;

  @override
  void initState() {
    super.initState();
    _anim.addListener(() {
      final a = _zoomAnim;
      if (a != null) _t.value = a.value;
    });
    _t.addListener(_reportZoom);
  }

  bool _lastZoomed = false;

  void _reportZoom() {
    final zoomed = _t.value.getMaxScaleOnAxis() > 1.01;
    if (zoomed != _lastZoomed) {
      _lastZoomed = zoomed;
      widget.onZoomChanged(zoomed);
    }
  }

  void _toggleZoom() {
    final zoomed = _t.value.getMaxScaleOnAxis() > 1.01;
    final Matrix4 end;
    if (zoomed) {
      end = Matrix4.identity();
    } else {
      final p = _doubleTapAt?.localPosition ?? Offset.zero;
      const s = 2.5;
      end = Matrix4.identity()
        ..translateByDouble(-p.dx * (s - 1), -p.dy * (s - 1), 0, 1)
        ..scaleByDouble(s, s, 1, 1);
    }
    _zoomAnim = Matrix4Tween(
      begin: _t.value,
      end: end,
    ).animate(CurvedAnimation(parent: _anim, curve: Curves.easeOut));
    _anim.forward(from: 0);
  }

  @override
  void dispose() {
    _anim.dispose();
    _t.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final card = widget.card;
    return GestureDetector(
      onDoubleTapDown: (d) => _doubleTapAt = d,
      onDoubleTap: _toggleZoom,
      child: InteractiveViewer(
        transformationController: _t,
        minScale: 1,
        maxScale: 5,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: GalleryImage(
                url: card.imageUrl,
                fit: BoxFit.contain,
                // The grid's thumbnail is cached already: show it until the
                // original arrives.
                placeholder: (_) => Stack(
                  alignment: Alignment.center,
                  children: [
                    GalleryImage(
                      url: card.thumbnailUrl,
                      fit: BoxFit.contain,
                      cacheWidth: 360,
                      placeholder: (_) => AspectRatio(
                        aspectRatio: 1,
                        child: GalleryShimmer(borderRadius: 14),
                      ),
                      error: (_) => SizedBox.shrink(),
                    ),
                    SizedBox(
                      width: 28,
                      height: 28,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.4,
                        color: GalleryColors.of(context).accent,
                      ),
                    ),
                  ],
                ),
                error: (_) => AspectRatio(
                  aspectRatio: 1,
                  child: ColoredBox(
                    color: GalleryColors.of(context).tile,
                    child: Icon(
                      Icons.broken_image_outlined,
                      color: GalleryColors.of(context).muted,
                      size: 40,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.busy,
    required this.progress,
    required this.filled,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final bool busy;
  final double? progress;
  final bool filled;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final fg = filled
        ? GalleryColors.of(context).onAccent
        : GalleryColors.of(context).text;
    final child = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (busy)
          SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2.2,
              value: progress,
              color: fg,
            ),
          )
        else
          Icon(icon, size: 21),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
          ),
        ),
      ],
    );
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    );
    const size = Size.fromHeight(54);
    if (filled) {
      return FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          minimumSize: size,
          shape: shape,
          backgroundColor: GalleryColors.of(context).accent,
          foregroundColor: fg,
          // Keep the busy button readable while it is disabled.
          disabledBackgroundColor: GalleryColors.of(
            context,
          ).accent.withValues(alpha: busy ? .85 : .35),
          disabledForegroundColor: fg.withValues(alpha: busy ? 1 : .5),
        ),
        child: child,
      );
    }
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        minimumSize: size,
        shape: shape,
        foregroundColor: fg,
        disabledForegroundColor: fg.withValues(alpha: busy ? 1 : .4),
        side: BorderSide(
          color: GalleryColors.of(context).text.withValues(alpha: .28),
        ),
      ),
      child: child,
    );
  }
}

/// One card in the strip under the big card.
class _StripThumb extends StatelessWidget {
  const _StripThumb({
    required this.card,
    required this.selected,
    required this.onTap,
  });

  final GreetingCard card;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = GalleryColors.of(context);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: _CardDetailPageState._thumbW,
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? colors.accent : Colors.transparent,
            width: 2,
          ),
        ),
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 200),
          opacity: selected ? 1 : .55,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(7),
            child: GalleryImage(
              url: card.thumbnailUrl,
              cacheWidth: 180,
              alignment: Alignment.topCenter,
              placeholder: (_) => const GalleryShimmer(borderRadius: 7),
              error: (_) => ColoredBox(color: colors.tile),
            ),
          ),
        ),
      ),
    );
  }
}
