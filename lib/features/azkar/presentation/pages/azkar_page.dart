import 'package:flutter/material.dart';
import '../../../../core/ads/ad_unit_ids.dart';
import '../../../../core/ads/inline_native_slots.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/services/islamic_reminders_service.dart';
import '../../../../core/services/notification_service.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/feature_scaffold.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../onboarding/presentation/pages/onboarding_gate.dart';
import '../../data/azkar_progress_store.dart';
import '../../data/azkar_repository.dart';
import 'azkar_reader_page.dart';
import '../../../../core/widgets/base_app_bar.dart';

/// Categories of remembrance; the morning and evening ones come first.
class AzkarPage extends StatefulWidget {
  const AzkarPage({super.key});

  @override
  State<AzkarPage> createState() => _AzkarPageState();
}

class _AzkarPageState extends State<AzkarPage> {
  late final Future<List<AzkarCategory>> _categories;

  @override
  void initState() {
    super.initState();
    AnalyticsService().trackScreenView('azkar', source: 'home');
    _categories = AzkarRepository.instance.load();
  }

  /// A native after the 1st category, then after every this many more
  /// (at most 3).
  static const _adEvery = 7;

  void _open(AzkarCategory category) {
    AnalyticsService().trackButtonTap('azkar', 'open_${category.key}');
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => AzkarReaderPage(category: category)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return FeatureScaffold(
      title: l10n.azkarTitle,
      subtitle: l10n.azkarSubtitle,
      body: FutureBuilder<List<AzkarCategory>>(
        future: _categories,
        builder: (context, snapshot) {
          final categories = snapshot.data;
          if (categories == null) {
            return const Center(child: CircularProgressIndicator());
          }
          final featured = categories.take(2).toList();
          final rest = categories.skip(2).where((c) => !c.isQuranDua).toList();
          final quranDuas = categories.where((c) => c.isQuranDua).toList();
          return ListView(
            padding: EdgeInsets.fromLTRB(
              20,
              AppBaseAppBar.bodyInset(context) + 16,
              20,
              28,
            ),
            children: [
              Row(
                children: [
                  for (final c in featured) ...[
                    Expanded(
                      child: _FeaturedTile(category: c, onTap: () => _open(c)),
                    ),
                    if (c != featured.last) const SizedBox(width: 12),
                  ],
                ],
              ),
              const SizedBox(height: 12),
              const _ReminderCard(),
              const SizedBox(height: 18),
              for (final (i, c) in [...rest, ...quranDuas].indexed) ...[
                if (i >= 1 &&
                    (i - 1) % _adEvery == 0 &&
                    (i - 1) ~/ _adEvery < 3)
                  const InlineNativeCard(
                    type: ScreenAds.azkarList,
                    margin: EdgeInsets.only(bottom: 10),
                  ),
                if (quranDuas.isNotEmpty && c == quranDuas.first) ...[
                  const SizedBox(height: 10),
                  Text(
                    l10n.azkarQuranDuas,
                    style: AppTypography.body(
                      context,
                      size: 16,
                      weight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.azkarQuranDuasNote,
                    style: AppTypography.caption(context),
                  ),
                  const SizedBox(height: 10),
                ],
                FeatureCard(
                  padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
                  onTap: () => _open(c),
                  child: Row(
                    children: [
                      FeatureIcon(c.icon),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              c.title(l10n),
                              style: AppTypography.body(
                                context,
                                size: 14,
                                weight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              l10n.azkarCount(c.items.length),
                              style: AppTypography.caption(context),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.chevron_right_rounded,
                        color: AppColors.adaptiveSecondaryText(context),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
              ],
              const SizedBox(height: 8),
              Text(
                'Hisn al-Muslim · Muslim Data (Apache 2.0)',
                textAlign: TextAlign.center,
                style: AppTypography.caption(context, size: 10),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _FeaturedTile extends StatelessWidget {
  const _FeaturedTile({required this.category, required this.onTap});

  final AzkarCategory category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final progress = AzkarProgressStore.instance..ensureLoaded();
    return FeatureCard(
      onTap: onTap,
      highlight: true,
      child: SizedBox(
        height: 104,
        child: ListenableBuilder(
          listenable: progress,
          builder: (context, _) {
            final done = progress.isDone(category.key);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    FeatureIcon(category.icon, color: AppColors.softGold),
                    const Spacer(),
                    if (done)
                      Icon(
                        Icons.check_circle_rounded,
                        color: AppColors.adaptiveAccent(context),
                        size: 22,
                      ),
                  ],
                ),
                const Spacer(),
                Text(
                  category.title(l10n),
                  style: AppTypography.body(
                    context,
                    size: 15,
                    weight: FontWeight.w900,
                  ),
                ),
                Text(
                  done
                      ? l10n.azkarDoneToday
                      : l10n.azkarCount(category.items.length),
                  style: AppTypography.caption(
                    context,
                    color: done ? AppColors.adaptiveAccent(context) : null,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Switch for the azkar reminders (after Fajr and Asr), mirrored in Settings.
class _ReminderCard extends StatelessWidget {
  const _ReminderCard();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ValueListenableBuilder<Box>(
      valueListenable: Hive.box(
        OnboardingGate.boxName,
      ).listenable(keys: [IslamicReminder.azkarMorning.key]),
      builder: (context, box, _) {
        final on = IslamicRemindersService.isEnabledIn(
          box,
          IslamicReminder.azkarMorning,
        );
        return FeatureCard(
          padding: const EdgeInsets.fromLTRB(14, 8, 6, 8),
          child: Row(
            children: [
              const FeatureIcon(Icons.notifications_active_rounded),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.azkarReminderSetting,
                      style: AppTypography.body(
                        context,
                        size: 14,
                        weight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      l10n.azkarReminderAfterPrayers(l10n.fajr, l10n.asr),
                      style: AppTypography.caption(context),
                    ),
                  ],
                ),
              ),
              Switch.adaptive(
                value: on,
                activeThumbColor: AppColors.adaptiveAccent(context),
                onChanged: (value) async {
                  AnalyticsService().trackButtonTap(
                    'azkar',
                    value ? 'azkar_reminder_on' : 'azkar_reminder_off',
                  );
                  if (value) await NotificationService().requestPermissions();
                  await IslamicRemindersService.instance.setAzkarEnabled(value);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
