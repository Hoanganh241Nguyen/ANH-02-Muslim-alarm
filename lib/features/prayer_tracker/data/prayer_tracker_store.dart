import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../home/domain/entities/prayer_time.dart';
import '../../../core/services/reward_points_service.dart';

/// Which of the five daily prayers the user has marked as prayed, per day.
///
/// Each day is stored as a 5-bit mask (bit = [PrayerType.index]) under its
/// `yyyy-MM-dd` key, so a year of history is a few hundred small ints. Bit 5
/// marks a day excused by menstruation: it neither counts toward nor breaks
/// the streak. An ongoing period is kept as its start day under
/// [_periodStartKey] and covers every day up to today.
class PrayerTrackerStore extends ChangeNotifier {
  PrayerTrackerStore._();

  static final PrayerTrackerStore instance = PrayerTrackerStore._();

  static const boxName = 'prayer_tracker';
  static const _allPrayed = (1 << 5) - 1;
  static const _excusedBit = 1 << 5;
  static const _periodStartKey = 'period_start';

  Box<int>? _box;
  Future<void>? _loading;

  bool get isLoaded => _box != null;

  /// Opens the box once; listeners are notified when the history is ready.
  Future<void> ensureLoaded() {
    return _loading ??= Hive.openBox<int>(boxName).then((box) {
      _box = box;
      notifyListeners();
    });
  }

  @visibleForTesting
  void useBox(Box<int> box) {
    _box = box;
    _loading = Future.value();
  }

  static String dayKey(DateTime date) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${date.year}-${two(date.month)}-${two(date.day)}';
  }

  int _raw(DateTime day) => _box?.get(dayKey(day)) ?? 0;

  int _mask(DateTime day) => _raw(day) & _allPrayed;

  static DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  /// Start of the ongoing period, or null when none is running.
  DateTime? get periodStart {
    final days = _box?.get(_periodStartKey);
    if (days == null) return null;
    return DateTime(1970, 1, 1 + days);
  }

  bool get isPeriodActive => periodStart != null;

  static int _epochDay(DateTime d) =>
      DateTime.utc(d.year, d.month, d.day).millisecondsSinceEpoch ~/
      Duration.millisecondsPerDay;

  /// Whether [day] is excused: marked by hand, or inside the ongoing period
  /// (which never reaches past today).
  bool isExcused(DateTime day, {DateTime? today}) {
    if (_raw(day) & _excusedBit != 0) return true;
    final start = periodStart;
    if (start == null) return false;
    final d = _dateOnly(day);
    final now = _dateOnly(today ?? DateTime.now());
    return !d.isBefore(start) && !d.isAfter(now);
  }

  /// Starts a period on [start] (today by default).
  Future<void> startPeriod([DateTime? start]) async {
    await ensureLoaded();
    await _box!.put(_periodStartKey, _epochDay(start ?? DateTime.now()));
    notifyListeners();
  }

  /// Ends the ongoing period: its days up to [today] stay excused.
  Future<void> endPeriod({DateTime? today}) async {
    await ensureLoaded();
    final start = periodStart;
    if (start == null) return;
    final last = _dateOnly(today ?? DateTime.now());
    for (
      var d = start;
      !d.isAfter(last);
      d = DateTime(d.year, d.month, d.day + 1)
    ) {
      await _box!.put(dayKey(d), _raw(d) | _excusedBit);
    }
    await _box!.delete(_periodStartKey);
    notifyListeners();
  }

  /// Marks or clears [day] as excused, for fixing past days.
  Future<void> setExcused(DateTime day, bool excused) async {
    await ensureLoaded();
    final raw = excused ? _raw(day) | _excusedBit : _raw(day) & ~_excusedBit;
    if (raw == 0) {
      await _box!.delete(dayKey(day));
    } else {
      await _box!.put(dayKey(day), raw);
    }
    notifyListeners();
  }

  bool isPrayed(DateTime day, PrayerType prayer) =>
      _mask(day) & (1 << prayer.index) != 0;

  int prayedCount(DateTime day) {
    var mask = _mask(day);
    var count = 0;
    while (mask != 0) {
      count += mask & 1;
      mask >>= 1;
    }
    return count;
  }

  bool isComplete(DateTime day) => _mask(day) == _allPrayed;

  /// Flips [prayer] on [day]; returns true when it is now marked as prayed.
  Future<bool> toggle(DateTime day, PrayerType prayer) async {
    await ensureLoaded();
    final key = dayKey(day);
    final mask = _raw(day) ^ (1 << prayer.index);
    if (mask == 0) {
      await _box!.delete(key);
    } else {
      await _box!.put(key, mask);
    }
    // All five marked for today: today's prayers task (points).
    if (mask == _allPrayed && key == dayKey(DateTime.now())) {
      RewardPointsService.instance.complete(DailyTask.prayers);
    }
    notifyListeners();
    return mask & (1 << prayer.index) != 0;
  }

  /// Days in a row with all five prayers marked, ending today, or yesterday
  /// while today is still in progress. Excused days are skipped: they add
  /// nothing and do not break the run.
  int currentStreak(DateTime today) {
    final now = _dateOnly(today);
    var day = now;
    if (!isComplete(day)) day = DateTime(day.year, day.month, day.day - 1);
    var streak = 0;
    // Bounded so a long gap of excused days cannot loop forever.
    for (var guard = 0; guard < 3660; guard++) {
      if (isComplete(day)) {
        streak++;
      } else if (!isExcused(day, today: now)) {
        break;
      }
      day = DateTime(day.year, day.month, day.day - 1);
    }
    return streak;
  }

  /// Share of the [days] days up to [today] (inclusive) prayers marked, 0-1.
  double completionRate(DateTime today, {int days = 7}) {
    var prayed = 0;
    var counted = 0;
    for (var i = 0; i < days; i++) {
      final day = DateTime(today.year, today.month, today.day - i);
      if (isExcused(day, today: today)) continue;
      prayed += prayedCount(day);
      counted++;
    }
    if (counted == 0) return 0;
    return prayed / (counted * PrayerType.values.length);
  }

  int get totalPrayed {
    final box = _box;
    if (box == null) return 0;
    var total = 0;
    for (final key in box.keys) {
      if (key == _periodStartKey) continue;
      var mask = (box.get(key) ?? 0) & _allPrayed;
      while (mask != 0) {
        total += mask & 1;
        mask >>= 1;
      }
    }
    return total;
  }
}
