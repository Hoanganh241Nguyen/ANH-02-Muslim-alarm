import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:h01_muslim_alarm/core/services/premium_service.dart';

void main() {
  late Directory dir;

  setUpAll(() async {
    dir = await Directory.systemTemp.createTemp('premium_test');
    Hive.init(dir.path);
  });

  tearDownAll(() async {
    await Hive.close();
    await dir.delete(recursive: true);
  });

  test('which products grant Premium', () {
    expect(PremiumService.grantsPremium(PremiumService.yearlyId), isTrue);
    expect(PremiumService.grantsPremium(PremiumService.lifetimeId), isTrue);
    expect(PremiumService.grantsPremium('full_bundle'), isTrue);
    expect(PremiumService.grantsPremium('remove_ads'), isFalse);
  });

  test('subscription lapses, lifetime stays', () async {
    final premium = PremiumService.instance;
    await premium.load();
    expect(premium.isPremium, isFalse);

    await premium.grant(PremiumService.yearlyId);
    expect(premium.isPremium, isTrue);

    await premium.setSubscriptionActive(false);
    expect(premium.isPremium, isFalse);

    await premium.grant(PremiumService.lifetimeId);
    await premium.setSubscriptionActive(false);
    expect(premium.isPremium, isTrue);
  });
}
