import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../core/ads/ad_shimmer.dart';
import '../../../../core/ads/ad_unit_ids.dart';
import '../../../../core/ads/base_native_ad.dart';
import '../../../../core/ads/prayer_screen_ads.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/art_card.dart';
import '../../../../core/widgets/base_app_bar.dart';
import '../../../qada/data/qada_store.dart';
import '../../../qada/presentation/qada_page.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../home/domain/entities/prayer_time.dart';
import '../../../home/presentation/providers/prayer_time_provider.dart';
import '../../data/prayer_tracker_store.dart';
import '../widgets/prayer_check_button.dart';
import '../../../../core/widgets/app_bar_scroll_hide.dart';
import '../../../../core/widgets/app_icon.dart';
import '../widgets/period_scene.dart';

class PrayerTrackerPage extends StatefulWidget {
  const PrayerTrackerPage({super.key});

  @override
  State<PrayerTrackerPage> createState() => _PrayerTrackerPageState();
}

class _PrayerTrackerPageState extends State<PrayerTrackerPage> {
  @override
  void initState() {
    super.initState();
    AnalyticsService().trackScreenView('prayer_tracker', source: 'home');
    PrayerTrackerStore.instance.ensureLoaded();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDark = AppColors.isDark(context);
    final store = PrayerTrackerStore.instance;
    final prayerTimes = {
      for (final prayer in context.watch<PrayerTimeProvider>().prayerTimes)
        prayer.type: prayer.time,
    };

    return AppBarScrollHide(
      child: Scaffold(
        backgroundColor: isDark ? AppColors.darkBackground : AppColors.ivory,
        extendBodyBehindAppBar: true,
        appBar: AppBaseAppBar(
          backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
          leading: const AppBackButton(),
          title: l10n.prayerTracker,
          subtitle: l10n.prayerTrackerSubtitle,
        ),
        body: ListenableBuilder(
          listenable: store,
          builder: (context, _) {
            final now = DateTime.now();
            final today = DateTime(now.year, now.month, now.day);
            return ListView(
              padding: EdgeInsets.fromLTRB(
                20,
                AppBaseAppBar.bodyInset(context) + 16,
                20,
                28 + MediaQuery.paddingOf(context).bottom,
              ),
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _StatCard(
                        icon: AppIcons.localFireDepartment,
                        value: '${store.currentStreak(today)}',
                        label: l10n.currentStreak,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _StatCard(
                        icon: AppIcons.factCheck,
                        value:
                            '${(store.completionRate(today) * 100).round()}%',
                        label: '${l10n.completionRate} • ${l10n.last7Days}',
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _StatCard(
                        icon: AppIcons.stars,
                        value: '${store.totalPrayed}',
                        label: l10n.totalPrayersLogged,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const _PeriodModeCard(),
                // One-row native, a little taller than the card above.
                // Collapses to nothing when off or unavailable.
                BaseNativeAd(
                  type: ScreenAds.follow,
                  height: 76,
                  margin: const EdgeInsets.only(top: 10),
                  decoration: BoxDecoration(
                    // Same grey as the template, so shimmer and ad match.
                    color: kAdBackground,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppColors.adaptiveBorder(context, alpha: .12),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                ArtCard(
                  art: CardArt.qadaEntry,
                  padding: const EdgeInsets.fromLTRB(16, 12, 10, 12),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const PrayerScreenAds(
                        nativeType: ScreenAds.qada,
                        bannerType: ScreenAds.qada,
                        child: QadaPage(),
                      ),
                    ),
                  ),
                  child: ListenableBuilder(
                    listenable: QadaStore.instance..ensureLoaded(),
                    builder: (context, _) => Row(
                      children: [
                        const ArtIcon(Icons.history_rounded),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.qadaTitle,
                                style: AppTypography.body(
                                  context,
                                  size: 14,
                                  weight: FontWeight.w800,
                                  color: OnArt.title,
                                  shadows: OnArt.shadow,
                                ),
                              ),
                              Text(
                                l10n.qadaOwedTotal(
                                  QadaStore.instance.totalOwed,
                                ),
                                style: AppTypography.caption(
                                  context,
                                  size: 11,
                                  color: OnArt.caption,
                                  shadows: OnArt.shadow,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const ArtChevron(),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                _SectionTitle(
                  title: l10n.todayPrayers,
                  trailing: l10n.prayedToday(store.prayedCount(today)),
                ),
                const SizedBox(height: 10),
                Container(
                  decoration: _cardDecoration(context),
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Column(
                    children: [
                      for (final prayer in PrayerType.values)
                        _TodayRow(
                          prayer: prayer,
                          day: today,
                          startsAt: prayerTimes[prayer],
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                _SectionTitle(title: l10n.last7Days),
                const SizedBox(height: 10),
                _WeekGrid(today: today, prayerTimes: prayerTimes),
                const SizedBox(height: 12),
                Text(
                  '${l10n.fullDayStreakHint} ${l10n.periodLongPressHint}',
                  style: AppTypography.caption(context),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

BoxDecoration _cardDecoration(BuildContext context) => BoxDecoration(
  color: AppColors.isDark(context) ? AppColors.darkCard : Colors.white,
  borderRadius: BorderRadius.circular(20),
  border: Border.all(color: AppColors.adaptiveBorder(context)),
);

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, this.trailing});

  final String title;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(title, style: AppTypography.sectionTitle(context)),
        ),
        if (trailing != null)
          Text(
            trailing!,
            style: AppTypography.caption(
              context,
              color: AppColors.adaptiveAccent(context),
              size: 12,
            ),
          ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.adaptiveAccent(context);
    return Container(
      height: 112,
      padding: const EdgeInsets.all(12),
      decoration: _cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppIcon(icon, color: accent, size: 20),
          const Spacer(),
          Text(value, style: AppTypography.screenTitle(context, size: 22)),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.caption(context, size: 10),
          ),
        ],
      ),
    );
  }
}

class _TodayRow extends StatelessWidget {
  const _TodayRow({required this.prayer, required this.day, this.startsAt});

  final PrayerType prayer;
  final DateTime day;
  final DateTime? startsAt;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final startsAt = this.startsAt;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              prayerLabel(l10n, prayer),
              style: AppTypography.body(
                context,
                size: 15,
                weight: FontWeight.w800,
              ),
            ),
          ),
          if (startsAt != null)
            Text(
              DateFormat(l10n.hhMmA, l10n.localeName).format(startsAt),
              style: AppTypography.caption(context, size: 12),
            ),
          const SizedBox(width: 14),
          PrayerCheckButton(
            prayer: prayer,
            day: day,
            startsAt: startsAt,
            source: 'prayer_tracker',
          ),
        ],
      ),
    );
  }
}

class _WeekGrid extends StatelessWidget {
  const _WeekGrid({required this.today, required this.prayerTimes});

  final DateTime today;
  final Map<PrayerType, DateTime> prayerTimes;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final store = PrayerTrackerStore.instance;
    final days = [
      for (var i = 6; i >= 0; i--)
        DateTime(today.year, today.month, today.day - i),
    ];

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
      decoration: _cardDecoration(context),
      child: Column(
        children: [
          Row(
            children: [
              const SizedBox(width: 64),
              for (final prayer in PrayerType.values)
                Expanded(
                  child: Text(
                    prayerLabel(l10n, prayer),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.caption(context, size: 10),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          for (final day in days)
            Container(
              margin: const EdgeInsets.symmetric(vertical: 2),
              padding: const EdgeInsets.symmetric(vertical: 2),
              decoration: BoxDecoration(
                color: store.isExcused(day, today: today)
                    ? _excusedColor.withValues(alpha: .14)
                    : null,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onLongPress: () => store.setExcused(
                      day,
                      !store.isExcused(day, today: today),
                    ),
                    child: SizedBox(
                      width: 64,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            DateFormat.MEd(locale).format(day),
                            style: AppTypography.caption(
                              context,
                              size: 11,
                              color: day == today
                                  ? AppColors.adaptiveAccent(context)
                                  : null,
                            ),
                          ),
                          if (store.isExcused(day, today: today))
                            Text(
                              l10n.periodExcusedDay,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.caption(
                                context,
                                size: 9,
                                color: _excusedColor,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  for (final prayer in PrayerType.values)
                    Expanded(
                      child: Center(
                        child: PrayerCheckButton(
                          prayer: prayer,
                          day: day,
                          // Only today's prayers can still be in the future.
                          startsAt: day == today ? prayerTimes[prayer] : null,
                          size: 28,
                          source: 'prayer_tracker_week',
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

const _excusedColor = Color(0xFFE57399);

/// Switch for period mode: while on, every day up to today is excused, so the
/// streak waits instead of breaking. Kept on the device only.
class _PeriodModeCard extends StatelessWidget {
  const _PeriodModeCard();

  @override
  Widget build(BuildContext context) {
    // Const, so the page rebuilding does not reach it: listen here.
    return ListenableBuilder(
      listenable: PrayerTrackerStore.instance,
      builder: (context, _) => _buildCard(context),
    );
  }

  Widget _buildCard(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final store = PrayerTrackerStore.instance;
    final start = store.periodStart;
    final active = start != null;
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: OnArt.base,
        borderRadius: BorderRadius.circular(20),
      ),
      foregroundDecoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: _excusedColor.withValues(alpha: active ? .7 : .35),
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(child: PeriodScene(base: OnArt.base)),
          Container(
            constraints: const BoxConstraints(minHeight: 82),
            padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 8, 12),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: AppColors.darkBackground.withValues(alpha: .7),
                    shape: BoxShape.circle,
                  ),
                  child: const AppIcon(
                    Icons.water_drop_rounded,
                    color: _excusedColor,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.periodModeTitle,
                        style: AppTypography.body(
                          context,
                          size: 14,
                          weight: FontWeight.w800,
                          color: OnArt.title,
                        ),
                      ),
                      const SizedBox(height: 2),
                      // The on/off text can differ by a line in some languages:
                      // the card eases to its new height and the text cross-fades,
                      // instead of jumping.
                      AnimatedSize(
                        duration: const Duration(milliseconds: 340),
                        curve: Curves.easeOutCubic,
                        alignment: AlignmentDirectional.topStart,
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 240),
                          switchInCurve: Curves.easeOut,
                          switchOutCurve: Curves.easeIn,
                          // Only the new text sizes the card; the old one fades
                          // out on top of it.
                          layoutBuilder: (current, previous) => Stack(
                            clipBehavior: Clip.none,
                            alignment: AlignmentDirectional.topStart,
                            children: [
                              for (final old in previous)
                                PositionedDirectional(
                                  top: 0,
                                  start: 0,
                                  end: 0,
                                  child: old,
                                ),
                              ?current,
                            ],
                          ),
                          child: Text(
                            active
                                ? l10n.periodModeOn(
                                    DateFormat.MMMd(
                                      l10n.localeName,
                                    ).format(start),
                                  )
                                : l10n.periodModeOff,
                            key: ValueKey(active),
                            style: AppTypography.caption(
                              context,
                              size: 11,
                              color: OnArt.caption,
                            ).copyWith(shadows: OnArt.shadow),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Keeps the words off the moon.
                const SizedBox(width: 26),
                Switch(
                  value: active,
                  activeThumbColor: _excusedColor,
                  activeTrackColor: AppColors.darkBackground,
                  inactiveTrackColor: AppColors.darkBackground.withValues(
                    alpha: .8,
                  ),
                  onChanged: (on) =>
                      on ? store.startPeriod() : store.endPeriod(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
