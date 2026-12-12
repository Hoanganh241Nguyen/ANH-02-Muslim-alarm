import 'package:hive_flutter/hive_flutter.dart';

import '../../home/domain/entities/prayer_time.dart';
import 'prayer_tracker_store.dart';

/// What marking each prayer has paid out, so unmarking takes back exactly
/// that (the base hasanat plus the "x2" bonus from a rewarded ad) and
/// marking the same prayer again cannot earn the popup's bonus twice.
///
/// Per day and prayer it keeps the hasanat currently held for the mark and
/// whether the celebration popup (with its x2 offer) was already shown.
/// Entries older than [_keepDays] are dropped when the box opens.
class PrayerHasanatLedger {
  PrayerHasanatLedger._();
  static final PrayerHasanatLedger instance = PrayerHasanatLedger._();

  static const _boxName = 'prayer_hasanat';
  static const _keepDays = 40;

  Future<Box<int>>? _opening;

  Future<Box<int>> _open() =>
      _opening ??= Hive.openBox<int>(_boxName).then((box) {
        _prune(box);
        return box;
      });

  static String _key(String kind, DateTime day, PrayerType prayer) =>
      '$kind:${PrayerTrackerStore.dayKey(day)}:${prayer.index}';

  /// Hasanat held for the mark of [prayer] on [day]; [fallback] for marks
  /// made before the ledger existed.
  Future<int> held(
    DateTime day,
    PrayerType prayer, {
    required int fallback,
  }) async {
    final box = await _open();
    return box.get(_key('g', day, prayer)) ?? fallback;
  }

  Future<void> setHeld(DateTime day, PrayerType prayer, int hasanat) async {
    final box = await _open();
    await box.put(_key('g', day, prayer), hasanat);
  }

  Future<void> addHeld(DateTime day, PrayerType prayer, int hasanat) async {
    final box = await _open();
    final key = _key('g', day, prayer);
    await box.put(key, (box.get(key) ?? 0) + hasanat);
  }

  /// Whether the popup was already shown for [prayer] on [day].
  Future<bool> celebrated(DateTime day, PrayerType prayer) async {
    final box = await _open();
    return box.get(_key('c', day, prayer)) == 1;
  }

  Future<void> markCelebrated(DateTime day, PrayerType prayer) async {
    final box = await _open();
    await box.put(_key('c', day, prayer), 1);
  }

  void _prune(Box<int> box) {
    final now = DateTime.now();
    final oldest = PrayerTrackerStore.dayKey(
      DateTime(now.year, now.month, now.day - _keepDays),
    );
    final stale = box.keys.where((k) {
      final parts = k.toString().split(':');
      return parts.length == 3 && parts[1].compareTo(oldest) < 0;
    }).toList();
    if (stale.isNotEmpty) box.deleteAll(stale);
  }
}
