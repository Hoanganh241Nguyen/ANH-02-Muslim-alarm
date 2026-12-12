import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../features/onboarding/presentation/pages/onboarding_gate.dart';
import '../../language/generated/app_localizations.dart';
import '../constants/app_colors.dart';
import '../services/analytics_service.dart';
import '../services/notification_service.dart';
import '../widgets/app_icon.dart';

/// Explains, then asks for, what the adhan screen needs to show by itself:
/// full-screen alarms and "display over other apps". Never in the first
/// session; at most [_maxTimes] times, [_gap] apart.
class AlarmDisplayPrompt {
  AlarmDisplayPrompt._();

  static const _countKey = 'alarm_display_prompt_count';
  static const _lastKey = 'alarm_display_prompt_last';
  static const _maxTimes = 3;
  static const _gap = Duration(days: 3);

  static Future<bool> shouldShow() async {
    final box = await Hive.openBox(OnboardingGate.boxName);
    final count = box.get(_countKey, defaultValue: 0) as int;
    if (count >= _maxTimes) return false;
    final last = box.get(_lastKey) as int?;
    if (last != null &&
        DateTime.now().difference(DateTime.fromMillisecondsSinceEpoch(last)) <
            _gap) {
      return false;
    }
    final service = NotificationService();
    if (!await service.areNotificationsEnabled()) return false;
    return service.needsAlarmDisplayPermissions();
  }

  static Future<void> show(BuildContext context) async {
    final box = await Hive.openBox(OnboardingGate.boxName);
    await box.put(_countKey, (box.get(_countKey, defaultValue: 0) as int) + 1);
    await box.put(_lastKey, DateTime.now().millisecondsSinceEpoch);
    if (!context.mounted) return;
    AnalyticsService().trackEvent('alarm_display_prompt_show');
    final l10n = AppLocalizations.of(context);
    final accent = AppColors.adaptiveAccent(context);
    final allow = await showDialog<bool>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: .6),
      builder: (context) => AlertDialog(
        icon: AppIcon(Icons.mosque_rounded, color: accent, size: 36),
        title: Text(l10n.alarmDisplayPromptTitle, textAlign: TextAlign.center),
        content: Text(l10n.alarmDisplayPromptBody, textAlign: TextAlign.center),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.alarmDisplayPromptLater),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.alarmDisplayPromptAllow),
          ),
        ],
      ),
    );
    AnalyticsService().trackButtonTap(
      'alarm_display_prompt',
      allow == true ? 'allow' : 'later',
    );
    if (allow == true) {
      await NotificationService().requestAlarmDisplayPermissions();
    }
  }
}
