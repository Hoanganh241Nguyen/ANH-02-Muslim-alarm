import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:intl/intl.dart';

import '../../../../core/ads/ad_unit_ids.dart';
import '../../../../core/ads/base_banner_ad.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/art_card.dart';
import '../../../../core/widgets/base_app_bar.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../domain/calendar_month.dart';
import '../../domain/islamic_events.dart';
import '../../../../core/widgets/app_bar_scroll_hide.dart';
import '../../../../core/widgets/app_icon.dart';

class IslamicCalendarPage extends StatefulWidget {
  const IslamicCalendarPage({super.key});

  @override
  State<IslamicCalendarPage> createState() => _IslamicCalendarPageState();
}

class _IslamicCalendarPageState extends State<IslamicCalendarPage> {
  late final DateTime _today;
  late final HijriCalendar _todayHijri;

  /// Month shown, of the calendar the user chose.
  late CalendarMonth _month;

  /// A day of the month shown: switching calendars opens the month it falls
  /// in, so the user stays at the same time of year.
  late DateTime _anchor;

  @override
  void initState() {
    super.initState();
    AnalyticsService().trackScreenView('islamic_calendar', source: 'home');
    _today = dateOnly(DateTime.now());
    _todayHijri = HijriCalendar.fromDate(_today);
    _anchor = _today;
    _month = CalendarMonth.of(_today, gregorian: false);
  }

  void _setGregorian(bool value) {
    if (value == _month.gregorian) return;
    AnalyticsService().trackButtonTap(
      'islamic_calendar',
      value ? 'show_gregorian' : 'show_hijri',
    );
    setState(() => _month = CalendarMonth.of(_anchor, gregorian: value));
  }

