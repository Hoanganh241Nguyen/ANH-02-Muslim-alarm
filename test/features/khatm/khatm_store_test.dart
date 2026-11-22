import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/features/khatm/data/khatm_store.dart';
import 'package:hive/hive.dart';

void main() {
  late Directory dir;
  final store = KhatmStore.instance;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('khatm_test');
    Hive.init(dir.path);
    store.useBox(await Hive.openBox('khatm_${dir.path.hashCode}'));
  });

  tearDown(() async {
    await Hive.close();
    await dir.delete(recursive: true);
  });

  test('splits the Quran evenly over the plan', () async {
    final day1 = DateTime(2026, 11, 1);
    await store.startPlan(30, today: day1);
    expect(store.daysLeft(day1), 30);
    expect(store.todayEndPage(day1), 21); // ceil(604 / 30)
  });

  test('reading ahead does not move today\'s goal', () async {
    final day1 = DateTime(2026, 11, 1);
    await store.startPlan(30, today: day1);
    await store.setPage(40, today: day1);
    expect(store.todayEndPage(day1), 21);
    expect(store.isTodayDone(day1), isTrue);
  });

  test('the next day recomputes from where you are', () async {
    final day1 = DateTime(2026, 11, 1);
    final day2 = DateTime(2026, 11, 2);
    await store.startPlan(30, today: day1);
    await store.completeToday(today: day1);
    expect(store.page, 21);
    expect(store.dayStartPage(day2), 21);
    expect(store.todayEndPage(day2), 21 + ((604 - 21) / 29).ceil());
  });

  test('behind schedule: the rest is due on the last day', () async {
    final day1 = DateTime(2026, 11, 1);
    await store.startPlan(7, today: day1);
    final late = DateTime(2026, 11, 20);
    expect(store.daysLeft(late), 1);
    expect(store.todayEndPage(late), KhatmStore.totalPages);
  });

  test('finishing counts the khatm and restarts', () async {
    final day1 = DateTime(2026, 11, 1);
    await store.startPlan(7, today: day1);
    await store.setPage(604, today: day1);
    await store.finishKhatm(today: day1);
    expect(store.completedKhatms, 1);
    expect(store.page, 0);
    expect(store.targetDays, 7);
  });
}
