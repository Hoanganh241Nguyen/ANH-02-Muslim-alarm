import 'dart:collection';

import 'package:flutter/foundation.dart';

import '../data/gallery_models.dart';
import '../data/gallery_repository.dart';

/// The cards of one tab, loaded a page at a time. Shared by the grid and
/// the detail pager, so swiping in the detail sees (and loads) the same list.
class GalleryFeed extends ChangeNotifier {
  GalleryFeed(
    this._repository, {
    this.categoryId,
    this.pageSize = GalleryQuery.defaultPageSize,
  });

  final GalleryRepository _repository;

  /// Null for "All".
  final String? categoryId;
  final int pageSize;

  final List<GreetingCard> _items = [];
  // A read-only view, not a copy: the grid, pager and strip read it per item.
  late final List<GreetingCard> items = UnmodifiableListView(_items);

  int _page = 0;
  bool _hasMore = true;
  bool _loading = false;
  bool _loadingMore = false;
  Object? _error;
  bool _disposed = false;

  /// Bumped on refresh, so a page that comes back from before it is dropped.
  int _generation = 0;

  bool get hasMore => _hasMore;

  /// First page on its way (the grid shows the shimmer).
  bool get loading => _loading;
  bool get loadingMore => _loadingMore;

  /// The last load failed (first page: full error view; later: footer).
  Object? get error => _error;
  bool get isEmpty => !_loading && _error == null && _items.isEmpty;

  /// First page, unless it is already loaded or loading.
  Future<void> ensureLoaded() async {
    if (_items.isNotEmpty || _loading) return;
    await _loadFirst();
  }

  /// Pull-to-refresh / retry: starts over from page 1.
  Future<void> refresh() => _loadFirst();

  Future<void> _loadFirst() async {
    final gen = ++_generation;
    _loading = _items.isEmpty;
    _loadingMore = false;
    _error = null;
    _notify();
    try {
      final page = await _repository.getCards(
        categoryId: categoryId,
        page: 1,
        pageSize: pageSize,
      );
      if (gen != _generation) return;
      _items
        ..clear()
        ..addAll(page.items);
      _page = 1;
      _hasMore = page.hasMore;
    } catch (e) {
      if (gen != _generation) return;
      _error = e;
    }
    _loading = false;
    _notify();
  }

  /// Next page, when there is one and nothing else is loading.
  Future<void> loadMore() async {
    if (!_hasMore || _loading || _loadingMore || _items.isEmpty) return;
    final gen = _generation;
    _loadingMore = true;
    _error = null;
    _notify();
    try {
      final page = await _repository.getCards(
        categoryId: categoryId,
        page: _page + 1,
        pageSize: pageSize,
      );
      if (gen != _generation) return;
      _items.addAll(page.items);
      _page++;
      _hasMore = page.hasMore;
    } catch (e) {
      if (gen != _generation) return;
      _error = e;
    }
    _loadingMore = false;
    _notify();
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
