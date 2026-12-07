import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../injection_container.dart';
import 'analytics_service.dart';
import 'remote_config_service.dart';

/// A daily task that earns points, each counted once a day ([watchAd] up to
/// [RewardPointsService.adTasksPerDay] times).
enum DailyTask {
  /// All five prayers marked today.
  prayers(30),

  /// Two minutes reading a surah.
  quran(20),

  /// 100 tasbih counts today.
  tasbih(20),

  /// One azkar category read to the end.
  azkar(20),

  /// A short rewarded ad.
  watchAd(15);

  const DailyTask(this.points);
  final int points;
}

/// Points earned with daily tasks, spent to open a skin or tasbih bead for
/// good: the free way to everything Premium opens at once. Called points,
/// not Hasanat, since good deeds are not a currency.
class RewardPointsService extends ChangeNotifier {
  RewardPointsService._();
  static final RewardPointsService instance = RewardPointsService._();

  static const String _boxName = 'reward_points';
  static const String _kBalance = 'balance';
  static const String _kDay = 'day';
  static const String _kDone = 'done';
  static const String _kAds = 'ads';

  /// Clock for the day boundary (replaceable in tests).
  @visibleForTesting
  static DateTime Function() clock = DateTime.now;

  Box? _box;
  int _balance = 0;
  String _day = '';
  final Set<DailyTask> _done = {};
  int _adsToday = 0;

  int get balance => _balance;

  /// Rewarded ads that still earn points today (Remote Config
  /// `points_ad_task_per_day`, 0 turns the ad task off).
  static int get adTasksPerDay {
    try {
      return sl<RemoteConfigService>().pointsAdTaskPerDay;
    } catch (_) {
      return 3;
    }
  }

  int get adsLeftToday => (adTasksPerDay - _adsToday).clamp(0, 99);

  int get adsToday => _adsToday;

  Future<void> load() async {
    try {
      _box = await Hive.openBox(_boxName);
      _balance = (_box!.get(_kBalance) as int?) ?? 0;
      _day = (_box!.get(_kDay) as String?) ?? '';
      _done
        ..clear()
        ..addAll(
          ((_box!.get(_kDone) as List?) ?? const [])
              .whereType<String>()
              .map(
                (n) => DailyTask.values.where((t) => t.name == n).firstOrNull,
              )
              .whereType<DailyTask>(),
        );
      _adsToday = (_box!.get(_kAds) as int?) ?? 0;
      _rollDay();
    } catch (e) {
      debugPrint('[Points] load failed: $e');
    }
  }

  static String _key(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  /// New day: today's tasks start over.
  void _rollDay() {
    final today = _key(clock());
    if (_day == today) return;
    _day = today;
    _done.clear();
    _adsToday = 0;
    _save();
  }

  bool isDone(DailyTask task) {
    _rollDay();
    return task == DailyTask.watchAd ? adsLeftToday == 0 : _done.contains(task);
  }

  /// Marks [task] done and adds its points; false (nothing added) if it was
  /// already done today.
  bool complete(DailyTask task) {
    _rollDay();
    if (task == DailyTask.watchAd) {
      if (adsLeftToday == 0) return false;
      _adsToday++;
    } else {
      if (_done.contains(task)) return false;
      _done.add(task);
    }
    _balance += task.points;
    _save();
    _track('points_earned', {
      'task': task.name,
      'points': task.points,
      'balance': _balance,
    });
    notifyListeners();
    return true;
  }

  /// Spends [cost] points; false if there are not enough.
  bool spend(int cost, {required String item}) {
    if (cost <= 0 || _balance < cost) return false;
    _balance -= cost;
    _save();
    _track('points_spent', {'item': item, 'cost': cost, 'balance': _balance});
    notifyListeners();
    return true;
  }

  /// Debug builds only.
  void debugAdd(int points) {
    assert(kDebugMode);
    _balance += points;
    _save();
    notifyListeners();
  }

  /// Analytics never blocks earning or spending (and needs Firebase).
  static void _track(String name, Map<String, Object> params) {
    try {
      AnalyticsService().trackEvent(name, params: params);
    } catch (_) {}
  }

  void _save() {
    final box = _box;
    if (box == null) return;
    box.put(_kBalance, _balance);
    box.put(_kDay, _day);
    box.put(_kDone, [for (final t in _done) t.name]);
    box.put(_kAds, _adsToday);
  }
}
