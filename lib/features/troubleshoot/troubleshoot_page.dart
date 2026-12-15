import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart' show Geolocator;
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/prayer_alarm/prayer_alarm_service.dart';
import '../../core/services/alarm_health.dart';
import '../../core/services/analytics_service.dart';
import '../../core/services/battery_service.dart';
import '../../core/services/notification_service.dart';
import '../../core/widgets/app_icon.dart';
import '../../core/widgets/base_app_bar.dart';
import '../../core/widgets/issue_badge.dart';
import '../../core/widgets/tool_page.dart';
import '../../language/generated/app_localizations.dart';
import '../home/domain/entities/prayer_time.dart';
import '../home/presentation/providers/prayer_time_provider.dart';
import '../../core/widgets/scroll_fade.dart';

/// Why the adhan may come late or not at all on this phone, each with a
/// button that fixes it. See docs/prayer_alert.md.
class TroubleshootPage extends StatefulWidget {
  const TroubleshootPage({super.key});

  static Future<void> open(BuildContext context) {
    AnalyticsService().trackButtonTap('main_settings', 'troubleshoot');
    return Navigator.of(
      context,
    ).push<void>(MaterialPageRoute(builder: (_) => const TroubleshootPage()));
  }

  @override
  State<TroubleshootPage> createState() => _TroubleshootPageState();
}

class _TroubleshootPageState extends State<TroubleshootPage> {
  bool _fixing = false;

