import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

/// Quran Pro Premium: one purchase that opens every paid feature (no ads,
/// all skins, downloading the whole Quran audio, unlimited offline surahs).
///
/// Sold as one Play subscription, [subscriptionId], with two base plans,
/// [monthlyId] and [yearlyId] (yearly has the `free-trial-3d` offer). The
/// older `premium_lifetime` and `full_bundle` purchases count as lifetime.
/// The state is saved in the IAP box so it holds offline and before the
/// store answers. IAPService re-checks the subscription with Google Play on
/// each launch and turns it off once it has lapsed.
class PremiumService {
  PremiumService._();
  static final PremiumService instance = PremiumService._();

  /// The Play subscription product (Play Console: premium_yearly).
  static const String subscriptionId = 'premium_yearly';

  /// Its base plans: the paywall's two choices.
  static const String monthlyId = 'monthly';
  static const String yearlyId = 'yearly';
  static const String lifetimeId = 'premium_lifetime';
  static const String _bundleId = 'full_bundle';

  /// Ids to query from the store.
  static const Set<String> productIds = {subscriptionId};

  /// Grant Premium while Play says they are active: purchases carry
  /// [subscriptionId]; the paywall refers to plans by base plan id.
  static const Set<String> subscriptionIds = {
    subscriptionId,
    monthlyId,
    yearlyId,
  };

  static bool isSubscription(String id) => subscriptionIds.contains(id);

  /// Whether buying [id] grants Premium.
  static bool grantsPremium(String id) =>
      isSubscription(id) || id == lifetimeId || id == _bundleId;

  static const String _boxName = 'iap_box';
  static const String _kLifetime = 'premium_lifetime_owned';
  static const String _kSubscription = 'premium_subscription_active';

  /// True while the user has Premium; listen to update the UI at once.
  final ValueNotifier<bool> active = ValueNotifier(false);

  bool get isPremium => active.value;

  bool _lifetime = false;
  bool _subscription = false;
  bool _loaded = false;

  /// Reads the saved state. Safe to call more than once.
  Future<void> load() async {
    if (_loaded) return;
    final box = await Hive.openBox(_boxName);
    _lifetime = box.get(_kLifetime) == true;
    _subscription = box.get(_kSubscription) == true;
    _loaded = true;
    _publish();
  }

  /// A purchase or restore of [productId] went through.
  Future<void> grant(String productId) async {
    final box = await Hive.openBox(_boxName);
    if (isSubscription(productId)) {
      _subscription = true;
      await box.put(_kSubscription, true);
    } else {
      _lifetime = true;
      await box.put(_kLifetime, true);
    }
    _publish();
  }

  /// What Google Play says about the Premium subscriptions right now.
  Future<void> setSubscriptionActive(bool value) async {
    if (_subscription == value) return;
    _subscription = value;
    final box = await Hive.openBox(_boxName);
    await box.put(_kSubscription, value);
    _publish();
  }

  /// Debug builds only: turn Premium on or off to test the paid features
  /// without a store purchase.
  Future<void> debugSet(bool value) async {
    assert(kDebugMode);
    final box = await Hive.openBox(_boxName);
    _lifetime = value;
    _subscription = false;
    await box.put(_kLifetime, value);
    await box.put(_kSubscription, false);
    _publish();
  }

  void _publish() => active.value = _lifetime || _subscription;
}
