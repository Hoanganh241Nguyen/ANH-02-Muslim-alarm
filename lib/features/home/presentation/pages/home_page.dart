import 'dart:async';

import '../../../../core/ads/home_native_overlay.dart';
import '../../../../core/ads/ad_unit_ids.dart';
import '../../../../core/ads/prayer_screen_ads.dart';

import 'package:flutter/material.dart';
import '../../../../core/constants/app_icons.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/skin_controller.dart';
import '../../../prayer_tracker/data/prayer_tracker_store.dart';
import '../../../skins/presentation/widgets/skin_shortcut_button.dart';
import '../../../prayer_tracker/presentation/pages/prayer_tracker_page.dart';
import '../../domain/entities/prayer_time.dart';
import '../../../../core/services/battery_service.dart';
import '../../../../core/widgets/app_settings_button.dart';
import '../../../../core/widgets/app_bar_scroll_hide.dart';
import '../../../../core/widgets/base_app_bar.dart';
import '../../../../language/generated/app_localizations.dart';
import '../providers/prayer_time_provider.dart';
import '../widgets/home_daily_toolkit.dart';
import '../widgets/home_explore_row.dart';
import '../widgets/home_prayer_timeline.dart';
import '../widgets/home_smart_shortcuts.dart';

part 'home_page_parts/home_battery_dialog.dart';
part 'home_page_parts/home_sections.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    AnalyticsService().trackScreenView('home_page_widget', source: 'page_init');
    _checkBatteryOptimization();
  }

  Future<void> _checkBatteryOptimization() async {
    final shouldShow = await BatteryService.shouldShowPrompt();
    await Future<void>.delayed(const Duration(milliseconds: 350));
    // Not over the Home native ad: wait until it is closed or gone.
    if (shouldShow && !await HomeNativeOverlay.waitUntilDone()) return;
    if (shouldShow && mounted && ModalRoute.of(context)?.isCurrent == true) {
      unawaited(BatteryService.snoozePrompt());
      _showBatteryOptimizationDialog();
    }
  }

  @override
  Widget build(BuildContext context) {
    final prayerProvider = context.watch<PrayerTimeProvider>();

    return AppBarScrollHide(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
                child: _buildTopBar(context),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Most used first: the next prayer with today's timeline
                        // (tap a dot to mark it, bells for reminders) and today's
                        // progress, the everyday tools, what fits the moment;
                        // occasional tools last.
                        _buildHeader(context, prayerProvider),
                        const SizedBox(height: 18),
                        _buildMainBanner(prayerProvider),
                        const SizedBox(height: 12),
                        if (prayerProvider.prayerTimes.isEmpty &&
                            prayerProvider.isLoading)
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 28),
                            child: Center(
                              child: CircularProgressIndicator(
                                color: AppColors.emerald,
                              ),
                            ),
                          )
                        else if (prayerProvider.prayerTimes.isEmpty)
                          _buildPrayerTimesEmptyState(context)
                        else
                          _buildTrackerStrip(),
                        const SizedBox(height: 22),
                        const HomeDailyToolkit(),
                        const SizedBox(height: 22),
                        HomeSmartShortcuts(prayers: prayerProvider.prayerTimes),
                        const SizedBox(height: 25),
                        const HomeExploreRow(),
                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
