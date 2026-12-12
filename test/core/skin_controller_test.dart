import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/theme/app_skin.dart';
import 'package:h01_muslim_alarm/core/theme/compass_theme.dart';
import 'package:h01_muslim_alarm/core/theme/skin_controller.dart';
import 'package:hive/hive.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory dir;
  final controller = SkinController.instance;
  final ramadan = AppSkins.byId(SkinController.ramadanId);
  final desert = AppSkins.byId('desert');

  // 1447 AH: Ramadan runs about 18 Feb - 19 Mar 2026 (tabular calendar).
  final inRamadan = DateTime(2026, 3, 1, 10);
  final afterRamadan = DateTime(2026, 4, 15, 10);

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('skins');
    Hive.init(dir.path);
  });

  tearDown(() async {
    await Hive.deleteFromDisk();
    await Hive.close();
    SkinController.clock = DateTime.now;
  });

  test('no free trial: premium skins and beads start locked', () async {
    final box = await Hive.openBox('skin_box');
    await box.put('launch_trial_start', afterRamadan.millisecondsSinceEpoch);
    SkinController.clock = () => afterRamadan;
    await controller.load();
    expect(box.containsKey('launch_trial_start'), isFalse);
    expect(controller.isUnlocked(ramadan), isFalse);
    expect(controller.hasTrial('bead_10'), isFalse);
    expect(controller.select(ramadan), isFalse);
  });

  test('premium opens every skin for good', () async {
    SkinController.clock = () => afterRamadan;
    await controller.load();
    await controller.setPremium(true);
    for (final skin in AppSkins.all) {
      expect(controller.isOwned(skin), isTrue, reason: skin.id);
    }
    await controller.setPremium(false);
  });

  test('locked skins cannot be selected', () async {
    SkinController.clock = () => afterRamadan;
    await controller.load();
    expect(controller.select(desert), isFalse);
    expect(SkinController.current.id, AppSkins.defaultId);
    controller.startTrial(desert.id);
    expect(controller.select(desert), isTrue);
    expect(SkinController.current.id, 'desert');
  });

  test('a rewarded ad unlocks that one item for one day only', () async {
    var now = afterRamadan;
    SkinController.clock = () => now;
    await controller.load();
    expect(controller.isUnlocked(ramadan), isFalse);
    controller.startTrial(ramadan.id);
    expect(controller.isUnlocked(ramadan), isTrue);
    expect(controller.isUnlocked(desert), isFalse);
    expect(controller.hasTrial('bead_10'), isFalse);
    expect(controller.select(ramadan), isTrue);

    now = now.add(const Duration(hours: 23));
    expect(controller.isUnlocked(ramadan), isTrue);
    await controller.load();
    expect(SkinController.current.id, ramadan.id);

    now = afterRamadan.add(const Duration(hours: 24, minutes: 1));
    expect(controller.isUnlocked(ramadan), isFalse);
    await controller.load();
    expect(SkinController.current.id, AppSkins.defaultId);
  });

  test('trials saved under a longer duration are cut to one day', () async {
    final box = await Hive.openBox('skin_box');
    await box.put('trials', {
      desert.id: afterRamadan
          .add(const Duration(days: 3))
          .millisecondsSinceEpoch,
    });
    SkinController.clock = () => afterRamadan;
    await controller.load();
    expect(controller.trialLeft(desert.id), const Duration(hours: 24));
  });

  test('a skin won on the wheel keeps its 3 days after a restart', () async {
    var now = afterRamadan;
    SkinController.clock = () => now;
    await controller.load();
    controller.startTrial(desert.id, giftFor: const Duration(days: 3));
    await controller.load();
    expect(controller.trialLeft(desert.id), const Duration(days: 3));

    // An ad's one day never shortens it.
    controller.startTrial(desert.id);
    expect(controller.trialLeft(desert.id), const Duration(days: 3));

    // Near its end, an ad gives a full day again.
    now = now.add(const Duration(days: 2, hours: 20));
    controller.startTrial(desert.id);
    expect(controller.trialLeft(desert.id), const Duration(days: 1));
    now = now.add(const Duration(days: 1, minutes: 1));
    expect(controller.isUnlocked(desert), isFalse);
  });

  test(
    'Ramadan unlocks and applies Ramadan Night once, then restores',
    () async {
      SkinController.clock = () => afterRamadan;
      await controller.load();
      controller.startTrial(desert.id);
      controller.select(desert);

      SkinController.clock = () => inRamadan;
      expect(SkinController.isRamadanNow, isTrue);
      await controller.load();
      expect(SkinController.current.id, SkinController.ramadanId);

      // The user may switch away; it is not forced again this Ramadan.
      controller.select(AppSkins.emerald);
      await controller.load();
      expect(SkinController.current.id, AppSkins.defaultId);

      // After Ramadan, a Ramadan skin still selected goes back to the old one.
      controller.select(ramadan);
      SkinController.clock = () => afterRamadan;
      await controller.load();
      expect(SkinController.current.id, 'desert');
    },
  );

  group('standalone compasses', () {
    final astrolabe = CompassSkins.astrolabe;

    tearDown(() => SkinController.compassSkinsEnabled = false);

    test('follow the skin until one is picked and unlocked', () async {
      SkinController.compassSkinsEnabled = true;
      SkinController.clock = () => afterRamadan;
      await controller.load();
      expect(controller.activeCompass, isNull);
      expect(controller.compassTheme.id, CompassTheme.emerald.id);
      expect(controller.selectCompass(astrolabe), isFalse);

      SkinController.clock = () => afterRamadan;
      controller.trialCompass(astrolabe);
      expect(controller.compassTheme.id, 'astrolabe');

      // Trial over: back to the skin's compass, choice kept.
      SkinController.clock = () => afterRamadan.add(const Duration(days: 2));
      expect(controller.compassTheme.id, CompassTheme.emerald.id);
      expect(controller.compassId, 'astrolabe');
    });

    test('bought with points stays after reload', () async {
      SkinController.compassSkinsEnabled = true;
      SkinController.clock = () => afterRamadan;
      await controller.load();
      await controller.ownCompass(astrolabe);
      await controller.load();
      expect(controller.activeCompass?.id, 'astrolabe');
      controller.selectCompass(null);
      expect(controller.compassTheme.id, CompassTheme.emerald.id);
    });

    test('switched off by Remote Config: always the skin compass', () async {
      SkinController.clock = () => afterRamadan;
      await controller.load();
      await controller.ownCompass(astrolabe);
      expect(controller.activeCompass, isNull);
      expect(controller.compassTheme.id, CompassTheme.emerald.id);
    });
  });
}
