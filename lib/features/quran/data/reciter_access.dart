import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'reciters.dart';

/// Who may recite: the free reciters (Alafasy by default) for everyone,
/// any reciter for Premium, and any other one for [unlockDuration] after a
/// rewarded ad. Previews stay free for all.
///
/// Existing users already on a now-locked reciter keep it for [graceDuration]
/// first (see [init]). Turning `rewarded_reciter_on_off` off, or ads being
/// off (Premium, "remove ads"), opens every reciter: never a dead end.
class ReciterAccess extends ChangeNotifier {
  ReciterAccess._();
  static final ReciterAccess instance = ReciterAccess._();

  static const _boxName = 'reciter_access';
  static const _kGraceGiven = 'grace_given';
  static const graceDuration = Duration(days: 7);

  /// Set from main (Remote Config / Premium / ads state); overridable in
  /// tests.
  bool Function() isPremium = () => false;
  bool Function() gatingOn = () => false;
  Set<String> Function() freeIds = () => const {'alafasy'};
  Duration unlockDuration = const Duration(hours: 24);
  DateTime Function() clock = DateTime.now;

  Box? _box;
  final Map<String, DateTime> _until = {};

  /// Loads the unlocks; on the first run with gating, gives the reciter in
  /// use ([currentId]) [graceDuration] if it is a locked one.
  Future<void> init({String? currentId}) async {
    try {
      _box = await Hive.openBox(_boxName);
      _until.clear();
      for (final key in _box!.keys) {
        final v = _box!.get(key);
        if (key is String && key != _kGraceGiven && v is int) {
          _until[key] = DateTime.fromMillisecondsSinceEpoch(v);
        }
      }
      if (_box!.get(_kGraceGiven) != true && gatingOn()) {
        await _box!.put(_kGraceGiven, true);
        if (currentId != null && !_isFree(currentId) && !isPremium()) {
          await _grant(currentId, graceDuration);
        }
      }
    } catch (e) {
      debugPrint('[ReciterAccess] init failed: $e');
    }
  }

  bool _isFree(String id) => freeIds().contains(id);

  /// Whether [reciter] needs Premium or an ad at all (shows the lock).
  bool isLocked(Reciter reciter) => !isUnlocked(reciter);

  bool isUnlocked(Reciter reciter) =>
      !gatingOn() ||
      isPremium() ||
      _isFree(reciter.id) ||
      (unlockedUntil(reciter) != null);

  /// End of the ad (or grace) unlock of [reciter] while it lasts.
  DateTime? unlockedUntil(Reciter reciter) {
    final until = _until[reciter.id];
    return until != null && until.isAfter(clock()) ? until : null;
  }

  /// A rewarded ad was watched for [reciter].
  Future<void> unlock(Reciter reciter) => _grant(reciter.id, unlockDuration);

  Future<void> _grant(String id, Duration duration) async {
    final until = clock().add(duration);
    _until[id] = until;
    notifyListeners();
    try {
      await _box?.put(id, until.millisecondsSinceEpoch);
    } catch (_) {}
  }

  /// The reciter to recite with: [reciter] while allowed, else the first
  /// free one.
  Reciter allowedOr(Reciter reciter) {
    if (isUnlocked(reciter)) return reciter;
    final free = freeIds();
    return Reciters.all.firstWhere(
      (r) => free.contains(r.id),
      orElse: () => Reciters.alafasy,
    );
  }
}
