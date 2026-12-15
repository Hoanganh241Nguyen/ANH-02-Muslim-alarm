import 'package:flutter/material.dart';

import '../../../../language/generated/app_localizations.dart';
import '../../data/gallery_models.dart';
import '../../data/gallery_repository.dart';
import '../gallery_feed.dart';
import '../widgets/gallery_widgets.dart';
import 'card_detail_page.dart';
import '../../../../core/offline/offline_gate.dart';
import '../../../../core/offline/offline_guard.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/base_app_bar.dart';
import '../../../../core/widgets/scroll_fade.dart';

/// Islamic Gallery: greeting cards by occasion, in a 3-column grid with a
/// tab per category ("All" first).
class GalleryPage extends StatefulWidget {
  GalleryPage({super.key, GalleryRepository? repository})
    : repository = repository ?? MockGalleryRepository();

  final GalleryRepository repository;

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage>
    with TickerProviderStateMixin {
  List<GalleryCategory>? _categories;
  Object? _error;
  TabController? _tabs;

  /// One feed per tab ("All" under null), kept while the page is open so
  /// switching tabs does not reload.
  final Map<String?, GalleryFeed> _feeds = {};

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    setState(() => _error = null);
    try {
      final list = await widget.repository.getCategories();
      if (!mounted) return;
      _tabs?.dispose();
      _tabs = TabController(length: list.length + 1, vsync: this);
      setState(() => _categories = list);
    } catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  GalleryFeed _feedFor(String? categoryId) => _feeds.putIfAbsent(
    categoryId,
    () => GalleryFeed(widget.repository, categoryId: categoryId),
  );

  @override
  void dispose() {
    _tabs?.dispose();
    for (final f in _feeds.values) {
      f.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      OfflineGuard(feature: OfflineFeature.gallery, builder: _buildPage);

  Widget _buildPage(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final categories = _categories;
    final tabs = <GalleryCategory?>[null, ...?categories];

    final colors = GalleryColors.of(context);
    return GalleryScaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        foregroundColor: colors.text,
        centerTitle: true,
        systemOverlayStyle: colors.statusBar,
        leadingWidth: AppBackButton.barWidth,
        leading: AppBackButton(color: colors.text),
        title: Text(
          l10n.galleryTitle,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 18,
            color: colors.text,
          ),
        ),
        bottom: categories == null
            ? null
            : TabBar(
                controller: _tabs,
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                dividerColor: Colors.transparent,
                indicator: ShortTabIndicator(color: colors.accent),
                labelColor: GalleryColors.of(context).text,
                unselectedLabelColor: GalleryColors.of(context).muted,
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                ),
                overlayColor: WidgetStateProperty.all(Colors.transparent),
                padding: const EdgeInsets.symmetric(horizontal: 4),
                tabs: [
                  for (final c in tabs)
                    Tab(text: galleryCategoryLabel(l10n, c)),
                ],
              ),
      ),
      body: categories == null
          ? (_error != null
                ? GalleryMessage(
                    icon: Icons.wifi_off_rounded,
                    text: l10n.galleryLoadError,
                    actionLabel: l10n.retry,
                    onAction: _loadCategories,
                  )
                : const _GridSkeleton())
          : TabBarView(
              controller: _tabs,
              children: [
                for (final c in tabs)
                  _GalleryGrid(
                    feedFor: _feedFor,
                    categoryName: (id) => galleryCategoryLabel(
                      l10n,
                      categories.where((c) => c.id == id).firstOrNull,
                    ),
                    key: PageStorageKey('gallery_${c?.id ?? 'all'}'),
                    feed: _feedFor(c?.id),
                  ),
              ],
            ),
    );
  }
}

class _GalleryGrid extends StatefulWidget {
  const _GalleryGrid({
    super.key,
    required this.feed,
    required this.feedFor,
    required this.categoryName,
  });

  final GalleryFeed feed;

  /// The shared feed of a category: the detail pages through the opened
  /// card's own category, even when it was opened from "All".
  final GalleryFeed Function(String? categoryId) feedFor;
  final String Function(String categoryId) categoryName;

  @override
  State<_GalleryGrid> createState() => _GalleryGridState();
}

class _GalleryGridState extends State<_GalleryGrid>
    with AutomaticKeepAliveClientMixin {
  GalleryFeed get feed => widget.feed;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    feed.ensureLoaded();
  }

  bool _onScroll(ScrollNotification n) {
    if (n.metrics.axis == Axis.vertical &&
        n.metrics.extentAfter < 600 &&
        feed.error == null) {
      feed.loadMore();
    }
    return false;
  }

  void _open(int index) {
    final card = feed.items[index];
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CardDetailPage(
          feed: widget.feedFor(card.categoryId),
          initialCard: card,
          title: widget.categoryName(card.categoryId),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l10n = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: feed,
      builder: (context, _) {
        if (feed.loading && feed.items.isEmpty) return const _GridSkeleton();
        final Widget body;
        if (feed.items.isEmpty && feed.error != null) {
          body = GalleryMessage(
            icon: Icons.wifi_off_rounded,
            text: l10n.galleryLoadError,
            actionLabel: l10n.retry,
            onAction: feed.refresh,
          );
        } else if (feed.items.isEmpty) {
          body = GalleryMessage(
            icon: Icons.photo_library_outlined,
            text: l10n.galleryEmpty,
          );
        } else {
          body = NotificationListener<ScrollNotification>(
            onNotification: _onScroll,
            child: ScrollFade(
              child: CustomScrollView(
                key: PageStorageKey('grid_${feed.categoryId ?? 'all'}'),
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                    sliver: SliverGrid.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            mainAxisSpacing: 8,
                            crossAxisSpacing: 8,
                          ),
                      itemCount: feed.items.length,
                      itemBuilder: (context, i) => GalleryThumb(
                        card: feed.items[i],
                        onTap: () => _open(i),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(child: _footer(l10n)),
                  SliverPadding(
                    padding: EdgeInsets.only(
                      bottom: MediaQuery.paddingOf(context).bottom,
                    ),
                  ),
                ],
              ),
            ),
          );
        }
        return RefreshIndicator(
          color: GalleryColors.of(context).accent,
          backgroundColor: GalleryColors.of(context).surface,
          onRefresh: feed.refresh,
          child: body,
        );
      },
    );
  }

  Widget _footer(AppLocalizations l10n) {
    if (feed.loadingMore) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: Center(
          child: SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
              strokeWidth: 2.4,
              color: GalleryColors.of(context).accent,
            ),
          ),
        ),
      );
    }
    if (feed.error != null) {
      return Center(
        child: TextButton.icon(
          onPressed: feed.loadMore,
          icon: AppIcon(
            Icons.refresh_rounded,
            color: GalleryColors.of(context).accent,
          ),
          label: Text(
            l10n.retry,
            style: TextStyle(color: GalleryColors.of(context).accent),
          ),
        ),
      );
    }
    return const SizedBox(height: 8);
  }
}

/// Shimmering placeholder grid while the first page loads.
class _GridSkeleton extends StatelessWidget {
  const _GridSkeleton();

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
      ),
      itemCount: 18,
      itemBuilder: (_, _) => GalleryShimmer(),
    );
  }
}
