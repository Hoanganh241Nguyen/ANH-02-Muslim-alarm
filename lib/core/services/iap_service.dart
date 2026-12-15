import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../ads/ads_service.dart';
import '../theme/skin_controller.dart';
import 'premium_service.dart';

class IAPService {
  static final IAPService _instance = IAPService._internal();
  factory IAPService() => _instance;
  IAPService._internal();

  // Looked up on use: creating it connects to Play (not in unit tests).
  InAppPurchase get _iap => InAppPurchase.instance;
  StreamSubscription<List<PurchaseDetails>>? _subscription;
  Future<void>? _initializeFuture;

  final List<ProductDetails> _products = [];
  List<ProductDetails> get products => _products;

  bool _isAvailable = false;
  bool get isAvailable => _isAvailable;

  /// Ids the Play product that unlocks every skin and bead for good may
  /// have, preferred first ('skin' in Play Console; 'skin-buy' was the name
  /// first asked for, but Play ids cannot contain '-').
  static const List<String> skinProductIds = ['skin', 'skin-buy'];

  /// Earlier id of the skin product; still honoured so old purchases
  /// restore.
  static const String legacySkinProductId = 'premium_themes';

  /// Every id to query for the skin product.
  static const Set<String> allSkinProductIds = {
    'skin',
    'skin-buy',
    legacySkinProductId,
  };

  static bool isSkinProduct(String id) => allSkinProductIds.contains(id);

  /// The skin product to sell: the first of [skinProductIds] Play returned,
  /// else the preferred id.
  String get skinProductId {
    for (final id in skinProductIds) {
      if (_products.any((p) => p.id == id)) return id;
    }
    return skinProductIds.first;
  }

  static const String _kIAPBox = 'iap_box';
  static const String _kRemoveAdsKey = 'remove_ads_purchased';

  final _purchaseController = StreamController<PurchaseDetails>.broadcast();
  Stream<PurchaseDetails> get purchaseStream => _purchaseController.stream;

  final _failureController = StreamController<PurchaseDetails>.broadcast();

  /// Purchases that failed (not ones the user cancelled).
  Stream<PurchaseDetails> get failureStream => _failureController.stream;

  /// Whether "Remove ads", the bundle or Premium was bought, read from the
  /// saved state, so it works before [initialize] has finished.
  Future<bool> isAdsRemoved() async {
    final box = await Hive.openBox(_kIAPBox);
    await PremiumService.instance.load();
    return box.get(_kRemoveAdsKey, defaultValue: false) == true ||
        PremiumService.instance.isPremium;
  }

  /// Applies what was bought before (ads off, Premium) from the saved state.
  /// Fast and offline; main() awaits it before the first ad can load.
  Future<void> applySavedPurchases() async {
    if (await isAdsRemoved()) AdsService.instance.enabled = false;
  }

  Future<void> initialize() {
    return _initializeFuture ??= _initialize();
  }

  Future<void> _initialize() async {
    // Saved purchases first: they must count even when Play does not answer.
    await applySavedPurchases();
    _isAvailable = await _checkAvailable();

    final purchaseUpdated = _iap.purchaseStream;
    _subscription = purchaseUpdated.listen(
      (purchaseDetailsList) {
        _listenToPurchaseUpdated(purchaseDetailsList);
      },
      onDone: () {
        _subscription?.cancel();
        _subscription = null;
      },
      onError: (error) {
        // Handle error
      },
    );
    if (_isAvailable) unawaited(_checkSubscription());
  }

  /// Whether Play billing answers. The plugin throws instead of saying no
  /// when its connection is gone ("BillingClient is unset").
  Future<bool> _checkAvailable() async {
    try {
      return await _iap.isAvailable();
    } catch (e) {
      debugPrint('[IAP] Billing not reachable: $e');
      return false;
    }
  }

