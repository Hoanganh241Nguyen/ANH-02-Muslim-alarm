import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../home/domain/entities/prayer_time.dart';

/// Missed (qada) prayers still to make up, per prayer, plus how many have
/// been made up so far.
class QadaStore extends ChangeNotifier {
  QadaStore._();

  static final QadaStore instance = QadaStore._();

  static const boxName = 'qada_prayers';
  static const _madeUpKey = 'made_up';

  Box? _box;
  Future<void>? _loading;

  Future<void> ensureLoaded() {
    return _loading ??= Hive.openBox(boxName).then((box) {
      _box = box;
      notifyListeners();
    });
  }

  @visibleForTesting
  void useBox(Box box) {
    _box = box;
    _loading = Future.value();
  }

  int owed(PrayerType prayer) => _box?.get(prayer.name) as int? ?? 0;

  int get totalOwed =>
      PrayerType.values.fold(0, (sum, prayer) => sum + owed(prayer));

  int get madeUp => _box?.get(_madeUpKey) as int? ?? 0;

  Future<void> setOwed(PrayerType prayer, int value) async {
    await ensureLoaded();
    await _box!.put(prayer.name, value < 0 ? 0 : value);
    notifyListeners();
  }

  /// Adds [days] of missed prayers to every prayer, for the estimator.
  Future<void> addDays(int days) async {
    if (days <= 0) return;
    await ensureLoaded();
    for (final prayer in PrayerType.values) {
      await _box!.put(prayer.name, owed(prayer) + days);
    }
    notifyListeners();
  }

  /// One [prayer] made up: owed goes down, the made-up count goes up.
  Future<void> makeUp(PrayerType prayer) async {
    if (owed(prayer) == 0) return;
    await ensureLoaded();
    await _box!.put(prayer.name, owed(prayer) - 1);
    await _box!.put(_madeUpKey, madeUp + 1);
    notifyListeners();
  }
}
