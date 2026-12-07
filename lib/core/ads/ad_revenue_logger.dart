import 'dart:async';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../../injection_container.dart';
import '../services/remote_config_service.dart';

/// Impression-level ad revenue (AdMob paid events) sent to Firebase, so ad
/// LTV can be measured per user / country / install cohort and imported into
/// Google Ads for value-based (tROAS) UA campaigns.
///
/// Always logs the custom event `ad_revenue`. It never collides with the
/// `ad_impression` event Firebase logs on its own once AdMob is linked to
/// the Firebase project. If AdMob is NOT linked, turn on the Remote Config
/// switch `log_ad_impression_manual` to also send the standard
/// `ad_impression` (do not turn it on with linking, or revenue doubles).
class AdRevenueLogger {
  AdRevenueLogger._();

  /// For [BannerAdListener] / [NativeAdListener] `onPaidEvent`, and the
  /// `onPaidEvent` property of full screen ads.
  static OnPaidEventCallback callback({
    required String format,
    required String placement,
  }) {
    return (ad, valueMicros, precision, currencyCode) => log(
      ad: ad,
      valueMicros: valueMicros,
      precision: precision,
      currencyCode: currencyCode,
      format: format,
      placement: placement,
    );
  }

  static void log({
    required Ad ad,
    required double valueMicros,
    required PrecisionType precision,
    required String currencyCode,
    required String format,
    required String placement,
  }) {
    final value = valueMicros / 1000000;
    final source =
        ad.responseInfo?.loadedAdapterResponseInfo?.adSourceName ?? 'unknown';
    final currency = currencyCode.isEmpty ? 'USD' : currencyCode;
    if (kDebugMode) {
      debugPrint(
        '[AdRevenue] $format/$placement value=$value $currency '
        'precision=${precision.name} source=$source',
      );
    }
    final analytics = FirebaseAnalytics.instance;
    unawaited(
      analytics
          .logEvent(
            name: 'ad_revenue',
            parameters: {
              'value': value,
              'currency': currency,
              'ad_platform': 'admob',
              'ad_source': source,
              'ad_format': format,
              'ad_unit_name': ad.adUnitId,
              'placement': placement,
              'precision': precision.name,
            },
          )
          .catchError((Object _) {}),
    );
    if (_manualAdImpression) {
      unawaited(
        analytics
            .logAdImpression(
              adPlatform: 'admob',
              adSource: source,
              adFormat: format,
              adUnitName: ad.adUnitId,
              value: value,
              currency: currency,
            )
            .catchError((Object _) {}),
      );
    }
  }

  static bool get _manualAdImpression {
    try {
      return sl<RemoteConfigService>().logAdImpressionManual;
    } catch (_) {
      return false;
    }
  }
}
