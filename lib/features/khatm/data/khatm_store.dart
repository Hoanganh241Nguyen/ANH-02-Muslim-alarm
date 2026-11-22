import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

/// A plan to read the whole Quran (604 Madani pages) in a set number of days.
///
/// Today's portion is fixed from the page reached at the start of the day,
/// so reading ahead does not move today's goal.
class KhatmStore extends ChangeNotifier {
  KhatmStore._();

  static final KhatmStore instance = KhatmStore._();

  static const boxName = 'khatm_plan';
  static const totalPages = 604;

  static const _startKey = 'start'; // epoch day
  static const _daysKey = 'days';
  static const _pageKey = 'page'; // pages finished, 0..604
  static const _dayKey = 'day'; // epoch day of [_dayStartKey]
  static const _dayStartKey = 'day_start';
  static const _completedKey = 'completed';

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

  static int epochDay(DateTime d) =>
      DateTime.utc(d.year, d.month, d.day).millisecondsSinceEpoch ~/
      Duration.millisecondsPerDay;

  bool get hasPlan => _box?.get(_startKey) != null;
  int get targetDays => _box?.get(_daysKey) as int? ?? 30;
  int get page => _box?.get(_pageKey) as int? ?? 0;
  int get completedKhatms => _box?.get(_completedKey) as int? ?? 0;
  double get progress => page / totalPages;

  int _dayIndex(DateTime today) =>
      epochDay(today) - (_box?.get(_startKey) as int? ?? epochDay(today));

  /// Days left including today (at least 1, also when behind schedule).
  int daysLeft(DateTime today) =>
      (targetDays - _dayIndex(today)).clamp(1, targetDays);

  /// Page reached when [today] began.
  int dayStartPage(DateTime today) {
    if (_box?.get(_dayKey) == epochDay(today)) {
      return _box?.get(_dayStartKey) as int? ?? page;
    }
    return page;
  }

  /// Last page of today's portion.
  int todayEndPage(DateTime today) {
    final start = dayStartPage(today);
    final remaining = totalPages - start;
    if (remaining <= 0) return totalPages;
    final perDay = (remaining / daysLeft(today)).ceil();
    return (start + perDay).clamp(0, totalPages);
  }

  bool isTodayDone(DateTime today) => page >= todayEndPage(today);

  Future<void> startPlan(int days, {DateTime? today}) async {
    await ensureLoaded();
    final now = today ?? DateTime.now();
    await _box!.putAll({
      _startKey: epochDay(now),
      _daysKey: days,
      _pageKey: 0,
      _dayKey: epochDay(now),
      _dayStartKey: 0,
    });
    notifyListeners();
  }

  /// Sets the pages finished, e.g. "I'm at page 120".
  Future<void> setPage(int value, {DateTime? today}) async {
    await ensureLoaded();
    final now = today ?? DateTime.now();
    // Pin today's start before the first change of the day.
    if (_box!.get(_dayKey) != epochDay(now)) {
      await _box!.put(_dayKey, epochDay(now));
      await _box!.put(_dayStartKey, page);
    }
    await _box!.put(_pageKey, value.clamp(0, totalPages));
    notifyListeners();
  }

  /// Marks today's portion read.
  Future<void> completeToday({DateTime? today}) =>
      setPage(todayEndPage(today ?? DateTime.now()), today: today);

  /// Counts a finished khatm and starts the same plan again.
  Future<void> finishKhatm({DateTime? today}) async {
    await ensureLoaded();
    await _box!.put(_completedKey, completedKhatms + 1);
    await startPlan(targetDays, today: today);
  }

  Future<void> clear() async {
    await ensureLoaded();
    final completed = completedKhatms;
    await _box!.clear();
    await _box!.put(_completedKey, completed);
    notifyListeners();
  }
}
