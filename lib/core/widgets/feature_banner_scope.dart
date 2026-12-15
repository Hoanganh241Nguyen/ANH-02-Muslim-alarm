import 'package:flutter/material.dart';

import '../../injection_container.dart';
import '../ads/ad_unit_ids.dart';
import '../ads/ads_service.dart';
import '../ads/base_banner_ad.dart';
import '../services/remote_config_service.dart';

/// Puts the shared feature banner under one of
/// the occasional features: Azkar, Ramadan, Khatm, Zakat, Guide, Qada.
/// With banners off (`ads_banner_on_off`) the page is shown as it is.
class FeatureBannerScope extends StatelessWidget {
  const FeatureBannerScope({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final showBanner =
        AdsService.instance.enabled &&
        sl<RemoteConfigService>().isBannerAdEnabled(ScreenAds.feature);
    if (!showBanner) return child;
    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Column(
        children: [
          // The banner below takes the bottom inset.
          Expanded(
            child: MediaQuery.removePadding(
              context: context,
              removeBottom: true,
              child: child,
            ),
          ),
          const SafeArea(
            top: false,
            child: BaseBannerAd(
              type: ScreenAds.feature,
              refreshEvery: BaseBannerAd.refreshInterval,
            ),
          ),
        ],
      ),
    );
  }
}