  /// Asks Google Play whether the Premium subscription is still active and
  /// turns Premium (and the ads) back on or off to match. Offline or on a
  /// store error the saved state stays as it was.
  Future<void> _checkSubscription() async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    try {
      final addition = _iap
          .getPlatformAddition<InAppPurchaseAndroidPlatformAddition>();
      final response = await addition.queryPastPurchases();
      if (response.error != null) return;
      final active = response.pastPurchases.any(
        (p) =>
            PremiumService.isSubscription(p.productID) &&
            (p.status == PurchaseStatus.purchased ||
                p.status == PurchaseStatus.restored),
      );
      await PremiumService.instance.setSubscriptionActive(active);
      final box = await Hive.openBox(_kIAPBox);
      final removeAds = box.get(_kRemoveAdsKey, defaultValue: false) == true;
      AdsService.instance.enabled =
          !removeAds &&
          !PremiumService.instance.isPremium &&
          !const bool.fromEnvironment('NO_ADS');
    } catch (e) {
      debugPrint('[IAP] Subscription check failed: $e');
    }
  }

  Future<void> _listenToPurchaseUpdated(
    List<PurchaseDetails> purchaseDetailsList,
  ) async {
    for (var purchaseDetails in purchaseDetailsList) {
      if (purchaseDetails.status == PurchaseStatus.pending) {
        // Show pending UI
      } else {
        if (purchaseDetails.status == PurchaseStatus.error) {
          _failureController.add(purchaseDetails);
        } else if (purchaseDetails.status == PurchaseStatus.purchased ||
            purchaseDetails.status == PurchaseStatus.restored) {
          // Unlock first, so whatever listens sees the new state.
          await _handleSuccessfulPurchase(purchaseDetails);
          _purchaseController.add(purchaseDetails);
        }

        if (purchaseDetails.pendingCompletePurchase) {
          unawaited(_completePurchase(purchaseDetails));
        }
      }
    }
  }

  /// Confirms a purchase to Play, which refunds it after three days without.
  /// Tried again a few times when the billing connection is gone.
  Future<void> _completePurchase(PurchaseDetails purchase) async {
    for (final wait in const [2, 10, 30, 0]) {
      try {
        await _iap.completePurchase(purchase);
        return;
      } catch (e) {
        debugPrint('[IAP] Could not complete the purchase: $e');
        if (wait == 0) return;
        await Future<void>.delayed(Duration(seconds: wait));
      }
    }
  }

  Future<void> _handleSuccessfulPurchase(
    PurchaseDetails purchaseDetails,
  ) async {
    final box = await Hive.openBox(_kIAPBox);
    if (PremiumService.grantsPremium(purchaseDetails.productID)) {
      await PremiumService.instance.grant(purchaseDetails.productID);
      AdsService.instance.enabled = false;
    }
    if (purchaseDetails.productID == 'remove_ads' ||
        purchaseDetails.productID == 'full_bundle') {
      await box.put(_kRemoveAdsKey, true);
      AdsService.instance.enabled = false;
    }
    if (isSkinProduct(purchaseDetails.productID) ||
        purchaseDetails.productID == 'full_bundle') {
      await SkinController.instance.setPremium(true);
    }
  }

  Future<void> loadProducts(Set<String> ids) async {
    // Play may have been out of reach when the app started.
    if (!_isAvailable) _isAvailable = await _checkAvailable();
    if (!_isAvailable) {
      debugPrint('[IAP] Google Play Billing unavailable (no Play account?)');
      return;
    }

    final response = await _iap.queryProductDetails(ids);
    if (response.error != null) {
      debugPrint('[IAP] Query failed: ${response.error}');
    }
    for (final p in response.productDetails) {
      final offer = p is GooglePlayProductDetails ? _offerOf(p) : null;
      debugPrint(
        '[IAP] From Play: ${p.id}'
        '${offer == null ? '' : ' [${offer.basePlanId}/${offer.offerId ?? 'base'}]'}'
        ' = ${p.price}',
      );
    }
    if (response.notFoundIDs.isNotEmpty) {
      debugPrint('[IAP] Not in Play: ${response.notFoundIDs}');
    }
    if (response.error == null) {
      _products.clear();
      _products.addAll(response.productDetails);
    }
  }

  static SubscriptionOfferDetailsWrapper? _offerOf(GooglePlayProductDetails p) {
    final index = p.subscriptionIndex;
    final offers = p.productDetails.subscriptionOfferDetails;
    if (index == null || offers == null || index >= offers.length) return null;
    return offers[index];
  }

  /// Play entries of the Premium subscription on base plan [plan]
  /// (monthly / yearly): Play returns one entry per base plan and one per
  /// offer the user is eligible for.
  Iterable<(GooglePlayProductDetails, SubscriptionOfferDetailsWrapper)>
  _planEntries(String plan) sync* {
    for (final p in _products) {
      if (p.id != PremiumService.subscriptionId ||
          p is! GooglePlayProductDetails) {
        continue;
      }
      final offer = _offerOf(p);
      if (offer != null && offer.basePlanId == plan) yield (p, offer);
    }
  }

  /// Base plan [plan] itself (no offer): its price is the one that renews.
  /// Any other id is looked up as a one-time product.
  ProductDetails? product(String plan) {
    for (final (p, offer) in _planEntries(plan)) {
      if (offer.offerId == null) return p;
    }
    return _products.where((p) => p.id == plan).firstOrNull;
  }

  /// The free trial offer of base plan [plan] (free-trial-3d on yearly),
  /// if Play offers it to this user: Play only returns an offer to users
  /// it is eligible for, so someone who already had the trial gets none.
  ProductDetails? freeTrial(String plan) {
    for (final (p, offer) in _planEntries(plan)) {
      if (offer.offerId == null) continue;
      if (offer.pricingPhases.firstOrNull?.priceAmountMicros == 0) return p;
    }
    return null;
  }

  /// Length in days of the free trial of [id] (from its ISO 8601 period,
  /// e.g. P3D, P1W), or null when there is none.
  int? freeTrialDays(String id) {
    final trial = freeTrial(id);
    if (trial is! GooglePlayProductDetails) return null;
    final period = _offerOf(trial)?.pricingPhases.firstOrNull?.billingPeriod;
    final match = RegExp(r'^P(\d+)([DWM])$').firstMatch(period ?? '');
    if (match == null) return null;
    final n = int.parse(match.group(1)!);
    return switch (match.group(2)) {
      'W' => n * 7,
      'M' => n * 30,
      _ => n,
    };
  }

  /// Debug builds only: runs [productId] through the same success path as
  /// a real Google Play purchase (unlock, then the purchase stream that
  /// shows the result dialog), without charging anything.
  Future<void> debugSimulatePurchase(String productId) async {
    assert(kDebugMode);
    if (!kDebugMode) return;
    await _listenToPurchaseUpdated([
      PurchaseDetails(
        productID: productId,
        verificationData: PurchaseVerificationData(
          localVerificationData: '',
          serverVerificationData: '',
          source: 'debug',
        ),
        transactionDate: DateTime.now().millisecondsSinceEpoch.toString(),
        status: PurchaseStatus.purchased,
      ),
    ]);
    // A fake subscription is not on Play, so the store check at the next
    // launch would take it back: keep it as a lasting debug Premium instead.
    if (PremiumService.grantsPremium(productId)) {
      await PremiumService.instance.debugSet(true);
    }
  }

  /// Debug builds only: undoes [debugSimulatePurchase] so it can be tried
  /// again (Premium, remove ads and skins back to free).
  Future<void> debugResetPurchases() async {
    assert(kDebugMode);
    if (!kDebugMode) return;
    await PremiumService.instance.debugSet(false);
    final box = await Hive.openBox(_kIAPBox);
    await box.put(_kRemoveAdsKey, false);
    await SkinController.instance.setPremium(false);
    AdsService.instance.enabled = true;
  }

  Future<void> restorePurchases() async {
    if (!_isAvailable) return;
    try {
      await _iap.restorePurchases();
    } catch (e) {
      debugPrint('[IAP] Restore failed: $e');
    }
  }

  /// False when Play could not be reached, so its purchase sheet never
  /// opened. What happens in the sheet comes through [purchaseStream] and
  /// [failureStream].
  Future<bool> buyProduct(ProductDetails product) async {
    try {
      await _iap.buyNonConsumable(
        purchaseParam: PurchaseParam(productDetails: product),
      );
      return true;
    } catch (e) {
      debugPrint('[IAP] Could not open the purchase: $e');
      return false;
    }
  }

  void dispose() {
    _subscription?.cancel();
    _subscription = null;
    _purchaseController.close();
    _failureController.close();
  }
}
