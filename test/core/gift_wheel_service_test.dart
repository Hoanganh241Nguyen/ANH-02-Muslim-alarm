import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:h01_muslim_alarm/core/ads/ad_policy.dart';
import 'package:h01_muslim_alarm/core/services/gift_wheel_service.dart';
import 'package:h01_muslim_alarm/core/services/reward_points_service.dart';
import 'package:h01_muslim_alarm/core/theme/skin_controller.dart';
import 'package:h01_muslim_alarm/features/skins/presentation/widgets/gift_wheel.dart';

/// Numbers (S1, A2...) are the test cases in docs/gift_wheel.md.
void main() {
  late Directory dir;
  final wheel = GiftWheelService.instance;
  final points = RewardPointsService.instance;
  var now = DateTime(2026, 12, 12, 9);

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    dir = await Directory.systemTemp.createTemp('wheel_test');
    Hive.init(dir.path);
    RewardPointsService.clock = () => now;
    await points.load();
    await wheel.load();
  });

  setUp(() {
    now = DateTime(2026, 12, 12, 9);
    wheel.reset();
    GiftWheelService.roll = () => 0; // the first slice: 5 points
    RewardPointsService.adsPerDayOverride = () => 0;
  });

  tearDownAll(() async {
    GiftWheelService.roll = GiftWheelService.defaultRoll;
    await Hive.close();
    await dir.delete(recursive: true);
  });

  void nextDay([int days = 1]) => now = now.add(Duration(days: days));

  group('spins and days', () {
    test('S1 S2 S3: one free spin, paid once, then none', () {
      expect(wheel.spins, 1);
      final before = points.balance;
      expect(wheel.spin()!.index, 0);
      expect(points.balance, before + 5);
      expect(wheel.spins, 0);
      expect(wheel.spin(), isNull);
      expect(points.balance, before + 5);
    });

    test('S4: a new day brings the free spin and the ads back', () {
      wheel
        ..spin()
        ..addAdReward()
        ..spin();
      expect(wheel.adsLeftToday, 4);
      nextDay();
      expect(wheel.spins, 1);
      expect(wheel.adsLeftToday, 5);
    });

    test('S5: days away do not pile up free spins', () {
      wheel.spin();
      nextDay(3);
      expect(wheel.spins, 1);
    });

    test('S6: the free spin goes first', () {
      wheel.addAdReward();
      expect(wheel.spins, 2);
      wheel.spin();
      expect(wheel.freeSpins, 0);
      expect(wheel.spins, 1);
    });

    test('S7: a spin earned with an ad is kept for the next day', () {
      wheel
        ..spin()
        ..addAdReward();
      nextDay();
      expect(wheel.spins, 2);
    });

    test('S8: moving the clock back and forth gives nothing', () {
      wheel
        ..spin()
        ..addAdReward()
        ..spin();
      nextDay(-1);
      expect(wheel.spins, 0);
      expect(wheel.adsLeftToday, 4);
      nextDay();
      expect(wheel.spins, 0);
      expect(wheel.adsLeftToday, 4);
    });

    test('S9: kept across a restart', () async {
      wheel
        ..spin()
        ..addAdReward()
        ..addAdReward();
      await Hive.box('gift_wheel').close();
      await wheel.load();
      expect(wheel.freeSpins, 0);
      expect(wheel.spins, 2);
      expect(wheel.adsLeftToday, 3);
    });
  });

  group('welcome spins and the daily dialog', () {
    test('W1: three on the first day, one on the next', () {
      wheel.reset(firstDay: true);
      expect(wheel.spins, 3);
      expect(wheel.isFirstDay, isTrue);
      wheel.spin();
      expect(wheel.spins, 2);
      nextDay();
      expect(wheel.spins, 1); // the two left do not pile up
      expect(wheel.isFirstDay, isFalse);
    });

    test('W2: told once a day', () {
      wheel.reset(firstDay: true);
      expect(wheel.greetingDue, isTrue);
      wheel.markGreeted();
      expect(wheel.greetingDue, isFalse);
      nextDay();
      expect(wheel.greetingDue, isTrue);
      wheel.markGreeted();
      nextDay(-1); // the clock moved back
      expect(wheel.greetingDue, isFalse);
    });

    test('W3: not told once the free spins are used', () {
      wheel.spin();
      wheel.addAdReward();
      expect(wheel.greetingDue, isFalse);
    });

    test('W4: kept across a restart', () async {
      wheel.reset(firstDay: true);
      wheel
        ..spin()
        ..markGreeted();
      await Hive.box('gift_wheel').close();
      await wheel.load();
      expect(wheel.spins, 2);
      expect(wheel.isFirstDay, isTrue);
      expect(wheel.greetingDue, isFalse);
    });
  });

  group('ads', () {
    test('A1: an ad pays its fixed points and a spin', () {
      final before = points.balance;
      wheel.addAdReward();
      expect(points.balance, before + 10);
      expect(wheel.spins, 2);
      expect(wheel.adsLeftToday, 4);
    });

    test('A2: five a day, never below zero', () {
      for (var i = 0; i < 6; i++) {
        wheel.addAdReward();
      }
      expect(wheel.adsLeftToday, 0);
    });

    test('A9: Remote Config changes the number, 0 = built in', () {
      RewardPointsService.adsPerDayOverride = () => 2;
      expect(wheel.adsLeftToday, 2);
      expect(RewardPointsService.adTasksPerDay, 2);
      RewardPointsService.adsPerDayOverride = () => 0;
      expect(wheel.adsLeftToday, 5);
      expect(RewardPointsService.adTasksPerDay, 3);
    });

    test('A10: a rewarded ad shown then closed counts once', () async {
      final policy = AdPolicy.instance..box = await Hive.openBox('policy');
      policy
        ..recordRewarded()
        ..recordRewardedClosed();
      expect(policy.rewardedToday, 1);
      policy
        ..recordRewarded()
        ..recordRewardedClosed();
      expect(policy.rewardedToday, 2);
    });
  });

  group('chances', () {
    test('O1: add up to 100%, none empty, every kind is there', () {
      const prizes = GiftWheelService.prizes;
      expect(prizes.fold(0, (a, p) => a + p.percent), 100);
      expect(prizes.every((p) => p.amount > 0 && p.percent > 0), isTrue);
      expect({for (final p in prizes) p.kind}, WheelPrizeKind.values.toSet());
    });

    test('O2: every slice gets exactly its share of the rolls', () {
      final hits = List.filled(GiftWheelService.prizes.length, 0);
      for (var r = 0; r < 100; r++) {
        hits[GiftWheelService.prizeIndexFor(r)]++;
      }
      expect(hits, [for (final p in GiftWheelService.prizes) p.percent]);
    });

    test('the real roll stays within 0-99', () {
      for (var i = 0; i < 2000; i++) {
        expect(GiftWheelService.defaultRoll(), inInclusiveRange(0, 99));
      }
    });
  });

  group('prizes', () {
    /// The roll that lands on the slice of [kind] and [amount].
    void land(WheelPrizeKind kind, int amount) {
      final index = GiftWheelService.prizes.indexWhere(
        (p) => p.kind == kind && p.amount == amount,
      );
      GiftWheelService.roll = () => List.generate(
        100,
        (r) => r,
      ).firstWhere((r) => GiftWheelService.prizeIndexFor(r) == index);
      GiftWheelService.pick = (n) => n - 1;
    }

    final skins = SkinController.instance;
    setUp(() => SkinController.clock = () => now);
    tearDown(() => SkinController.clock = DateTime.now);

    test('P1: a spin: one used, one back, no points', () {
      land(WheelPrizeKind.spins, 1);
      final before = points.balance;
      final win = wheel.spin()!;
      expect(win.kind, WheelPrizeKind.spins);
      expect(wheel.spins, 1);
      expect(wheel.freeSpins, 0);
      expect(points.balance, before);
    });

    test('P2: a locked skin opens for the days won', () {
      land(WheelPrizeKind.skin, 3);
      final win = wheel.spin(skins: ['desert', 'medina'])!;
      expect(win.item, 'medina');
      expect(skins.trialLeft('medina'), const Duration(days: 3));
      expect(skins.hasTrial('desert'), isFalse);
    });

    test('P3: a locked bead opens for the days won', () {
      land(WheelPrizeKind.bead, 3);
      final win = wheel.spin(skins: ['desert'], beads: ['bead_5'])!;
      expect(win.item, 'bead_5');
      expect(skins.trialLeft('bead_5'), const Duration(days: 3));
    });

    test('P4: everything open already: points instead', () {
      land(WheelPrizeKind.skin, 1);
      final before = points.balance;
      final win = wheel.spin()!;
      expect(win.kind, WheelPrizeKind.points);
      expect(win.amount, GiftWheelService.insteadPoints);
      expect(points.balance, before + GiftWheelService.insteadPoints);
    });
  });

  test('G1: the wheel stops with the won slice under the pointer', () {
    var at = 0.0;
    for (var round = 0; round < 3; round++) {
      for (var i = 0; i < GiftWheelService.prizes.length; i++) {
        final target = wheelTurnsFor(i, from: at);
        expect(wheelSliceAt(target), i);
        expect(target - at, greaterThanOrEqualTo(4));
        at = target;
      }
    }
  });
}
