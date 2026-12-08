import 'package:flutter/material.dart';

import '../ads/ad_unit_ids.dart';
import '../ads/base_banner_ad.dart';
import '../ads/prayer_screen_ads.dart';
import '../constants/app_colors.dart';
import '../theme/skin_backdrop.dart';
import '../theme/skin_controller.dart';

/// The app's patterned background (light or night), drawn behind Home and
/// the tool pages that used to be bottom-nav tabs.
class AppBackground extends StatelessWidget {
  const AppBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final cacheWidth = (mediaQuery.size.width * mediaQuery.devicePixelRatio)
        .round();
    final isDark = AppColors.isDark(context);
    // Its own layer: scrolling content on top never repaints the (blurred)
    // artwork, it is drawn once and reused every frame.
    return RepaintBoundary(
      child: isDark
          ? SkinBackdropView(
              skin: SkinController.current,
              cacheWidth: cacheWidth,
            )
          : Image.asset(
              'assets/images/img_background.webp',
              fit: BoxFit.cover,
              cacheWidth: cacheWidth,
              filterQuality: FilterQuality.low,
            ),
    );
  }
}

/// Marks a page opened from the Home toolkit, so its [AppTopBar] shows a
/// back button.
class ToolPageScope extends InheritedWidget {
  const ToolPageScope({super.key, required super.child});

  static bool of(BuildContext context) =>
      context.getInheritedWidgetOfExactType<ToolPageScope>() != null;

  @override
  bool updateShouldNotify(ToolPageScope oldWidget) => false;
}

/// A full-screen tool (Qibla, Quran, Tasbih) on the app background, with the
/// banner ad at the bottom as on Home.
class ToolPage extends StatelessWidget {
  const ToolPage({super.key, required this.child, this.prayerAds});

  final Widget child;

  /// Screens used around a prayer (Qibla, Tasbih) get the Home ad layout
  /// (native pinned at the bottom, then banner) with these placements,
  /// instead of the plain tool banner.
  final ({ScreenAds native, ScreenAds banner})? prayerAds;

  /// Pushes [page] as a tool page; completes when it is closed.
  static Future<void> open(
    BuildContext context,
    Widget page, {
    ({ScreenAds native, ScreenAds banner})? prayerAds,
  }) {
    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => ToolPage(prayerAds: prayerAds, child: page),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ads = prayerAds;
    if (ads != null) {
      return PrayerScreenAds(
        nativeType: ads.native,
        bannerType: ads.banner,
        child: Stack(
          children: [
            const Positioned.fill(child: AppBackground()),
            Positioned.fill(child: ToolPageScope(child: child)),
          ],
        ),
      );
    }
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: AppBackground()),
          Positioned.fill(child: ToolPageScope(child: child)),
        ],
      ),
      bottomNavigationBar: const SafeArea(
        top: false,
        child: BaseBannerAd(type: ScreenAds.tool),
      ),
    );
  }
}
