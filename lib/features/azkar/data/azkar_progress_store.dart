import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

/// Today's counts in each azkar category, so leaving the reader does not lose
/// them, and whether a category was finished today.
///
/// Only today is kept: entries from earlier days are dropped when the box
/// opens, so a new day starts every category from the top.
class AzkarProgressStore extends ChangeNotifier {
  AzkarProgressStore._();

  static final AzkarProgressStore instance = AzkarProgressStore._();

  static const boxName = 'azkar_progress';

  Box? _box;
  Future<void>? _loading;

  Future<void> ensureLoaded() {
    return _loading ??= Hive.openBox(boxName).then((box) async {
      _box = box;
      await _dropOtherDays(DateTime.now());
      notifyListeners();
    });
  }

  @visibleForTesting
  void useBox(Box box) {
    _box = box;
    _loading = Future.value();
  }

  static String dayKey(DateTime d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${d.year}-${two(d.month)}-${two(d.day)}';
  }

  static String _countsKey(DateTime day, String category) =>
      '${dayKey(day)}|$category';

  static String _doneKey(DateTime day, String category) =>
      '${dayKey(day)}|$category|done';

  Future<void> _dropOtherDays(DateTime today) async {
    final prefix = '${dayKey(today)}|';
    final stale = _box!.keys
        .where((k) => k is String && !k.startsWith(prefix))
        .toList();
    if (stale.isNotEmpty) await _box!.deleteAll(stale);
  }

  /// Counts left per item for [category] today, or null when not started or
  /// when the category's length changed since they were saved.
  List<int>? remaining(String category, int itemCount, {DateTime? today}) {
    final saved = _box?.get(_countsKey(today ?? DateTime.now(), category));
    if (saved is! List || saved.length != itemCount) return null;
    return saved.cast<int>().toList();
  }

  Future<void> save(
    String category,
    List<int> remaining, {
    DateTime? today,
  }) async {
    await ensureLoaded();
    final day = today ?? DateTime.now();
    await _box!.put(_countsKey(day, category), List<int>.of(remaining));
    final done = remaining.every((r) => r == 0);
    if (done != isDone(category, today: day)) {
      await _box!.put(_doneKey(day, category), done);
      notifyListeners();
    }
  }

  bool isDone(String category, {DateTime? today}) =>
      _box?.get(_doneKey(today ?? DateTime.now(), category)) == true;

  /// Reads whether [category] was finished today without the shared box
  /// being open (from the reminders service at app start).
  static Future<bool> isDoneToday(String category) async {
    final box = await Hive.openBox(boxName);
    return box.get(_doneKey(DateTime.now(), category)) == true;
  }
}
