import 'package:flutter/material.dart';

import '../ads/ad_unit_ids.dart';
import '../ads/base_banner_ad.dart';
import '../ads/prayer_screen_ads.dart';
import '../constants/app_colors.dart';
import '../theme/skin_backdrop.dart';
import '../theme/skin_controller.dart';
import '../../features/holy_message/exit_message_scope.dart';

/// The app's patterned background (light or night), drawn behind Home and
/// the tool pages that used to be bottom-nav tabs.
/// Lays [child] out at the size of the whole screen, pinned to the top,
/// whatever room its parent has. A page's body gets shorter when a bottom
/// banner (Scaffold.bottomNavigationBar) or native comes in; a background
/// sized to the body was then scaled and re-centred, so the artwork jumped
/// up. Sized to the screen it stays still and the ad just covers its
/// bottom.
class ScreenSizedBackdrop extends StatelessWidget {
  const ScreenSizedBackdrop({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    return ClipRect(
      child: OverflowBox(
        alignment: Alignment.topCenter,
        minWidth: screen.width,
        maxWidth: screen.width,
        minHeight: screen.height,
        maxHeight: screen.height,
        child: child,
      ),
    );
  }
}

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
      child: ScreenSizedBackdrop(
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

  /// Qibla, Tasbih and the Quran list get the Home ad layout
  /// (native pinned at the bottom, then banner) with these placements,
  /// instead of the plain tool banner.
  final ({ScreenAds native, ScreenAds banner})? prayerAds;

  /// Pushes [page] as a tool page; completes when it is closed. With
  /// [exitMessage] (the screen's name) leaving it shows the reminder first.
  static Future<void> open(
    BuildContext context,
    Widget page, {
    ({ScreenAds native, ScreenAds banner})? prayerAds,
    String? exitMessage,
  }) {
    final tool = ToolPage(prayerAds: prayerAds, child: page);
    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => exitMessage == null
            ? tool
            : ExitMessageScope(screen: exitMessage, child: tool),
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
        child: BaseBannerAd(
          type: ScreenAds.tool,
          refreshEvery: BaseBannerAd.refreshInterval,
        ),
      ),
    );
  }
}
