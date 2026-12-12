import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/features/gallery/data/gallery_models.dart';
import 'package:h01_muslim_alarm/features/gallery/data/gallery_repository.dart';
import 'package:h01_muslim_alarm/features/gallery/presentation/gallery_feed.dart';

GreetingCard _card(String id, String cat, int day) => GreetingCard(
  id: id,
  categoryId: cat,
  thumbnailUrl: 't/$id',
  imageUrl: 'i/$id',
  createdAt: DateTime.utc(2026, 1, day),
);

String _json(int perCategory) => jsonEncode({
  'categories': [
    {'id': 'hajj', 'name': 'Hajj', 'order': 2},
    {'id': 'ramadan', 'name': 'Ramadan', 'order': 1},
  ],
  'cards': [
    for (final cat in ['ramadan', 'hajj'])
      for (var i = 1; i <= perCategory; i++)
        {
          'id': '${cat}_$i',
          'categoryId': cat,
          'thumbnailUrl': 't',
          'imageUrl': 'i',
          'createdAt': DateTime.utc(
            2026,
            1,
            1,
          ).add(Duration(hours: i)).toIso8601String(),
        },
  ],
});

void main() {
  group('GalleryQuery.filterByCategory', () {
    final cards = [
      _card('a', 'ramadan', 1),
      _card('b', 'hajj', 3),
      _card('c', 'ramadan', 5),
      _card('d', 'jumma', 2),
    ];

    test('null ("All") keeps every card, newest first', () {
      expect(GalleryQuery.filterByCategory(cards, null).map((c) => c.id), [
        'c',
        'b',
        'd',
        'a',
      ]);
    });

    test('a category keeps only its cards, newest first', () {
      expect(GalleryQuery.filterByCategory(cards, 'ramadan').map((c) => c.id), [
        'c',
        'a',
      ]);
    });

    test('an unknown category is empty', () {
      expect(GalleryQuery.filterByCategory(cards, 'eid'), isEmpty);
    });
  });

  group('GalleryQuery.paginate', () {
    final cards = [for (var i = 1; i <= 45; i++) _card('$i', 'x', 1)];

    test('pages of 20 with hasMore until the last', () {
      final p1 = GalleryQuery.paginate(cards, page: 1, pageSize: 20);
      final p3 = GalleryQuery.paginate(cards, page: 3, pageSize: 20);
      expect(p1.items.length, 20);
      expect(p1.hasMore, isTrue);
      expect(p3.items.length, 5);
      expect(p3.hasMore, isFalse);
    });

    test('past the end or invalid page is empty', () {
      expect(
        GalleryQuery.paginate(cards, page: 4, pageSize: 20).items,
        isEmpty,
      );
      expect(
        GalleryQuery.paginate(cards, page: 0, pageSize: 20).items,
        isEmpty,
      );
    });
  });

  group('MockGalleryRepository', () {
    test('categories come sorted by order', () async {
      final repo = MockGalleryRepository(
        loadJson: () async => _json(3),
        latency: Duration.zero,
      );
      expect((await repo.getCategories()).map((c) => c.id), [
        'ramadan',
        'hajj',
      ]);
    });

    test('cards filter by category and page', () async {
      final repo = MockGalleryRepository(
        loadJson: () async => _json(15),
        latency: Duration.zero,
      );
      final all1 = await repo.getCards();
      final all2 = await repo.getCards(page: 2);
      final hajj = await repo.getCards(categoryId: 'hajj');
      expect(all1.items.length, 20);
      expect(all1.hasMore, isTrue);
      expect(all2.items.length, 10);
      expect(all2.hasMore, isFalse);
      expect(hajj.items.length, 15);
      expect(hajj.items.every((c) => c.categoryId == 'hajj'), isTrue);
      expect(hajj.hasMore, isFalse);
    });

    test('a failed read is retried on the next call', () async {
      var calls = 0;
      final repo = MockGalleryRepository(
        loadJson: () async {
          if (calls++ == 0) throw const FileSystemException('nope');
          return _json(2);
        },
        latency: Duration.zero,
      );
      await expectLater(
        repo.getCategories(),
        throwsA(isA<FileSystemException>()),
      );
      expect(await repo.getCategories(), hasLength(2));
    });

    test(
      'the bundled set has at least 10 cards in each of the 6 categories',
      () async {
        final repo = MockGalleryRepository(
          loadJson: () => File('assets/json/gallery_mock.json').readAsString(),
          latency: Duration.zero,
        );
        final cats = await repo.getCategories();
        expect(cats, hasLength(6));
        for (final c in cats) {
          final page = await repo.getCards(categoryId: c.id);
          expect(page.items.length, greaterThanOrEqualTo(10), reason: c.id);
          for (final card in page.items) {
            final asset = galleryAssetPath(card.imageUrl);
            expect(asset, isNotNull, reason: card.id);
            expect(File(asset!).existsSync(), isTrue, reason: asset);
          }
        }
      },
    );
  });

  group('GalleryFeed', () {
    test('loads the first page, then more, and refresh starts over', () async {
      final feed = GalleryFeed(
        MockGalleryRepository(
          loadJson: () async => _json(15),
          latency: Duration.zero,
        ),
      );
      await feed.ensureLoaded();
      expect(feed.items, hasLength(20));
      expect(feed.hasMore, isTrue);
      await feed.loadMore();
      expect(feed.items, hasLength(30));
      expect(feed.hasMore, isFalse);
      await feed.loadMore(); // nothing left
      expect(feed.items, hasLength(30));
      await feed.refresh();
      expect(feed.items, hasLength(20));
    });

    test('an error on the first page is exposed and retry recovers', () async {
      var fail = true;
      final feed = GalleryFeed(
        MockGalleryRepository(
          loadJson: () async {
            if (fail) throw const FileSystemException('offline');
            return _json(3);
          },
          latency: Duration.zero,
        ),
        categoryId: 'ramadan',
      );
      await feed.ensureLoaded();
      expect(feed.error, isNotNull);
      expect(feed.items, isEmpty);
      fail = false;
      await feed.refresh();
      expect(feed.error, isNull);
      expect(feed.items.map((c) => c.categoryId).toSet(), {'ramadan'});
    });
  });

  group('GalleryQuery.interleavePremium', () {
    GreetingCard card(String id, {bool premium = false}) => GreetingCard(
      id: id,
      categoryId: 'c',
      thumbnailUrl: 't',
      imageUrl: 'i',
      createdAt: DateTime.utc(2026),
      premium: premium,
    );

    test('spreads premium cards, never side by side, keeping order', () {
      final cards = [
        for (var i = 0; i < 5; i++) card('p$i', premium: true),
        for (var i = 0; i < 25; i++) card('f$i'),
      ];
      final out = GalleryQuery.interleavePremium(cards);
      expect(out.length, cards.length);
      final at = [
        for (var i = 0; i < out.length; i++)
          if (out[i].premium) i,
      ];
      expect(at, [1, 8, 12, 19, 26]);
      expect(out.where((c) => c.premium).map((c) => c.id), [
        'p0',
        'p1',
        'p2',
        'p3',
        'p4',
      ]);
      expect(out.where((c) => !c.premium).map((c) => c.id).first, 'f0');
    });

    test('leftover premium cards go at the end', () {
      final out = GalleryQuery.interleavePremium([
        card('p0', premium: true),
        card('p1', premium: true),
        card('f0'),
      ]);
      expect(out.map((c) => c.id), ['f0', 'p0', 'p1']);
    });

    test('no premium cards: unchanged', () {
      final cards = [card('a'), card('b')];
      expect(GalleryQuery.interleavePremium(cards), same(cards));
    });
  });
}
