import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../core/ads/ads_service.dart';
import '../../../core/services/premium_service.dart';
import 'gallery_models.dart';

/// Premium (diamond) gallery cards opened with a rewarded ad: once watched,
/// that card can be downloaded and shared for good.
class GalleryUnlocks extends ChangeNotifier {
  GalleryUnlocks._();
  static final GalleryUnlocks instance = GalleryUnlocks._();

  static const String _boxName = 'gallery_unlocks';
  static const String _key = 'ids';

  final Set<String> _ids = {};
  Box? _box;
  Future<void>? _loading;

  Future<void> ensureLoaded() => _loading ??= _load();

  Future<void> _load() async {
    try {
      _box = await Hive.openBox(_boxName);
      _ids.addAll(((_box!.get(_key) as List?) ?? const []).whereType<String>());
      notifyListeners();
    } catch (e) {
      debugPrint('[Gallery] unlocks load failed: $e');
    }
  }

  /// Whether [card] may be downloaded and shared without an ad: a normal
  /// card, Premium, the ad gate turned off (or no ads for this user), or
  /// already opened with an ad.
  bool isOpen(GreetingCard card) =>
      !card.premium ||
      PremiumService.instance.isPremium ||
      !AdsService.instance.rewardedGalleryEnabled ||
      _ids.contains(card.id);

  /// Whether [card] shows the diamond and asks for an ad now.
  bool needsAd(GreetingCard card) => !isOpen(card);

  Future<void> unlock(GreetingCard card) async {
    if (!_ids.add(card.id)) return;
    notifyListeners();
    try {
      await (_box ?? await Hive.openBox(_boxName)).put(_key, _ids.toList());
    } catch (e) {
      debugPrint('[Gallery] unlock save failed: $e');
    }
  }
}
