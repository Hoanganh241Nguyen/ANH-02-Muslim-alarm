import 'package:flutter/foundation.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../islamic_calendar/domain/islamic_events.dart' show dateOnly;
import '../../ramadan/ramadan_service.dart';

/// How a day was fasted.
enum FastEntry {
  /// A Sunnah or other voluntary fast (or Ramadan, on a Ramadan day).
  fast,

  /// Making up a missed Ramadan day.
  qada,
}

/// The fasting log outside Ramadan, plus Ramadan days still to make up.
/// Ramadan days are read from and written to [RamadanService]'s log, so the
/// Ramadan page and this tracker always agree.
class FastingStore extends ChangeNotifier {
  FastingStore._() {
    RamadanService.instance.addListener(notifyListeners);
  }

  static final FastingStore instance = FastingStore._();

  static const boxName = 'fasting_tracker';
  static const _owedKey = 'qada_owed';
  static const _doneKey = 'qada_done';

  Box? _box;
  Future<void>? _loading;

  Future<void> ensureLoaded() => _loading ??= () async {
    await RamadanService.instance.ensureLoaded();
    _box = await Hive.openBox(boxName);
    notifyListeners();
  }();

  @visibleForTesting
  void useBox(Box box) {
    _box = box;
    _loading = Future.value();
  }

  static String _key(DateTime date) {
    final d = dateOnly(date);
    return 'd-${d.year}-${d.month.toString().padLeft(2, '0')}-'
        '${d.day.toString().padLeft(2, '0')}';
  }

  static HijriCalendar? _ramadanDay(DateTime date) {
    final h = HijriCalendar.fromDate(dateOnly(date));
    return h.hMonth == 9 ? h : null;
  }

  FastEntry? entryOn(DateTime date) {
    final r = _ramadanDay(date);
    if (r != null) {
      return RamadanService.instance.isFasted(r.hYear, r.hDay)
          ? FastEntry.fast
          : null;
    }
    return switch (_box?.get(_key(date))) {
      'fast' => FastEntry.fast,
      'qada' => FastEntry.qada,
      _ => null,
    };
  }

  bool fastedOn(DateTime date) => entryOn(date) != null;

  /// Ramadan days still to make up.
  int get qadaOwed => _box?.get(_owedKey) as int? ?? 0;

  /// Ramadan days made up so far.
  int get qadaDone => _box?.get(_doneKey) as int? ?? 0;

  Future<void> setQadaOwed(int value) async {
    await ensureLoaded();
    await _box!.put(_owedKey, value < 0 ? 0 : value);
    notifyListeners();
  }

  /// Logs [date] as [entry], or clears it for null. Logging or clearing a
  /// make-up fast moves one day between owed and made up.
  Future<void> setEntry(DateTime date, FastEntry? entry) async {
    await ensureLoaded();
    final r = _ramadanDay(date);
    if (r != null) {
      final fasted = RamadanService.instance.isFasted(r.hYear, r.hDay);
      if (fasted != (entry != null)) {
        await RamadanService.instance.toggleFast(r.hYear, r.hDay);
      }
      return;
    }
    final before = entryOn(date);
    if (before == entry) return;
    if (before == FastEntry.qada) {
      await _box!.put(_owedKey, qadaOwed + 1);
      await _box!.put(_doneKey, qadaDone > 0 ? qadaDone - 1 : 0);
    }
    if (entry == FastEntry.qada) {
      await _box!.put(_owedKey, qadaOwed > 0 ? qadaOwed - 1 : 0);
      await _box!.put(_doneKey, qadaDone + 1);
    }
    if (entry == null) {
      await _box!.delete(_key(date));
    } else {
      await _box!.put(_key(date), entry.name);
    }
    notifyListeners();
  }

  /// Days fasted (any kind) in [year]-[month] (Gregorian).
  int fastedInMonth(int year, int month) {
    final days = DateTime(year, month + 1, 0).day;
    var count = 0;
    for (var d = 1; d <= days; d++) {
      if (fastedOn(DateTime(year, month, d))) count++;
    }
    return count;
  }
}
