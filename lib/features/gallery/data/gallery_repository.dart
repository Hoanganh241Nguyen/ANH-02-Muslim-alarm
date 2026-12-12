import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart' show rootBundle;

import 'gallery_models.dart';

/// Where the gallery gets its categories and cards. The screens only know
/// this interface: moving from the bundled mock to the server means passing
/// [ApiGalleryRepository] instead of [MockGalleryRepository].
abstract class GalleryRepository {
  /// Categories in display order.
  Future<List<GalleryCategory>> getCategories();

  /// Page [page] (from 1) of the cards of [categoryId], newest first;
  /// every category when [categoryId] is null (the "All" tab).
  Future<CardsPage> getCards({
    String? categoryId,
    int page = 1,
    int pageSize = GalleryQuery.defaultPageSize,
  });
}

/// Filtering and paging shared by the mock and tests.
abstract final class GalleryQuery {
  static const int defaultPageSize = 20;

  /// Cards of [categoryId] (all of them for null), newest first.
  static List<GreetingCard> filterByCategory(
    Iterable<GreetingCard> cards,
    String? categoryId,
  ) {
    final list = [
      for (final c in cards)
        if (categoryId == null || c.categoryId == categoryId) c,
    ]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return list;
  }

  /// Spreads the premium (diamond) cards through [cards] instead of letting
  /// them bunch up: one in the middle of the first row, so the best artwork
  /// shows at once next to free cards, then about one in every six, moving
  /// across the three columns and never two side by side. Each group keeps
  /// its own order; whatever is left of either goes at the end.
  static List<GreetingCard> interleavePremium(List<GreetingCard> cards) {
    final premium = [
      for (final c in cards)
        if (c.premium) c,
    ];
    if (premium.isEmpty || premium.length == cards.length) return cards;
    final free = [
      for (final c in cards)
        if (!c.premium) c,
    ];
    // 1, 8, 12, 19, 26, 30, ...: columns 1, 2, 0, 1, 2, 0 of a 3-wide grid.
    const offsets = [0, 1, -1];
    final slots = <int>{
      for (var k = 0; k < premium.length; k++) 1 + 6 * k + offsets[k % 3],
    };
    final out = <GreetingCard>[];
    var p = 0, f = 0;
    while (p < premium.length || f < free.length) {
      final wantPremium = slots.contains(out.length);
      if ((wantPremium && p < premium.length) || f >= free.length) {
        out.add(premium[p++]);
      } else {
        out.add(free[f++]);
      }
    }
    return out;
  }

  /// Page [page] (from 1) of [cards].
  static CardsPage paginate(
    List<GreetingCard> cards, {
    required int page,
    required int pageSize,
  }) {
    if (page < 1 || pageSize < 1) {
      return const CardsPage(items: [], hasMore: false);
    }
    final start = (page - 1) * pageSize;
    if (start >= cards.length) {
      return const CardsPage(items: [], hasMore: false);
    }
    final end = (start + pageSize).clamp(0, cards.length);
    return CardsPage(
      items: List.unmodifiable(cards.sublist(start, end)),
      hasMore: end < cards.length,
    );
  }
}

/// Reads `assets/json/gallery_mock.json` (placeholder images) and answers
/// like the server would.
class MockGalleryRepository implements GalleryRepository {
  MockGalleryRepository({
    Future<String> Function()? loadJson,
    this.latency = Duration.zero,
  }) : _loadJson =
           loadJson ??
           (() => rootBundle.loadString('assets/json/gallery_mock.json'));

  final Future<String> Function() _loadJson;

  /// Simulated network delay (tests); none in the app, where the cards are
  /// bundled and should show at once.
  final Duration latency;

  Future<({List<GalleryCategory> categories, List<GreetingCard> cards})>? _data;

  Future<({List<GalleryCategory> categories, List<GreetingCard> cards})>
  _load() => _data ??= () async {
    final json = jsonDecode(await _loadJson()) as Map<String, dynamic>;
    final categories = [
      for (final c in (json['categories'] as List? ?? const []))
        GalleryCategory.fromJson(c as Map<String, dynamic>),
    ]..sort((a, b) => a.order.compareTo(b.order));
    final cards = [
      for (final c in (json['cards'] as List? ?? const []))
        GreetingCard.fromJson(c as Map<String, dynamic>),
    ];
    return (categories: categories, cards: cards);
  }();

  Future<void> _delay() =>
      latency == Duration.zero ? Future.value() : Future.delayed(latency);

  @override
  Future<List<GalleryCategory>> getCategories() async {
    await _delay();
    try {
      return (await _load()).categories;
    } catch (_) {
      _data = null; // a failed read is retried next time
      rethrow;
    }
  }

  @override
  Future<CardsPage> getCards({
    String? categoryId,
    int page = 1,
    int pageSize = GalleryQuery.defaultPageSize,
  }) async {
    await _delay();
    final List<GreetingCard> cards;
    try {
      cards = (await _load()).cards;
    } catch (_) {
      _data = null;
      rethrow;
    }
    return GalleryQuery.paginate(
      GalleryQuery.interleavePremium(
        GalleryQuery.filterByCategory(cards, categoryId),
      ),
      page: page,
      pageSize: pageSize,
    );
  }
}

/// The server version:
///   GET {baseUrl}/categories            -> [{id, name, order}]
///   GET {baseUrl}/cards?category=&page=&pageSize=
///                                       -> {items: [...], hasMore: bool}
/// (`category` is left out for "All").
class ApiGalleryRepository implements GalleryRepository {
  ApiGalleryRepository({required String baseUrl, Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: baseUrl,
              connectTimeout: const Duration(seconds: 15),
              receiveTimeout: const Duration(seconds: 20),
            ),
          );

  final Dio _dio;

  @override
  Future<List<GalleryCategory>> getCategories() async {
    final res = await _dio.get<List<dynamic>>('/categories');
    return [
      for (final c in res.data ?? const [])
        GalleryCategory.fromJson(c as Map<String, dynamic>),
    ]..sort((a, b) => a.order.compareTo(b.order));
  }

  @override
  Future<CardsPage> getCards({
    String? categoryId,
    int page = 1,
    int pageSize = GalleryQuery.defaultPageSize,
  }) async {
    final res = await _dio.get<Map<String, dynamic>>(
      '/cards',
      queryParameters: {
        'category': ?categoryId,
        'page': page,
        'pageSize': pageSize,
      },
    );
    final data = res.data ?? const {};
    return CardsPage(
      items: [
        for (final c in (data['items'] as List? ?? const []))
          GreetingCard.fromJson(c as Map<String, dynamic>),
      ],
      hasMore: data['hasMore'] as bool? ?? false,
    );
  }
}
