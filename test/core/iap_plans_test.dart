import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/services/iap_service.dart';
import 'package:h01_muslim_alarm/core/services/premium_service.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';

PricingPhaseWrapper _phase(String period, int micros, String price) =>
    PricingPhaseWrapper(
      billingCycleCount: micros == 0 ? 1 : 0,
      billingPeriod: period,
      formattedPrice: price,
      priceAmountMicros: micros,
      priceCurrencyCode: 'USD',
      recurrenceMode: micros == 0
          ? RecurrenceMode.finiteRecurring
          : RecurrenceMode.infiniteRecurring,
    );

/// premium_yearly as Play returns it: one entry per base plan and offer
/// (yearly + its free-trial-3d offer, monthly).
List<GooglePlayProductDetails> _premium({bool trial = true}) =>
    GooglePlayProductDetails.fromProductDetails(
      ProductDetailsWrapper(
        description: '',
        name: 'Premium',
        productId: PremiumService.subscriptionId,
        productType: ProductType.subs,
        title: 'Premium',
        subscriptionOfferDetails: [
          if (trial)
            SubscriptionOfferDetailsWrapper(
              basePlanId: 'yearly',
              offerId: 'free-trial-3d',
              offerTags: const [],
              offerIdToken: 'trial-token',
              pricingPhases: [
                _phase('P3D', 0, 'Free'),
                _phase('P1Y', 14990000, r'$14.99'),
              ],
            ),
          SubscriptionOfferDetailsWrapper(
            basePlanId: 'yearly',
            offerTags: const [],
            offerIdToken: 'yearly-token',
            pricingPhases: [_phase('P1Y', 14990000, r'$14.99')],
          ),
          SubscriptionOfferDetailsWrapper(
            basePlanId: 'monthly',
            offerTags: const [],
            offerIdToken: 'monthly-token',
            pricingPhases: [_phase('P1M', 2990000, r'$2.99')],
          ),
        ],
      ),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final iap = IAPService();
  tearDown(iap.products.clear);

  test('the plan price is the base plan, the trial is its own offer', () {
    iap.products.addAll(_premium());
    expect(iap.product(PremiumService.yearlyId)?.price, r'$14.99');
    final trial = iap.freeTrial(PremiumService.yearlyId);
    expect((trial as GooglePlayProductDetails?)?.offerToken, 'trial-token');
    expect(iap.freeTrialDays(PremiumService.yearlyId), 3);
  });

  test('each base plan has its own price and token', () {
    iap.products.addAll(_premium());
    final monthly = iap.product(PremiumService.monthlyId);
    expect(monthly?.price, r'$2.99');
    expect((monthly as GooglePlayProductDetails?)?.offerToken, 'monthly-token');
    final yearly = iap.product(PremiumService.yearlyId);
    expect((yearly as GooglePlayProductDetails?)?.offerToken, 'yearly-token');
    expect(iap.freeTrial(PremiumService.monthlyId), isNull);
  });

  test('no trial when Play does not offer it to this user', () {
    iap.products.addAll(_premium(trial: false));
    expect(iap.freeTrial(PremiumService.yearlyId), isNull);
    expect(iap.freeTrialDays(PremiumService.yearlyId), isNull);
    expect(iap.product(PremiumService.yearlyId)?.price, r'$14.99');
  });

  test('the subscription, its plans and lifetime grant Premium', () {
    for (final id in [
      PremiumService.monthlyId,
      PremiumService.yearlyId,
      PremiumService.subscriptionId,
      PremiumService.lifetimeId,
    ]) {
      expect(PremiumService.grantsPremium(id), isTrue, reason: id);
    }
    expect(PremiumService.isSubscription(PremiumService.lifetimeId), isFalse);
  });
}
