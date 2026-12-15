import 'location_picker_page.dart';
import 'prayer_alarm_page.dart';
import '../../../holy_message/exit_message_scope.dart';
import '../../../../core/ads/ad_unit_ids.dart';
import '../../../../core/ads/prayer_screen_ads.dart';

import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import '../../../../core/constants/app_icons.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/alarm_health.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/theme/skin_controller.dart';
import '../../../skins/presentation/widgets/gift_wheel_button.dart';
import '../../../skins/presentation/widgets/skin_shortcut_button.dart';
import '../../../prayer_tracker/presentation/pages/prayer_tracker_page.dart';
import '../../../../core/widgets/app_settings_button.dart';
import '../../../../core/widgets/app_bar_scroll_hide.dart';
import '../../../../core/widgets/base_app_bar.dart';
import '../../../../core/widgets/issue_badge.dart';
import '../../../../language/generated/app_localizations.dart';
import '../providers/prayer_time_provider.dart';
import '../widgets/home_daily_toolkit.dart';
import '../widgets/home_prayer_timeline.dart';
import '../widgets/home_clock.dart';
import '../widgets/prayed_today_card.dart';
import '../widgets/home_smart_shortcuts.dart';
import '../../../../core/offline/offline_gate.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/scroll_fade.dart';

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
    // Startup prompts (location, battery...) run one at a time from
    // MainPage's startup queue.
  }

  @override
  Widget build(BuildContext context) {
    final prayerProvider = context.watch<PrayerTimeProvider>();

    return AppBarScrollHide(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        // No top SafeArea: the top bar carries the status bar / camera
        // inset itself and folds it away with the bar on scroll, so the
        // content then runs up to the screen edge instead of being cut off
        // under an empty band.
        body: SafeArea(
          top: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildTopBar(context, prayerProvider),
              const _OfflineBanner(),
              Expanded(
                child: ScrollFade(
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
                          _buildHeader(),
                          const SizedBox(height: 12),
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
                          HomeSmartShortcuts(
                            prayers: prayerProvider.prayerTimes,
                          ),
                          if (kDebugMode) const _AdhanDebugButton(),
                          const SizedBox(height: 30),
                        ],
                      ),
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

/// Debug builds only: the adhan screen at once, with its sound and working
/// buttons ("vibrate only" and snooze really apply to Maghrib).
class _AdhanDebugButton extends StatelessWidget {
  const _AdhanDebugButton();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 22),
    child: SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        icon: const Icon(Icons.bug_report_rounded, size: 18),
        label: const Text('DEBUG: Adhan screen'),
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => PrayerAlarmPage(
              prayerName: 'Maghrib',
              quote: AppLocalizations.of(context).prayerAlarmDefaultQuote,
            ),
          ),
        ),
      ),
    ),
  );
}

/// A slim strip under the top bar while offline mode limits the app.
class _OfflineBanner extends StatelessWidget {
  const _OfflineBanner();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: OfflineGate.instance.online,
      builder: (context, _, _) {
        if (!OfflineGate.instance.gating) return const SizedBox.shrink();
        final accent = AppColors.adaptiveAccent(context);
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: .12),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: accent.withValues(alpha: .35)),
            ),
            child: Row(
              children: [
                AppIcon(Icons.cloud_off_rounded, size: 18, color: accent),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    AppLocalizations.of(context).offlineBanner,
                    style: TextStyle(
                      color: accent,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