  void _changeMonth(int delta) {
    setState(() {
      _month = _month.shifted(delta);
      _anchor = _month.contains(_today) ? _today : _month.dateOf(15);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDark = AppColors.isDark(context);

    return AppBarScrollHide(
      child: Scaffold(
        backgroundColor: isDark ? AppColors.darkBackground : AppColors.ivory,
        extendBodyBehindAppBar: true,
        appBar: AppBaseAppBar(
          backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
          leading: const AppBackButton(),
          title: l10n.islamicCalendar,
          subtitle: l10n.hijriCalendarSubtitle,
        ),
        bottomNavigationBar: const SafeArea(
          top: false,
          child: BaseBannerAd(
            type: ScreenAds.calendar,
            refreshEvery: BaseBannerAd.refreshInterval,
          ),
        ),
        body: ListView(
          padding: EdgeInsets.fromLTRB(
            20,
            AppBaseAppBar.contentInset(context) + 16,
            20,
            24,
          ),
          children: [
            _TodayCard(
              today: _today,
              hijri: _todayHijri,
              gregorian: _month.gregorian,
            ),
            const SizedBox(height: 16),
            _CalendarSwitch(
              gregorian: _month.gregorian,
              onChanged: _setGregorian,
            ),
            const SizedBox(height: 12),
            _MonthGrid(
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
  const _TodayCard({
    required this.today,
    required this.hijri,
    required this.gregorian,
  });

  final DateTime today;
  final HijriCalendar hijri;

  /// The Gregorian date first, the Hijri one under it.
  final bool gregorian;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    final event = IslamicEvent.on(hijri.hMonth, hijri.hDay);
    final hijriDate = _hijriLabel(hijri.hDay, hijri.hMonth, hijri.hYear);
    // Shorter as the title, to fit one line.
    final gregorianDate =
        (gregorian ? DateFormat.yMMMEd(locale) : DateFormat.yMMMMEEEEd(locale))
            .format(today);
    return ArtCard(
      art: CardArt.calendarToday,
      padding: const EdgeInsets.all(18),
      radius: 22,
      highlight: true,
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
              '${gregorian ? today.day : hijri.hDay}',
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
                  gregorian ? gregorianDate : hijriDate,
                  style: AppTypography.sectionTitle(
                    context,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  gregorian ? hijriDate : gregorianDate,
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

/// Hijri | Gregorian: which months the grid follows.
class _CalendarSwitch extends StatelessWidget {
  const _CalendarSwitch({required this.gregorian, required this.onChanged});

  final bool gregorian;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: _cardDecoration(context),
      child: Row(
        children: [
          for (final (value, label) in [
            (false, l10n.calendarHijri),
            (true, l10n.calendarGregorian),
          ])
            Expanded(child: _segment(context, value, label)),
        ],
      ),
    );
  }

  Widget _segment(BuildContext context, bool value, String label) {
    final selected = value == gregorian;
    final accent = AppColors.adaptiveAccent(context);
    final radius = BorderRadius.circular(16);
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? accent : Colors.transparent,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: () => onChanged(value),
          child: Container(
            constraints: const BoxConstraints(minHeight: 44),
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.body(
                context,
                size: 14,
                weight: FontWeight.w800,
                color: selected
                    ? (accent.computeLuminance() > .45
                          ? const Color(0xFF10261F)
                          : Colors.white)
                    : AppColors.adaptiveSecondaryText(context),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MonthGrid extends StatelessWidget {
  const _MonthGrid({
    required this.month,
    required this.today,
    required this.onPrevious,
    required this.onNext,
  });

  final CalendarMonth month;
  final DateTime today;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    final accent = AppColors.adaptiveAccent(context);
    final textColor = AppColors.adaptiveText(context);
    final muted = AppColors.adaptiveSecondaryText(context);

    final gregorian = month.gregorian;
    final daysInMonth = month.dayCount;
    final firstDay = month.dateOf(1);
    final lastDay = month.dateOf(daysInMonth);
    final title = gregorian
        ? DateFormat.yMMMM(locale).format(firstDay)
        : '${hijriMonthNames[month.month - 1]} ${month.year}';
    final range = gregorian
        ? _hijriRange(firstDay, lastDay)
        : '${DateFormat.MMMd(locale).format(firstDay)} – '
              '${DateFormat.yMMMd(locale).format(lastDay)}';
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
                icon: AppIcon(AppIcons.chevronLeft, color: accent),
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: AppTypography.sectionTitle(context, size: 16),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      range,
                      textAlign: TextAlign.center,
                      style: AppTypography.caption(context),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onNext,
                icon: AppIcon(AppIcons.chevronRight, color: accent),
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
            // Else it takes the app bar's height as its own top padding.
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: .82,
            children: [
              for (var i = 0; i < leadingBlanks; i++) const SizedBox.shrink(),
              for (var day = 1; day <= daysInMonth; day++)
                _dayCell(
                  day,
                  firstDay.add(Duration(days: day - 1, hours: 12)),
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

  Widget _dayCell(
    int day,
    DateTime date, {
    required Color textColor,
    required Color muted,
    required Color accent,
  }) {
    final hijri = month.gregorian ? HijriCalendar.fromDate(date) : null;
    return _DayCell(
      day: day,
      otherDay: hijri?.hDay ?? date.day,
      isToday: DateUtils.isSameDay(date, today),
      event: IslamicEvent.on(hijri?.hMonth ?? month.month, hijri?.hDay ?? day),
      textColor: textColor,
      muted: muted,
      accent: accent,
    );
  }

  /// The Hijri months a Gregorian month spans: "Rajab – Sha'ban 1447 AH".
  static String _hijriRange(DateTime first, DateTime last) {
    final from = HijriCalendar.fromDate(first);
    final to = HijriCalendar.fromDate(last);
    final fromName = hijriMonthNames[from.hMonth - 1];
    final toName = hijriMonthNames[to.hMonth - 1];
    return from.hYear == to.hYear
        ? '$fromName – $toName ${to.hYear} AH'
        : '$fromName ${from.hYear} – $toName ${to.hYear} AH';
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.otherDay,
    required this.isToday,
    required this.event,
    required this.textColor,
    required this.muted,
    required this.accent,
  });

  final int day;

  /// The same day in the other calendar, small under [day].
  final int otherDay;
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
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$day',
              style: AppTypography.body(
                context,
                color: isToday ? Colors.white : textColor,
                size: 14,
                weight: FontWeight.w800,
              ),
            ),
            Text(
              '$otherDay',
              style: AppTypography.caption(
                context,
                color: isToday ? Colors.white.withValues(alpha: .8) : muted,
                size: 9,
              ),
            ),
          ],
        ),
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

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: ArtCard(
        art: _eventArt(event),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            const ArtIcon(AppIcons.nightlightRound, size: 40),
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
                      color: OnArt.title,
                      shadows: OnArt.shadow,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${_hijriLabel(event.hijriDay, event.hijriMonth, upcoming.hijriYear)}'
                    ' • ${DateFormat.yMMMd(locale).format(upcoming.date)}',
                    style: AppTypography.caption(
                      context,
                      color: OnArt.caption,
                      shadows: OnArt.shadow,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            ArtBadge(l10n.inDays(days)),
          ],
        ),
      ),
    );
  }
}

CardArt _eventArt(IslamicEvent event) => switch (event) {
  IslamicEvent.islamicNewYear => CardArt.eventNewYear,
  IslamicEvent.ashura => CardArt.eventAshura,
  IslamicEvent.mawlid => CardArt.eventMawlid,
  IslamicEvent.israMiraj => CardArt.eventIsraMiraj,
  IslamicEvent.midShaban => CardArt.eventMidShaban,
  IslamicEvent.ramadanStart => CardArt.eventRamadan,
  IslamicEvent.laylatAlQadr => CardArt.eventLaylatAlQadr,
  IslamicEvent.eidAlFitr => CardArt.eventEidAlFitr,
  IslamicEvent.arafah => CardArt.eventArafah,
  IslamicEvent.eidAlAdha => CardArt.eventEidAlAdha,
};
