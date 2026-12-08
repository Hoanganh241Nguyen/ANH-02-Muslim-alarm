import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/features/quran/data/reciter_access.dart';
import 'package:h01_muslim_alarm/features/quran/data/reciters.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() {
  late Directory dir;
  final access = ReciterAccess.instance;
  final sudais = Reciters.all.firstWhere((r) => r.id == 'sudais');
  var now = DateTime(2026, 12, 8, 12);

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('reciter_access');
    Hive.init(dir.path);
    now = DateTime(2026, 12, 8, 12);
    access
      ..isPremium = (() => false)
      ..gatingOn = (() => true)
      ..freeIds = (() => {'alafasy'})
      ..unlockDuration = const Duration(hours: 24)
      ..clock = (() => now);
  });

  tearDown(() async {
    await Hive.deleteFromDisk();
    await dir.delete(recursive: true);
  });

  test('Alafasy is free, others are locked until an ad', () async {
    await access.init(currentId: 'alafasy');
    expect(access.isUnlocked(Reciters.alafasy), isTrue);
    expect(access.isLocked(sudais), isTrue);
    await access.unlock(sudais);
    expect(access.isUnlocked(sudais), isTrue);
    now = now.add(const Duration(hours: 25));
    expect(access.isLocked(sudais), isTrue);
    expect(access.allowedOr(sudais).id, 'alafasy');
  });

  test('Premium, or gating off, opens every reciter', () async {
    await access.init(currentId: 'alafasy');
    access.isPremium = () => true;
    expect(access.isUnlocked(sudais), isTrue);
    access
      ..isPremium = (() => false)
      ..gatingOn = (() => false);
    expect(access.isUnlocked(sudais), isTrue);
  });

  test('an existing user keeps a locked reciter for the grace week', () async {
    await access.init(currentId: 'sudais');
    expect(access.isUnlocked(sudais), isTrue);
    now = now.add(const Duration(days: 6));
    expect(access.isUnlocked(sudais), isTrue);
    now = now.add(const Duration(days: 2));
    expect(access.isLocked(sudais), isTrue);
  });

  test('the grace week is given once', () async {
    await access.init(currentId: 'alafasy');
    await access.init(currentId: 'sudais');
    expect(access.isLocked(sudais), isTrue);
  });
}
