import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../theme/skin_controller.dart';
import 'reward_points_service.dart';

/// What a slice gives: points, more spins, or days with a locked app skin or
/// prayer bead.
enum WheelPrizeKind { points, spins, skin, bead }

/// One slice of the wheel.
class WheelPrize {
  const WheelPrize(this.kind, this.amount, {required this.percent});

  final WheelPrizeKind kind;

  /// Points, spins or days.
  final int amount;

  /// Its chance out of 100.
  final int percent;
}

/// A spin's result, already saved.
class WheelWin {
  const WheelWin({
    required this.index,
    required this.kind,
    required this.amount,
    this.item,
  });

  /// The slice in [GiftWheelService.prizes].
  final int index;

  /// What was really given: points instead of a skin or bead when the user
  /// has them all open already.
  final WheelPrizeKind kind;
  final int amount;

  /// The trial key of the skin or bead opened.
  final String? item;
}

/// The gift wheel: [welcomeSpins] free spins on the first day, then one a day,
/// and a spin plus [adPoints] fixed
/// points for each rewarded ad. Every spin wins; spins are never sold, for
/// money or points. Rules and test cases: docs/gift_wheel.md.
class GiftWheelService extends ChangeNotifier {
  GiftWheelService._();
  static final GiftWheelService instance = GiftWheelService._();

  /// The slices, clockwise from the top. The chances shown to the user are
  /// read from here too.
  static const List<WheelPrize> prizes = [
    WheelPrize(WheelPrizeKind.points, 5, percent: 25),
    WheelPrize(WheelPrizeKind.skin, 1, percent: 12),
    WheelPrize(WheelPrizeKind.points, 10, percent: 22),
    WheelPrize(WheelPrizeKind.spins, 1, percent: 15),
    WheelPrize(WheelPrizeKind.points, 20, percent: 13),
    WheelPrize(WheelPrizeKind.bead, 3, percent: 8),
    WheelPrize(WheelPrizeKind.points, 100, percent: 1),
    WheelPrize(WheelPrizeKind.skin, 3, percent: 4),
  ];

  /// Given for a skin or bead slice when none is left to open.
  static const int insteadPoints = 20;

  static const int adPoints = 10;

  /// Free spins on the first day; one on each later day.
  static const int welcomeSpins = 3;
  static const int _defaultAdsPerDay = 5;

  static int get adsPerDay {
    final remote = RewardPointsService.adsPerDayOverride();
    return remote > 0 ? remote : _defaultAdsPerDay;
  }

  static const String _boxName = 'gift_wheel';
  static const String _kState = 'state';

  /// Picks 0-99 (replaceable in tests).
  @visibleForTesting
  static int Function() roll = _random;
  static int _random() => math.Random.secure().nextInt(100);

  @visibleForTesting
  static int Function() get defaultRoll => _random;

  /// Picks one of n locked skins or beads (replaceable in tests).
  @visibleForTesting
  static int Function(int) pick = math.Random().nextInt;

  Box? _box;
  String _day = '';
  int _freeLeft = 0;

  /// [_day] is the first day with the wheel.
  bool _firstDay = false;

  /// The day Home's dialog last told about the free spins.
  String _greetedDay = '';
  int _adsToday = 0;

  /// Spins earned and not used yet: from ads and from the wheel itself.
  int _adSpins = 0;

  Future<void> load() async {
    try {
      _box = await Hive.openBox(_boxName);
      // One value, so the parts are never saved out of step.
      final state = (_box!.get(_kState) as Map?) ?? const {};
      _day = (state['day'] as String?) ?? '';
      _freeLeft =
          (state['freeLeft'] as int?) ??
          // Saved before the welcome spins came (test builds only).
          (state['freeUsed'] == false ? 1 : 0);
      _firstDay = (state['firstDay'] as bool?) ?? false;
      _greetedDay = (state['greetedDay'] as String?) ?? '';
      _adsToday = (state['adsToday'] as int?) ?? 0;
      _adSpins = (state['adSpins'] as int?) ?? 0;
    } catch (e) {
      debugPrint('[GiftWheel] load failed: $e');
    }
  }

