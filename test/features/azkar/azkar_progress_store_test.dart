import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/features/azkar/data/azkar_progress_store.dart';
import 'package:hive/hive.dart';

void main() {
  late Directory dir;
  final store = AzkarProgressStore.instance;
  final today = DateTime(2026, 11, 29);

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('azkar_progress_test');
    Hive.init(dir.path);
    store.useBox(await Hive.openBox('azkar_${dir.path.hashCode}'));
  });

  tearDown(() async {
    await Hive.close();
    await dir.delete(recursive: true);
  });

  test('keeps today\'s counts per category', () async {
    expect(store.remaining('morning', 3, today: today), isNull);
    await store.save('morning', [0, 2, 3], today: today);
    expect(store.remaining('morning', 3, today: today), [0, 2, 3]);
    expect(store.remaining('evening', 3, today: today), isNull);
  });

  test('ignores counts saved for another day or another length', () async {
    await store.save('morning', [0, 2, 3], today: today);
    expect(
      store.remaining('morning', 3, today: today.add(const Duration(days: 1))),
      isNull,
    );
    expect(store.remaining('morning', 4, today: today), isNull);
  });

  test('a category is done once every count reaches zero', () async {
    await store.save('evening', [0, 1], today: today);
    expect(store.isDone('evening', today: today), isFalse);
    await store.save('evening', [0, 0], today: today);
    expect(store.isDone('evening', today: today), isTrue);
    // Resetting the counts clears it again.
    await store.save('evening', [1, 3], today: today);
    expect(store.isDone('evening', today: today), isFalse);
  });
}
