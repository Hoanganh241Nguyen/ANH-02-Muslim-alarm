import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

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

  /// Invite a friend (Settings > Invite friends: the share sheet opened).
  invite(50),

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
  static const String _kGiftDay = 'gift_day';
  static const String _kGiftsClaimed = 'gifts_claimed';

  /// The daily gift: one a day, the same fixed amounts for everyone and all
  /// shown up front (no chance involved). Starts over after the last one; a
  /// missed day does not go back to the first.
  static const dailyGifts = [10, 10, 15, 15, 20, 20, 60];

  /// Clock for the day boundary (replaceable in tests).
  @visibleForTesting
  static DateTime Function() clock = DateTime.now;

  Box? _box;
  int _balance = 0;
  String _day = '';
  final Set<DailyTask> _done = {};
  int _adsToday = 0;
  String _giftDay = '';
  int _giftsClaimed = 0;

  int get balance => _balance;

  final StreamController<DailyTask> _earned =
      StreamController<DailyTask>.broadcast();

  /// Each task just completed (its points already added), so the app can
  /// say so wherever the user is.
  Stream<DailyTask> get earned => _earned.stream;

  /// Rewarded ads a day that earn points.
  static int get adTasksPerDay {
    final remote = adsPerDayOverride();
    return remote > 0 ? remote : RemoteConfigService.pointsAdTaskPerDay;
  }

  /// `points_ads_per_day` from Remote Config, 0 = the built-in number (set
  /// in main; shared with the gift wheel).
  static int Function() adsPerDayOverride = () => 0;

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
      _giftDay = (_box!.get(_kGiftDay) as String?) ?? '';
      _giftsClaimed = (_box!.get(_kGiftsClaimed) as int?) ?? 0;
      _rollDay();
    } catch (e) {
      debugPrint('[Points] load failed: $e');
    }
  }

  static String _key(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  /// Today as yyyy-mm-dd, so days compare as text.
  static String todayKey() => _key(clock());

  /// New day: today's tasks start over. Only a later day counts, so moving
  /// the phone's clock back and forth does not pay the same day twice.
  void _rollDay() {
    final today = todayKey();
    if (_day.compareTo(today) >= 0) return;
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
    _earned.add(task);
    return true;
  }

  /// Today's gift has not been claimed yet.
  bool get dailyGiftReady => _giftDay.compareTo(todayKey()) < 0;

  /// Gifts claimed in the current round of [dailyGifts]; the full round
  /// stays shown until the next day starts a new one.
  int get dailyGiftsClaimed {
    final inRound = _giftsClaimed % dailyGifts.length;
    return inRound == 0 && _giftsClaimed > 0 && !dailyGiftReady
        ? dailyGifts.length
        : inRound;
  }

  /// Claims today's gift; the points added, 0 if already claimed today.
  int claimDailyGift() {
    if (!dailyGiftReady) return 0;
    final index = _giftsClaimed % dailyGifts.length;
    _giftDay = todayKey();
    _giftsClaimed++;
    grantBonus(dailyGifts[index], reason: 'daily_gift_${index + 1}');
    return dailyGifts[index];
  }

  /// Points not tied to a daily task (a friend's invite welcome gift).
  void grantBonus(int points, {required String reason}) {
    if (points <= 0) return;
    _balance += points;
    _save();
    _track('points_earned', {
      'task': reason,
      'points': points,
      'balance': _balance,
    });
    notifyListeners();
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
    box.put(_kGiftDay, _giftDay);
    box.put(_kGiftsClaimed, _giftsClaimed);
  }
}