  Future<void> _fix(AlarmCheck check) async {
    // One system screen at a time.
    if (_fixing) return;
    _fixing = true;
    AnalyticsService().trackButtonTap('troubleshoot', 'fix_${check.name}');
    final prayers = context.read<PrayerTimeProvider>();
    final notifications = NotificationService();
    try {
      switch (check) {
        case AlarmCheck.adhanOn:
          await prayers.setAllSoundStatuses(SoundStatus.ring);
        case AlarmCheck.prayerTimes:
          await prayers.resolveLocationIssue();
        case AlarmCheck.notifications:
          final asked = Stopwatch()..start();
          await notifications.requestPermissions();
          // The system asks only once or twice; later it answers no at once,
          // without a dialog, and only its settings help.
          if (asked.elapsedMilliseconds < 700 &&
              !await notifications.areNotificationsEnabled()) {
            await NotificationService.openSettingsAndWait(
              Geolocator.openAppSettings,
            );
          }
        case AlarmCheck.exactAlarm:
          await NotificationService.openSettingsAndWait(
            PrayerAlarmService().requestExactAlarmPermission,
          );
          // The alarms already set are still the late kind: set them again.
          if (await notifications.canScheduleExactAlarms()) {
            await prayers.fetchPrayerTimes(askPermission: false);
          }
        case AlarmCheck.fullScreen:
          await notifications.openFullScreenSettings();
        case AlarmCheck.overlay:
          await notifications.openOverlaySettings();
        case AlarmCheck.battery:
          await BatteryService.requestIgnoreBatteryOptimizations();
      }
    } catch (e) {
      debugPrint('Could not fix ${check.name}: $e');
    } finally {
      _fixing = false;
    }
    await AlarmHealth.instance.refresh();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          const Positioned.fill(child: AppBackground()),
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                AppTopBar(
                  title: l10n.troubleshootTitle,
                  leading: const AppBackButton(),
                ),
                Expanded(
                  child: AlarmHealthBuilder(
                    builder: (context, issues) => ScrollFade(
                      child: ListView(
                        padding: EdgeInsets.fromLTRB(
                          20,
                          8,
                          20,
                          24 + MediaQuery.paddingOf(context).bottom,
                        ),
                        children: [
                          _Summary(issues: issues.length),
                          for (final check in issues)
                            _IssueCard(check: check, onFix: () => _fix(check)),
                          _Passed([
                            for (final check in AlarmHealth.checks)
                              if (!issues.contains(check)) check,
                          ]),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

({IconData icon, String ok, String issue, String why, String action}) _look(
  AlarmCheck check,
  AppLocalizations l10n,
) => switch (check) {
  AlarmCheck.adhanOn => (
    icon: Icons.mosque_rounded,
    ok: l10n.troubleshootAdhanOk,
    issue: l10n.troubleshootAdhanIssue,
    why: l10n.troubleshootAdhanWhy,
    action: l10n.troubleshootTurnOn,
  ),
  AlarmCheck.prayerTimes => (
    icon: Icons.schedule_rounded,
    ok: l10n.troubleshootTimesOk,
    issue: l10n.troubleshootTimesIssue,
    why: l10n.troubleshootTimesWhy,
    action: l10n.troubleshootFix,
  ),
  AlarmCheck.notifications => (
    icon: Icons.notifications_rounded,
    ok: l10n.troubleshootNotificationsOk,
    issue: l10n.troubleshootNotificationsIssue,
    why: l10n.troubleshootNotificationsWhy,
    action: l10n.troubleshootTurnOn,
  ),
  AlarmCheck.exactAlarm => (
    icon: Icons.alarm_rounded,
    ok: l10n.troubleshootExactOk,
    issue: l10n.troubleshootExactIssue,
    why: l10n.troubleshootExactWhy,
    action: l10n.troubleshootTurnOn,
  ),
  AlarmCheck.fullScreen => (
    icon: Icons.smartphone_rounded,
    ok: l10n.troubleshootFullScreenOk,
    issue: l10n.troubleshootFullScreenIssue,
    why: l10n.troubleshootFullScreenWhy,
    action: l10n.troubleshootTurnOn,
  ),
  AlarmCheck.overlay => (
    icon: Icons.layers_rounded,
    ok: l10n.troubleshootOverlayOk,
    issue: l10n.troubleshootOverlayIssue,
    why: l10n.troubleshootOverlayWhy,
    action: l10n.troubleshootTurnOn,
  ),
  AlarmCheck.battery => (
    icon: Icons.battery_alert_rounded,
    ok: l10n.troubleshootBatteryOk,
    issue: l10n.troubleshootBatteryIssue,
    why: l10n.troubleshootBatteryWhy,
    action: l10n.troubleshootFix,
  ),
};

BoxDecoration _cardOf(BuildContext context, {Color? edge}) => BoxDecoration(
  color: AppColors.adaptiveCard(context, lightAlpha: .86),
  borderRadius: BorderRadius.circular(24),
  border: Border.all(color: edge ?? AppColors.softGold.withValues(alpha: .18)),
);

class _Disc extends StatelessWidget {
  const _Disc({required this.icon, required this.color, this.size = 42});

  final IconData icon;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: color.withValues(alpha: .18),
    ),
    child: AppIcon(icon, color: color, size: size * .52),
  );
}

/// How many problems there are, or that all is well.
class _Summary extends StatelessWidget {
  const _Summary({required this.issues});

  final int issues;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final ink = AppColors.adaptiveInk(context);
    final well = issues == 0;
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 4, 4, 20),
      child: Row(
        children: [
          _Disc(
            icon: well ? Icons.verified_rounded : Icons.build_rounded,
            color: well ? AppColors.successGreen : AppColors.softGold,
            size: 56,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  well
                      ? l10n.troubleshootAllGood
                      : l10n.troubleshootIssues(issues),
                  style: TextStyle(
                    color: ink,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  well
                      ? l10n.troubleshootAllGoodBody
                      : l10n.troubleshootIssuesBody,
                  style: TextStyle(
                    color: ink.withValues(alpha: .7),
                    fontSize: 14,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _IssueCard extends StatelessWidget {
  const _IssueCard({required this.check, required this.onFix});

  final AlarmCheck check;
  final VoidCallback onFix;

  @override
  Widget build(BuildContext context) {
    final look = _look(check, AppLocalizations.of(context));
    final ink = AppColors.adaptiveInk(context);
    return Container(
      key: ValueKey(check),
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: _cardOf(context, edge: IssueBadge.red.withValues(alpha: .55)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Disc(icon: look.icon, color: const Color(0xFFFF8A8D)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  look.issue,
                  style: TextStyle(
                    color: ink,
                    fontSize: 16,
                    height: 1.3,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  look.why,
                  style: TextStyle(
                    color: ink.withValues(alpha: .7),
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: onFix,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.softGold,
                    foregroundColor: AppColors.darkBackground,
                    minimumSize: const Size(96, 44),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                  ),
                  child: Text(
                    look.action,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// What already works, together in one quiet card.
class _Passed extends StatelessWidget {
  const _Passed(this.checks);

  final List<AlarmCheck> checks;

  @override
  Widget build(BuildContext context) {
    if (checks.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final ink = AppColors.adaptiveInk(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: _cardOf(context),
      child: Column(
        children: [
          for (final check in checks)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 11),
              child: Row(
                children: [
                  const AppIcon(
                    Icons.check_circle_rounded,
                    color: AppColors.successGreen,
                    size: 22,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      _look(check, l10n).ok,
                      style: TextStyle(
                        color: ink.withValues(alpha: .9),
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
