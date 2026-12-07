import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:intl/intl.dart';

import '../../../../core/ads/ad_unit_ids.dart';
import '../../../../core/ads/base_banner_ad.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/base_app_bar.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../domain/islamic_events.dart';
import '../../../../core/widgets/app_bar_scroll_hide.dart';

class IslamicCalendarPage extends StatefulWidget {
  const IslamicCalendarPage({super.key});

  @override
  State<IslamicCalendarPage> createState() => _IslamicCalendarPageState();
}

class _IslamicCalendarPageState extends State<IslamicCalendarPage> {
  late final DateTime _today;
  late final HijriCalendar _todayHijri;
  late int _year;
  late int _month;

  @override
  void initState() {
    super.initState();
    AnalyticsService().trackScreenView('islamic_calendar', source: 'home');
    _today = dateOnly(DateTime.now());
    _todayHijri = HijriCalendar.fromDate(_today);
    _year = _todayHijri.hYear;
    _month = _todayHijri.hMonth;
  }

  void _changeMonth(int delta) {
    setState(() {
      var month = _month + delta;
      var year = _year;
      if (month < 1) {
        month = 12;
        year--;
      } else if (month > 12) {
        month = 1;
        year++;
      }
      _month = month;
      _year = year;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDark = AppColors.isDark(context);
    final textColor = AppColors.adaptiveText(context);

    return AppBarScrollHide(
      child: Scaffold(
        backgroundColor: isDark ? AppColors.darkBackground : AppColors.ivory,
        extendBodyBehindAppBar: true,
        appBar: AppBaseAppBar(
          backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
          leading: IconButton(
            icon: Icon(AppIcons.arrowBackIosNew, color: textColor, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          title: l10n.islamicCalendar,
          subtitle: l10n.hijriCalendarSubtitle,
        ),
        bottomNavigationBar: const SafeArea(
          top: false,
          child: BaseBannerAd(type: ScreenAds.calendar),
        ),
        body: ListView(
          padding: EdgeInsets.fromLTRB(
            20,
            AppBaseAppBar.contentInset(context) + 16,
            20,
            24,
          ),
          children: [
            _TodayCard(today: _today, hijri: _todayHijri),
            const SizedBox(height: 16),
            _MonthGrid(
              year: _year,
              month: _month,
              today: _today,
              onPrevious: () => _changeMonth(-1),
              onNext: () => _changeMonth(1),
            ),
            const SizedBox(height: 22),
            Text(
              l10n.upcomingIslamicEvents,
              style: AppTypography.sectionTitle(context),
            ),
            const SizedBox(height: 10),
            for (final upcoming in upcomingIslamicEvents(_today))
              _EventTile(upcoming: upcoming, today: _today),
            const SizedBox(height: 12),
            Text(l10n.hijriDateNote, style: AppTypography.caption(context)),
          ],
        ),
      ),
    );
  }
}

String _hijriLabel(int day, int month, int year) =>
    '$day ${hijriMonthNames[month - 1]} $year AH';

BoxDecoration _cardDecoration(BuildContext context) {
  final isDark = AppColors.isDark(context);
  return BoxDecoration(
    color: isDark ? AppColors.darkCard : Colors.white,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: AppColors.adaptiveBorder(context)),
  );
}

class _TodayCard extends StatelessWidget {
  const _TodayCard({required this.today, required this.hijri});

  final DateTime today;
  final HijriCalendar hijri;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    final event = IslamicEvent.on(hijri.hMonth, hijri.hDay);
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.emerald, AppColors.deepEmerald],
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: .14),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Text(
              '${hijri.hDay}',
              style: AppTypography.displayIslamic(
                color: AppColors.softGold,
                size: 32,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _hijriLabel(hijri.hDay, hijri.hMonth, hijri.hYear),
                  style: AppTypography.sectionTitle(
                    context,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  DateFormat.yMMMMEEEEd(locale).format(today),
                  style: AppTypography.body(
                    context,
                    color: Colors.white.withValues(alpha: .78),
                  ),
                ),
                if (event != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    event.label(AppLocalizations.of(context)),
                    style: AppTypography.body(
                      context,
                      color: AppColors.softGold,
                      weight: FontWeight.w800,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthGrid extends StatelessWidget {
  const _MonthGrid({
    required this.year,
    required this.month,
    required this.today,
    required this.onPrevious,
    required this.onNext,
  });

  final int year;
  final int month;
  final DateTime today;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    final accent = AppColors.adaptiveAccent(context);
    final textColor = AppColors.adaptiveText(context);
    final muted = AppColors.adaptiveSecondaryText(context);

    final daysInMonth = HijriCalendar().getDaysInMonth(year, month);
    final firstDay = hijriToGregorian(year, month, 1);
    final lastDay = hijriToGregorian(year, month, daysInMonth);
    // Weeks start on Monday, like DateTime.weekday (1 = Monday).
    final leadingBlanks = firstDay.weekday - 1;
    final weekdayNames = [
      for (var i = 0; i < 7; i++)
        DateFormat.E(locale).format(DateTime(2024, 1, 1 + i)), // a Monday
    ];

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 14),
      decoration: _cardDecoration(context),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                onPressed: onPrevious,
                icon: Icon(AppIcons.chevronLeft, color: accent),
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      '${hijriMonthNames[month - 1]} $year',
                      textAlign: TextAlign.center,
                      style: AppTypography.sectionTitle(context, size: 16),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${DateFormat.MMMd(locale).format(firstDay)} – '
                      '${DateFormat.yMMMd(locale).format(lastDay)}',
                      textAlign: TextAlign.center,
                      style: AppTypography.caption(context),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onNext,
                icon: Icon(AppIcons.chevronRight, color: accent),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              for (final name in weekdayNames)
                Expanded(
                  child: Text(
                    name,
                    textAlign: TextAlign.center,
                    style: AppTypography.caption(context, color: muted),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          GridView.count(
            crossAxisCount: 7,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: .82,
            children: [
              for (var i = 0; i < leadingBlanks; i++) const SizedBox.shrink(),
              for (var day = 1; day <= daysInMonth; day++)
                _DayCell(
                  hijriDay: day,
                  date: firstDay.add(Duration(days: day - 1, hours: 12)),
                  isToday: DateUtils.isSameDay(
                    firstDay.add(Duration(days: day - 1, hours: 12)),
                    today,
                  ),
                  event: IslamicEvent.on(month, day),
                  textColor: textColor,
                  muted: muted,
                  accent: accent,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.hijriDay,
    required this.date,
    required this.isToday,
    required this.event,
    required this.textColor,
    required this.muted,
    required this.accent,
  });

  final int hijriDay;
  final DateTime date;
  final bool isToday;
  final IslamicEvent? event;
  final Color textColor;
  final Color muted;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final cell = Container(
      margin: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: isToday ? accent : null,
        borderRadius: BorderRadius.circular(12),
        border: event != null && !isToday
            ? Border.all(color: AppColors.softGold.withValues(alpha: .8))
            : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '$hijriDay',
            style: AppTypography.body(
              context,
              color: isToday ? Colors.white : textColor,
              size: 14,
              weight: FontWeight.w800,
            ),
          ),
          Text(
            '${date.day}',
            style: AppTypography.caption(
              context,
              color: isToday ? Colors.white.withValues(alpha: .8) : muted,
              size: 9,
            ),
          ),
        ],
      ),
    );
    if (event == null) return cell;
    return Tooltip(
      message: event!.label(AppLocalizations.of(context)),
      triggerMode: TooltipTriggerMode.tap,
      child: cell,
    );
  }
}

class _EventTile extends StatelessWidget {
  const _EventTile({required this.upcoming, required this.today});

  final UpcomingIslamicEvent upcoming;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final event = upcoming.event;
    final days = upcoming.daysFrom(today);
    final accent = AppColors.adaptiveAccent(context);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: _cardDecoration(context),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: .12),
              shape: BoxShape.circle,
            ),
            child: Icon(AppIcons.nightlightRound, color: accent, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.label(l10n),
                  style: AppTypography.body(
                    context,
                    size: 14,
                    weight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${_hijriLabel(event.hijriDay, event.hijriMonth, upcoming.hijriYear)}'
                  ' • ${DateFormat.yMMMd(locale).format(upcoming.date)}',
                  style: AppTypography.caption(context),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            l10n.inDays(days),
            style: AppTypography.caption(
              context,
              color: days <= 7 ? AppColors.amber : accent,
              size: 12,
            ),
          ),
        ],
      ),
    );
  }
}
