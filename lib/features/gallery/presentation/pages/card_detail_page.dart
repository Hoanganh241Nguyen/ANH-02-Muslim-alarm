import 'dart:async';

import '../../../../core/ads/ad_policy.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../core/ads/ad_unit_ids.dart';
import '../../../../core/ads/ads_service.dart';

import '../../../../core/services/analytics_service.dart';
import '../../../../core/services/remote_config_service.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../data/gallery_media_service.dart';
import '../../data/gallery_models.dart';
import '../../data/gallery_unlocks.dart';
import '../gallery_feed.dart';
import '../widgets/gallery_widgets.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/base_app_bar.dart';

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

  /// Current page and zoom, as notifiers: a swipe or pinch rebuilds only
  /// the counter, pager physics, strip and buttons, not the whole page.
  final ValueNotifier<int> _page = ValueNotifier(0);
  final ValueNotifier<bool> _zoom = ValueNotifier(false);
  int get _index => _page.value;
  _Busy _busy = _Busy.none;
  double? _progress;

  /// The button whose rewarded ad is loading or showing.
  _Busy _adFor = _Busy.none;
  final GalleryUnlocks _unlocks = GalleryUnlocks.instance;

  GalleryFeed get feed => widget.feed;
  GreetingCard get _card => feed.items[_index];

  static const double _thumbW = 60;
  static const double _thumbGap = 8;

  @override
  void initState() {
    super.initState();
    unawaited(_unlocks.ensureLoaded());
    _locateInitial();
  }

  /// A premium card asks for one rewarded ad (once per card) before it is
  /// downloaded or shared. True when the action may go ahead: the card was
  /// open already, the ad was watched, or no ad could be loaded at all (the
  /// user is not left stuck, as with the offline translation).
  Future<bool> _ensureOpen(GreetingCard card, _Busy action) async {
    if (_unlocks.isOpen(card)) return true;
    final ads = AdsService.instance;
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    setState(() => _adFor = action);
    AnalyticsService().trackEvent(
      'gallery_premium_ad_tap',
      params: _params(card),
    );
    if (!ads.isRewardedReady(RewardedPlacement.gallery)) {
      final loaded = await ads.ensureRewarded(RewardedPlacement.gallery);
      if (!mounted) return false;
      if (!loaded) {
        setState(() => _adFor = _Busy.none);
        AnalyticsService().trackEvent(
          'gallery_premium_ad_unavailable',
          params: _params(card),
        );
        return true;
      }
    }
    final done = Completer<bool>();
    var earned = false;
    var closed = false;
    void finish() {
      if (!earned || !closed || done.isCompleted) return;
      done.complete(true);
    }

    final shown = await ads.showRewarded(
      RewardedPlacement.gallery,
      onRewarded: (_) {
        earned = true;
        finish();
      },
      onClosed: () {
        closed = true;
        finish();
        // The reward can arrive just after the close.
        Future.delayed(const Duration(seconds: 1), () {
          if (done.isCompleted) return;
          done.complete(false);
          _toast(messenger, l10n.galleryAdSkipped, Icons.info_outline_rounded);
        });
      },
    );
    if (!shown) {
      if (mounted) setState(() => _adFor = _Busy.none);
      _toast(messenger, l10n.skinAdNotReady, Icons.info_outline_rounded);
      return false;
    }
    final ok = await done.future;
    if (mounted) setState(() => _adFor = _Busy.none);
    if (ok) {
      await _unlocks.unlock(card);
      AnalyticsService().trackEvent(
        'gallery_premium_unlocked',
        params: _params(card),
      );
    }
    return ok;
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
      _page.value = i < 0 ? 0 : i;
      _pager = PageController(initialPage: _index);
    });
    if (feed.items.isNotEmpty) _trackView();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _centerStrip(false);
      _precacheAround(_index);
    });
  }

  @override
  void dispose() {
    _pager?.dispose();
    _strip.dispose();
    _page.dispose();
    _zoom.dispose();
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

  void _trackView() {
    AnalyticsService().trackEvent('gallery_card_view', params: _params(_card));
    // Every Nth card viewed in this session: leaving the gallery may show
    // the interstitial.
    _viewsThisSession++;
    if (_viewsThisSession % RemoteConfigService.interGalleryBrowseEveryN == 0) {
      AdsService.instance.noteBreak(InterBreak.galleryBrowse);
    }
  }

  /// Cards viewed since the app started (any visit to the gallery).
  static int _viewsThisSession = 0;

  void _onPage(int i) {
    _page.value = i;
    _zoom.value = false;
    _trackView();
    _centerStrip(true);
    _precacheAround(i);
    if (i >= feed.items.length - 3) feed.loadMore();
  }

  /// Starts decoding the cards on either side of [i], so a swipe lands on a
  /// ready image instead of decoding it mid-animation.
  void _precacheAround(int i) {
    if (!mounted) return;
    final width = _ZoomableCard.decodeWidth(context);
    for (final j in [i + 1, i - 1]) {
      if (j < 0 || j >= feed.items.length) continue;
      precacheImage(
        galleryImageProvider(feed.items[j].imageUrl, cacheWidth: width),
        context,
        onError: (_, _) {},
      );
    }
  }

  Future<void> _download() async {
    if (_busy != _Busy.none || _adFor != _Busy.none) return;
    final card = _card;
    if (!await _ensureOpen(card, _Busy.download) || !mounted) return;
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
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
        AdsService.instance.noteBreak(InterBreak.gallerySave);
      case GallerySaveResult.denied:
        await _showSettingsHint(l10n);
      case GallerySaveResult.failed:
        _toast(messenger, l10n.gallerySaveFailed, Icons.error_outline_rounded);
    }
  }

  Future<void> _share() async {
    if (_busy != _Busy.none || _adFor != _Busy.none) return;
    final card = _card;
    if (!await _ensureOpen(card, _Busy.share) || !mounted) return;
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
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
      AdsService.instance.noteBreak(InterBreak.gallerySave);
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
              AppIcon(icon, color: GalleryColors.of(context).accent, size: 20),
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
        leadingWidth: AppBackButton.barWidth,
        leading: AppBackButton(color: colors.text),
        title: ListenableBuilder(
          listenable: Listenable.merge([feed, _page]),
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
                    listenable: Listenable.merge([feed, _zoom]),
                    builder: (context, _) => PageView.builder(
                      controller: _pager,
                      // Builds the next page before it slides in.
                      allowImplicitScrolling: true,
                      physics: _zoom.value
                          ? const NeverScrollableScrollPhysics()
                          : const PageScrollPhysics(),
                      itemCount: feed.items.length,
                      onPageChanged: _onPage,
                      itemBuilder: (_, i) => _ZoomableCard(
                        card: feed.items[i],
                        onZoomChanged: (z) => _zoom.value = z,
                      ),
                    ),
                  ),
          ),
          if (_pager != null)
            SizedBox(
              height: _thumbW * 1.25 + 8,
              child: ListenableBuilder(
                listenable: Listenable.merge([feed, _page]),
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
            child: ListenableBuilder(
              listenable: Listenable.merge([_unlocks, feed, _page]),
              builder: (context, _) {
                final locked = feed.items.isNotEmpty && _unlocks.needsAd(_card);
                final idle = _busy == _Busy.none && _adFor == _Busy.none;
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (locked) ...[
                      _PremiumHint(text: l10n.galleryPremiumHint),
                      const SizedBox(height: 10),
                    ],
                    Row(
                      children: [
                        Expanded(
                          child: _ActionButton(
                            icon: locked
                                ? Icons.smart_display_rounded
                                : Icons.download_rounded,
                            label: _busy == _Busy.download
                                ? _progressLabel(l10n)
                                : l10n.galleryDownload,
                            busy:
                                _busy == _Busy.download ||
                                _adFor == _Busy.download,
                            progress: _busy == _Busy.download
                                ? _progress
                                : null,
                            filled: true,
                            onPressed: idle ? _download : null,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _ActionButton(
                            icon: locked
                                ? Icons.smart_display_rounded
                                : Icons.share_rounded,
                            label: _busy == _Busy.share
                                ? _progressLabel(l10n)
                                : l10n.galleryShare,
                            busy: _busy == _Busy.share || _adFor == _Busy.share,
                            progress: _busy == _Busy.share ? _progress : null,
                            filled: false,
                            onPressed: idle ? _share : null,
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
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

  /// Decode width of the full image: twice the screen in pixels, room for
  /// zoom, while a larger original is not decoded at full size (a smaller
  /// one is never scaled up).
  static int decodeWidth(BuildContext context) =>
      (MediaQuery.sizeOf(context).width *
              MediaQuery.devicePixelRatioOf(context) *
              2)
          .round();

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
              child: Stack(
                children: [
                  GalleryImage(
                    url: card.imageUrl,
                    fit: BoxFit.contain,
                    cacheWidth: _ZoomableCard.decodeWidth(context),
                    // The grid's thumbnail is cached already: show it until the
                    // original arrives.
                    placeholder: (_) => Stack(
                      alignment: Alignment.center,
                      children: [
                        GalleryImage(
                          url: card.thumbnailUrl,
                          fit: BoxFit.contain,
                          cacheWidth: galleryThumbWidth,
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
                        child: AppIcon(
                          Icons.broken_image_outlined,
                          color: GalleryColors.of(context).muted,
                          size: 40,
                        ),
                      ),
                    ),
                  ),
                  if (card.premium)
                    const Positioned(
                      top: 10,
                      right: 10,
                      child: GalleryDiamondBadge(size: 32),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// "Premium artwork · watch a short ad to download or share" above the
/// buttons of a card that still asks for one.
class _PremiumHint extends StatelessWidget {
  const _PremiumHint({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = GalleryColors.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color(0xFF3A7BFF).withValues(alpha: .14),
        border: Border.all(
          color: const Color(0xFF5AA8FF).withValues(alpha: .5),
        ),
      ),
      child: Row(
        children: [
          const GalleryDiamondBadge(size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: colors.text,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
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
          AppIcon(icon, size: 21),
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
            child: Stack(
              fit: StackFit.expand,
              children: [
                GalleryImage(
                  url: card.thumbnailUrl,
                  // Same size as the grid: reuses its decoded image.
                  cacheWidth: galleryThumbWidth,
                  alignment: Alignment.topCenter,
                  placeholder: (_) => const GalleryShimmer(borderRadius: 7),
                  error: (_) => ColoredBox(color: colors.tile),
                ),
                if (card.premium)
                  const Positioned(
                    top: 3,
                    right: 3,
                    child: GalleryDiamondBadge(size: 16),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
