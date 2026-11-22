import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../azkar/presentation/pages/azkar_page.dart';
import '../../../guide/prayer_guide_page.dart';
import '../../../islamic_calendar/presentation/pages/islamic_calendar_page.dart';
import '../../../khatm/presentation/khatm_page.dart';
import '../../../qada/presentation/qada_page.dart';
import '../../../ramadan/ramadan_page.dart';
import '../../../zakat/zakat_page.dart';
import '../../../names_of_allah/presentation/pages/names_of_allah_page.dart';
import '../../../prayer_tracker/data/prayer_tracker_store.dart';
import '../../../prayer_tracker/presentation/pages/prayer_tracker_page.dart';
import '../../domain/entities/prayer_time.dart';

/// Home shortcuts: prayer tracker and the feature tiles.
class HomeExploreRow extends StatelessWidget {
  const HomeExploreRow({super.key});

  void _open(BuildContext context, String id, Widget page) {
    AnalyticsService().trackButtonTap('home', id);
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  /// Two tiles per row.
  Widget _tileGrid(List<Widget> tiles) {
    return Column(
      children: [
        for (var i = 0; i < tiles.length; i += 2) ...[
          if (i > 0) const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: tiles[i]),
              const SizedBox(width: 12),
              Expanded(
                child: i + 1 < tiles.length ? tiles[i + 1] : const SizedBox(),
              ),
            ],
          ),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.exploreMore, style: AppTypography.sectionTitle(context)),
        const SizedBox(height: 12),
        _TrackerSummaryCard(
          onTap: () =>
              _open(context, 'open_prayer_tracker', const PrayerTrackerPage()),
        ),
        const SizedBox(height: 12),
        _tileGrid([
          _ExploreTile(
            icon: Icons.wb_twilight_rounded,
            title: l10n.azkarTitle,
            subtitle: "${l10n.azkarCatMorning} · ${l10n.azkarCatEvening}",
            onTap: () => _open(context, 'open_azkar', const AzkarPage()),
          ),
          _ExploreTile(
            icon: Icons.nights_stay_rounded,
            title: l10n.ramadanTitle,
            subtitle: l10n.ramadanSubtitle,
            onTap: () => _open(context, 'open_ramadan', const RamadanPage()),
          ),
          _ExploreTile(
            icon: Icons.auto_stories_rounded,
            title: l10n.khatmTitle,
            subtitle: l10n.khatmSubtitle,
            onTap: () => _open(context, 'open_khatm', const KhatmPage()),
          ),
          _ExploreTile(
            icon: Icons.volunteer_activism_rounded,
            title: l10n.zakatTitle,
            subtitle: l10n.zakatSubtitle,
            onTap: () => _open(context, 'open_zakat', const ZakatPage()),
          ),
          _ExploreTile(
            icon: Icons.water_drop_rounded,
            title: l10n.guideTitle,
            subtitle: l10n.guideSubtitle,
            onTap: () =>
                _open(context, 'open_prayer_guide', const PrayerGuidePage()),
          ),
          _ExploreTile(
            icon: Icons.history_rounded,
            title: l10n.qadaTitle,
            subtitle: l10n.qadaSubtitle,
            onTap: () => _open(context, 'open_qada', const QadaPage()),
          ),
          _ExploreTile(
            icon: AppIcons.autoAwesome,
            title: l10n.namesOfAllah,
            subtitle: l10n.asmaUlHusna,
            onTap: () =>
                _open(context, 'open_names_of_allah', const NamesOfAllahPage()),
          ),
          _ExploreTile(
            icon: AppIcons.nightlightRound,
            title: l10n.islamicCalendar,
            subtitle: l10n.hijriCalendarSubtitle,
            onTap: () => _open(
              context,
              'open_islamic_calendar',
              const IslamicCalendarPage(),
            ),
          ),
        ]),
      ],
    );
  }
}

class _ExploreTile extends StatelessWidget {
  const _ExploreTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final accent = AppColors.adaptiveAccent(context);
    return Material(
      color: AppColors.adaptiveCard(context),
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          height: 128,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.adaptiveBorder(context)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: isDark ? .18 : .12),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: accent, size: 20),
              ),
              const Spacer(),
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.body(
                  context,
                  size: 14,
                  weight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.caption(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Today's tracked prayers and the streak; opens the tracker.
class _TrackerSummaryCard extends StatelessWidget {
  const _TrackerSummaryCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDark = AppColors.isDark(context);
    final accent = AppColors.adaptiveAccent(context);
    final store = PrayerTrackerStore.instance..ensureLoaded();

    return Material(
      color: AppColors.adaptiveCard(context),
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.fromLTRB(14, 14, 10, 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.adaptiveBorder(context)),
          ),
          child: ListenableBuilder(
            listenable: store,
            builder: (context, _) {
              final now = DateTime.now();
              final today = DateTime(now.year, now.month, now.day);
              return Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: isDark ? .18 : .12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(AppIcons.factCheck, color: accent, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.prayerTracker,
                          style: AppTypography.body(
                            context,
                            size: 14,
                            weight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${store.isExcused(today) ? l10n.periodExcusedDay : l10n.prayedToday(store.prayedCount(today))}'
                          ' • ${l10n.streakDays(store.currentStreak(today))}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.caption(context),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            for (final prayer in PrayerType.values)
                              Container(
                                width: 22,
                                height: 6,
                                margin: const EdgeInsets.only(right: 5),
                                decoration: BoxDecoration(
                                  color: store.isPrayed(today, prayer)
                                      ? accent
                                      : AppColors.adaptiveBorder(
                                          context,
                                          alpha: .3,
                                        ),
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    AppIcons.chevronRight,
                    color: AppColors.adaptiveSecondaryText(context),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
