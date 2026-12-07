import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:h01_muslim_alarm/core/services/reward_points_service.dart';
import 'package:h01_muslim_alarm/core/theme/skin_controller.dart';
import 'package:h01_muslim_alarm/features/home/domain/entities/prayer_time.dart';

void main() {
  late Directory dir;
  var now = DateTime(2026, 12, 6, 9);

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    dir = await Directory.systemTemp.createTemp('points_test');
    Hive.init(dir.path);
    RewardPointsService.clock = () => now;
  });

  tearDownAll(() async {
    await Hive.close();
    await dir.delete(recursive: true);
  });

  test('each task pays once a day, ads up to the daily cap', () async {
    final points = RewardPointsService.instance;
    await points.load();
    expect(points.balance, 0);

    expect(points.complete(DailyTask.prayers), isTrue);
    expect(points.complete(DailyTask.prayers), isFalse);
    expect(points.balance, DailyTask.prayers.points);

    for (var i = 0; i < RewardPointsService.adTasksPerDay; i++) {
      expect(points.complete(DailyTask.watchAd), isTrue);
    }
    expect(points.complete(DailyTask.watchAd), isFalse);
    expect(points.isDone(DailyTask.watchAd), isTrue);

    // Next day: tasks start over, the balance stays.
    final before = points.balance;
    now = now.add(const Duration(days: 1));
    expect(points.isDone(DailyTask.prayers), isFalse);
    expect(points.complete(DailyTask.prayers), isTrue);
    expect(points.balance, before + DailyTask.prayers.points);
  });

  test('spend needs enough points', () async {
    final points = RewardPointsService.instance;
    final balance = points.balance;
    expect(points.spend(balance + 1, item: 'x'), isFalse);
    expect(points.spend(balance, item: 'x'), isTrue);
    expect(points.balance, 0);
  });

  test('prayer-time skin follows the prayer periods', () {
    PrayerTime p(PrayerType type, int h, int m) => PrayerTime(
      type: type,
      time: DateTime(2026, 12, 6, h, m),
    );
    final times = [
      p(PrayerType.fajr, 5, 10),
      p(PrayerType.dhuhr, 11, 50),
      p(PrayerType.asr, 15, 0),
      p(PrayerType.maghrib, 17, 30),
      p(PrayerType.isha, 18, 45),
    ];
    String at(int h, int m) =>
        SkinController.periodSkinAt(DateTime(2026, 12, 6, h, m), times).id;
    expect(at(3, 0), 'medina'); // still Isha's night
    expect(at(6, 0), 'amethyst');
    expect(at(12, 0), 'isfahan');
    expect(at(15, 30), 'desert');
    expect(at(18, 0), 'andalus');
    expect(at(22, 0), 'medina');
  });
}
