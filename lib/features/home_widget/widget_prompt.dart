import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';

import '../../core/constants/app_colors.dart';
import '../../core/services/analytics_service.dart';
import '../../core/services/home_widget_service.dart';
import '../../core/theme/app_typography.dart';
import '../../language/generated/app_localizations.dart';
import '../home/domain/entities/prayer_time.dart';
import '../onboarding/presentation/pages/onboarding_gate.dart';
import '../prayer_tracker/presentation/widgets/prayer_check_button.dart'
    show prayerLabel;
import '../../core/widgets/app_icon.dart';

/// Suggests the home screen widget once the user has seen their prayer
/// times: an in-app pitch with a live preview first, and the launcher's own
/// dialog only if they say yes. At most [maxAsks] times, [retryAfter] apart,
/// and never once a widget is placed.
class WidgetPrompt {
  WidgetPrompt._();

  static const maxAsks = 2;
  static const retryAfter = Duration(days: 3);

  static const _countKey = 'widget_prompt_count';
  static const _lastKey = 'widget_prompt_last';
  static const _addedLoggedKey = 'widget_added_logged';

  /// Whether another ask is allowed after [count] asks, the last at [last].
  @visibleForTesting
  static bool isDue({
    required int count,
    DateTime? last,
    required DateTime now,
  }) {
    if (count >= maxAsks) return false;
    if (last == null) return true;
    return now.difference(last) >= retryAfter;
  }

  /// Whether the prompt would show now (cheap enough to call at start).
  static Future<bool> shouldShow() async {
    if (!HomeWidgetService.isSupported) return false;
    final box = Hive.box(OnboardingGate.boxName);
    final service = HomeWidgetService.instance;
    if (await service.hasWidget()) {
      if (box.get(_addedLoggedKey) != true) {
        await box.put(_addedLoggedKey, true);
        AnalyticsService().trackEvent('home_widget_added');
      }
      return false;
    }
    if (!await service.canPin()) return false;
    final lastMs = box.get(_lastKey) as int?;
    return isDue(
      count: box.get(_countKey, defaultValue: 0) as int,
      last: lastMs == null ? null : DateTime.fromMillisecondsSinceEpoch(lastMs),
      now: DateTime.now(),
    );
  }

  /// Shows the pitch for [prayers] (today's times, [next] highlighted).
  static Future<void> show(
    BuildContext context, {
    required List<PrayerTime> prayers,
    required PrayerTime next,
    required String location,
  }) async {
    final box = Hive.box(OnboardingGate.boxName);
    await box.put(_countKey, (box.get(_countKey, defaultValue: 0) as int) + 1);
    await box.put(_lastKey, DateTime.now().millisecondsSinceEpoch);
    AnalyticsService().trackEvent('home_widget_prompt_shown');
    if (!context.mounted) return;
    final accepted = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: Colors.transparent,
      // The sheet draws its own background; no themed outline around it.
      shape: const RoundedRectangleBorder(),
      isScrollControlled: true,
      builder: (_) =>
          _PromptSheet(prayers: prayers, next: next, location: location),
    );
    if (accepted != true) {
      AnalyticsService().trackEvent('home_widget_prompt_later');
      return;
    }
    AnalyticsService().trackEvent('home_widget_prompt_accepted');
    final pinned = await HomeWidgetService.instance.requestPin();
    if (!pinned && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).addHomeWidgetUnsupported),
        ),
      );
    }
  }
}

class _PromptSheet extends StatelessWidget {
  const _PromptSheet({
    required this.prayers,
    required this.next,
    required this.location,
  });

  final List<PrayerTime> prayers;
  final PrayerTime next;
  final String location;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDark = AppColors.isDark(context);
    final accent = AppColors.adaptiveAccent(context);
    // Docked to the bottom edge: only the top corners are rounded.
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        border: isDark
            ? Border(
                top: BorderSide(
                  color: AppColors.softGold.withValues(alpha: .3),
                ),
              )
            : null,
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.adaptiveBorder(context),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 18),
            _WidgetPreview(prayers: prayers, next: next, location: location),
            const SizedBox(height: 20),
            Text(
              l10n.widgetPromptTitle,
              textAlign: TextAlign.center,
              style: AppTypography.screenTitle(context, size: 20),
            ),
            const SizedBox(height: 6),
            Text(
              l10n.widgetPromptBody,
              textAlign: TextAlign.center,
              style: AppTypography.body(
                context,
                color: AppColors.adaptiveSecondaryText(context),
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: accent,
                  foregroundColor: isDark
                      ? AppColors.darkBackground
                      : Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                icon: const AppIcon(Icons.add_rounded),
                label: Text(
                  l10n.widgetPromptAdd,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                onPressed: () => Navigator.pop(context, true),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(
                l10n.widgetPromptLater,
                style: TextStyle(
                  color: AppColors.adaptiveSecondaryText(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A Flutter copy of the native widget, filled with the user's own times.
class _WidgetPreview extends StatelessWidget {
  const _WidgetPreview({
    required this.prayers,
    required this.next,
    required this.location,
  });

  final List<PrayerTime> prayers;
  final PrayerTime next;
  final String location;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final format = DateFormat(l10n.hhMmA, l10n.localeName);
    final gold = AppColors.softGold;
    final left = next.time.difference(DateTime.now());
    final countdown =
        '${left.inHours}:${(left.inMinutes % 60).toString().padLeft(2, '0')}';
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.emerald, AppColors.darkBackground],
        ),
        border: Border.all(color: gold.withValues(alpha: .2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .25),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.nextPrayer,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: gold,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: .8,
                      ),
                    ),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '${prayerLabel(l10n, next.type)}  ',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          TextSpan(
                            text: format.format(next.time),
                            style: TextStyle(color: gold),
                          ),
                        ],
                      ),
                      style: const TextStyle(fontSize: 20),
                    ),
                    if (location.isNotEmpty)
                      Text(
                        location,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: .6),
                          fontSize: 11,
                        ),
                      ),
                  ],
                ),
              ),
              Text(
                countdown,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              for (final p in prayers)
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: p.type == next.type
                          ? gold.withValues(alpha: .16)
                          : Colors.transparent,
                      border: Border.all(
                        color: p.type == next.type
                            ? gold.withValues(alpha: .5)
                            : Colors.transparent,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Text(
                          prayerLabel(l10n, p.type),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: p.type == next.type
                                ? gold
                                : Colors.white.withValues(alpha: .7),
                            fontSize: 10,
                          ),
                        ),
                        FittedBox(
                          child: Text(
                            format.format(p.time),
                            style: TextStyle(
                              color: p.type == next.type ? gold : Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
