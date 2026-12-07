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

/// Yearly as Play returns it: the trial offer and the base plan.
List<GooglePlayProductDetails> _yearly({bool trial = true}) =>
    GooglePlayProductDetails.fromProductDetails(
      ProductDetailsWrapper(
        description: '',
        name: 'Yearly',
        productId: PremiumService.yearlyId,
        productType: ProductType.subs,
        title: 'Yearly',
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
            offerIdToken: 'base-token',
            pricingPhases: [_phase('P1Y', 14990000, r'$14.99')],
          ),
        ],
      ),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final iap = IAPService();
  tearDown(iap.products.clear);

  test('the plan price is the base plan, the trial is its own offer', () {
    iap.products.addAll(_yearly());
    expect(iap.product(PremiumService.yearlyId)?.price, r'$14.99');
    final trial = iap.freeTrial(PremiumService.yearlyId);
    expect((trial as GooglePlayProductDetails?)?.offerToken, 'trial-token');
    expect(iap.freeTrialDays(PremiumService.yearlyId), 3);
  });

  test('no trial when Play does not offer it to this user', () {
    iap.products.addAll(_yearly(trial: false));
    expect(iap.freeTrial(PremiumService.yearlyId), isNull);
    expect(iap.freeTrialDays(PremiumService.yearlyId), isNull);
    expect(iap.product(PremiumService.yearlyId)?.price, r'$14.99');
  });

  test('monthly, yearly and the old ids grant Premium', () {
    for (final id in [
      PremiumService.monthlyId,
      PremiumService.yearlyId,
      PremiumService.legacyYearlyId,
      PremiumService.lifetimeId,
    ]) {
      expect(PremiumService.grantsPremium(id), isTrue, reason: id);
    }
    expect(PremiumService.isSubscription(PremiumService.lifetimeId), isFalse);
  });
}
