import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/ads/ad_unit_ids.dart';
import '../../../../core/ads/base_banner_ad.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/holy_message_service.dart';
import '../../../../core/widgets/app_settings_button.dart';
import '../widgets/main_bottom_nav_bar.dart';
import '../../../home_widget/widget_prompt.dart';

import '../../../home/presentation/pages/home_page.dart';
import '../../../home/presentation/providers/prayer_time_provider.dart';
import '../../../qibla/presentation/pages/qibla_page.dart';
import '../../../qibla/presentation/providers/qibla_provider.dart';
import '../../../quran/presentation/pages/quran_page.dart';
import '../../../quran/presentation/provider/quran_provider.dart';
import '../../../tasbih/presentation/pages/tasbih_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomePage(),
    QiblaPage(),
    QuranPage(),
    TasbihPage(),
    AppSettingsSheet(showBackButton: false),
  ];

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final prayerTimes = context.read<PrayerTimeProvider>();
      prayerTimes.fetchPrayerTimes();
      unawaited(_showStartupPrompt(prayerTimes));
    });
  }

  /// One prompt per launch: the home widget suggestion when it is due (once
  /// the user can see their prayer times), else the daily message.
  Future<void> _showStartupPrompt(PrayerTimeProvider prayerTimes) async {
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    if (await WidgetPrompt.shouldShow() &&
        await _prayerTimesShown(prayerTimes)) {
      // Let the user take in the times before asking.
      await Future<void>.delayed(const Duration(seconds: 2));
      final next = prayerTimes.nextPrayer;
      if (!mounted ||
          _selectedIndex != 0 ||
          next == null ||
          ModalRoute.of(context)?.isCurrent != true) {
        return;
      }
      await WidgetPrompt.show(
        context,
        prayers: prayerTimes.prayerTimes,
        next: next,
        location: prayerTimes.currentAddress,
      );
      return;
    }
    if (!mounted) return;
    await HolyMessageService.instance.showDailyMessageIfNeeded(context);
  }

  /// Waits (up to 30 s) until the prayer times are on screen.
  Future<bool> _prayerTimesShown(PrayerTimeProvider prayerTimes) async {
    for (var i = 0; i < 60; i++) {
      if (!mounted) return false;
      if (prayerTimes.prayerTimes.isNotEmpty &&
          prayerTimes.nextPrayer != null) {
        return true;
      }
      await Future<void>.delayed(const Duration(milliseconds: 500));
    }
    return false;
  }

  void _onItemTapped(int index) {
    if (_selectedIndex == 2 && index != 2) {
      unawaited(context.read<QuranProvider>().stopAudio());
    }
    if (index == 1) {
      // Qibla checks location once at startup, often before the user has
      // answered the permission prompt on Home; check again on open.
      final qibla = context.read<QiblaProvider>();
      if (!qibla.isPermissionGranted) unawaited(qibla.init());
    }

    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);

    final backgroundCacheWidth =
        (mediaQuery.size.width * mediaQuery.devicePixelRatio).round();

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      extendBody: false,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              isDark
                  ? 'assets/images/bg_darkmode.webp'
                  : 'assets/images/img_background.webp',
              fit: BoxFit.cover,
              cacheWidth: backgroundCacheWidth,
              filterQuality: FilterQuality.low,
            ),
          ),
          if (isDark)
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.darkBackground.withValues(alpha: 0.18),
                ),
              ),
            ),
          Positioned.fill(
            child: RepaintBoundary(
              child: IndexedStack(index: _selectedIndex, children: _pages),
            ),
          ),
        ],
      ),
      // Keep the nav bar (and banner) above the system navigation bar /
      // gesture handle when the app draws edge-to-edge.
      bottomNavigationBar: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MainBottomNavBar(
              selectedIndex: _selectedIndex,
              onItemTapped: _onItemTapped,
            ),
            const BaseBannerAd(type: ScreenAds.home),
          ],
        ),
      ),
    );
  }
}