  /// New day: the free spins and the ads come back; spins earned with ads
  /// and not used yet stay, free ones do not pile up. Only a later day counts
  /// (the clock may be moved back).
  void _rollDay() {
    final today = RewardPointsService.todayKey();
    if (_day.compareTo(today) >= 0) return;
    _firstDay = _day.isEmpty;
    _day = today;
    _freeLeft = _firstDay ? welcomeSpins : 1;
    _adsToday = 0;
    _save();
  }

  /// Free spins left today.
  int get freeSpins {
    _rollDay();
    return _freeLeft;
  }

  /// Today is the first day with the wheel: the welcome spins.
  bool get isFirstDay {
    _rollDay();
    return _firstDay;
  }

  /// Home has not told about today's free spins yet, and some are left.
  bool get greetingDue => freeSpins > 0 && _greetedDay.compareTo(_day) < 0;

  void markGreeted() {
    _rollDay();
    _greetedDay = _day;
    _save();
  }

  /// Spins that can be used now.
  int get spins => freeSpins + _adSpins;

  int get adsLeftToday {
    _rollDay();
    return (adsPerDay - _adsToday).clamp(0, adsPerDay);
  }

  /// The slice a [roll] of 0-99 falls on.
  static int prizeIndexFor(int roll) {
    var left = roll;
    for (var i = 0; i < prizes.length; i++) {
      left -= prizes[i].percent;
      if (left < 0) return i;
    }
    throw RangeError.range(roll, 0, 99, 'roll');
  }

  /// Uses one spin, a free one first, and gives its prize at once: the
  /// wheel on screen only shows what is already saved. [skins] and [beads]
  /// are the trial keys still locked; one is picked at random. Null when
  /// there is no spin left.
  WheelWin? spin({
    List<String> skins = const [],
    List<String> beads = const [],
  }) {
    if (spins == 0) return null;
    final free = _freeLeft > 0;
    if (free) {
      _freeLeft--;
    } else {
      _adSpins--;
    }
    final index = prizeIndexFor(roll());
    final prize = prizes[index];
    var kind = prize.kind;
    var amount = prize.amount;
    String? item;
    if (kind == WheelPrizeKind.skin || kind == WheelPrizeKind.bead) {
      final locked = kind == WheelPrizeKind.skin ? skins : beads;
      if (locked.isEmpty) {
        kind = WheelPrizeKind.points;
        amount = insteadPoints;
      } else {
        item = locked[pick(locked.length)];
      }
    }
    if (kind == WheelPrizeKind.spins) _adSpins += amount;
    _save();
    if (item != null) {
      SkinController.instance.startTrial(item, giftFor: Duration(days: amount));
    }
    if (kind == WheelPrizeKind.points) {
      RewardPointsService.instance.grantBonus(
        amount,
        reason: free ? 'wheel_free' : 'wheel_ad_spin',
      );
    }
    notifyListeners();
    return WheelWin(index: index, kind: kind, amount: amount, item: item);
  }

  /// A rewarded ad was watched to the end: its fixed points and a spin.
  /// Never refused: the ad is offered only while [adsLeftToday] > 0, and a
  /// watched ad must pay even if midnight passed meanwhile.
  void addAdReward() {
    _rollDay();
    _adsToday++;
    _adSpins++;
    _save();
    RewardPointsService.instance.grantBonus(adPoints, reason: 'wheel_ad');
    notifyListeners();
  }

  void _save() {
    _box?.put(_kState, {
      'day': _day,
      'freeLeft': _freeLeft,
      'firstDay': _firstDay,
      'greetedDay': _greetedDay,
      'adsToday': _adsToday,
      'adSpins': _adSpins,
    });
  }

  /// As on an ordinary new day, or on the very first with [firstDay].
  @visibleForTesting
  void reset({bool firstDay = false}) {
    _day = firstDay ? '' : RewardPointsService.todayKey();
    _freeLeft = 1;
    _firstDay = false;
    _greetedDay = '';
    _adsToday = 0;
    _adSpins = 0;
    _save();
  }
}
