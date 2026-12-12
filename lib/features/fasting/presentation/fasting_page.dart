import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/services/analytics_service.dart';
import '../../../core/ads/ad_policy.dart';
import '../../../core/ads/ads_service.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/art_card.dart';
import '../../../core/widgets/base_app_bar.dart';
import '../../../core/widgets/feature_scaffold.dart';
import '../../../language/generated/app_localizations.dart';
import '../../islamic_calendar/domain/islamic_events.dart'
    show dateOnly, hijriMonthNames;
import '../data/fasting_store.dart';
import '../domain/fasting_days.dart';
import '../../../core/offline/offline_gate.dart';
import '../../../core/offline/offline_guard.dart';
import '../../../core/widgets/app_icon.dart';

/// Sunnah fasts (what today is, what comes next), a month log and the
/// Ramadan days still to make up.
class FastingPage extends StatefulWidget {
  const FastingPage({super.key});

  @override
  State<FastingPage> createState() => _FastingPageState();
}

class _FastingPageState extends State<FastingPage> {
  final FastingStore _store = FastingStore.instance;
  late DateTime _month;

  @override
  void initState() {
    super.initState();
    AnalyticsService().trackScreenView('fasting', source: 'home');
    final now = DateTime.now();
    _month = DateTime(now.year, now.month);
    _store.ensureLoaded();
  }

  void _toast(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  /// Logs or clears [date]: a Ramadan day toggles; another day asks what
  /// kind of fast it was when there are Ramadan days to make up.
  Future<void> _onDay(DateTime date) async {
    final l10n = AppLocalizations.of(context);
    final today = dateOnly(DateTime.now());
    final kind = fastDayFor(date);
    if (date.isAfter(today)) return _toast(l10n.fastingFutureDay);
    if (kind.forbidden) return _toast(l10n.fastingForbiddenDay);
    HapticFeedback.selectionClick();
    final current = _store.entryOn(date);
    if (kind == FastDay.ramadan) {
      AnalyticsService().trackButtonTap('fasting', 'log_ramadan');
      if (current == null) _noteLogged();
      return _store.setEntry(date, current == null ? FastEntry.fast : null);
    }
    if (current == null && _store.qadaOwed == 0) {
      AnalyticsService().trackButtonTap('fasting', 'log_fast');
      _noteLogged();
      return _store.setEntry(date, FastEntry.fast);
    }
    final choice = await showModalBottomSheet<_Choice>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Text(
                DateFormat.yMMMMEEEEd(
                  Localizations.localeOf(context).toString(),
                ).format(date),
                style: AppTypography.body(
                  context,
                  size: 16,
                  weight: FontWeight.w800,
                ),
              ),
            ),
            for (final (choice, icon, label) in [
              (
                _Choice.fast,
                Icons.restaurant_menu_rounded,
                l10n.fastingLogAsSunnah,
              ),
              (_Choice.qada, Icons.history_rounded, l10n.fastingLogAsQada),
              (_Choice.clear, Icons.close_rounded, l10n.fastingClear),
            ])
              ListTile(
                leading: AppIcon(icon),
                title: Text(label),
                trailing: _selected(choice, current)
                    ? AppIcon(
                        Icons.check_rounded,
                        color: AppColors.adaptiveAccent(context),
                      )
                    : null,
                onTap: () => Navigator.pop(context, choice),
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
    if (choice == null) return;
    AnalyticsService().trackButtonTap('fasting', 'log_${choice.name}');
    if (choice != _Choice.clear) _noteLogged();
    await _store.setEntry(date, switch (choice) {
      _Choice.fast => FastEntry.fast,
      _Choice.qada => FastEntry.qada,
      _Choice.clear => null,
    });
  }

  /// A fast was logged: leaving Fasting next may show the interstitial
  /// (never now, while the user is still on the calendar).
  static void _noteLogged() =>
      AdsService.instance.noteBreak(InterBreak.fastingLogged);

  static bool _selected(_Choice choice, FastEntry? current) => switch (choice) {
    _Choice.fast => current == FastEntry.fast,
    _Choice.qada => current == FastEntry.qada,
    _Choice.clear => current == null,
  };

  @override
  Widget build(BuildContext context) =>
      OfflineGuard(feature: OfflineFeature.fasting, builder: _buildPage);

  Widget _buildPage(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return FeatureScaffold(
      title: l10n.fastingTitle,
      subtitle: l10n.fastingSubtitle,
      body: ListenableBuilder(
        listenable: _store,
        builder: (context, _) {
          final today = dateOnly(DateTime.now());
          return ListView(
            padding: EdgeInsets.fromLTRB(
              20,
              AppBaseAppBar.bodyInset(context) + 16,
              20,
              28 + MediaQuery.paddingOf(context).bottom,
            ),
            children: [
              _TodayCard(
                today: today,
                fasted: _store.fastedOn(today),
                onToggle: () => _onDay(today),
              ),
              const SizedBox(height: 14),
              _QadaCard(store: _store),
              const SizedBox(height: 14),
              _MonthCard(
                month: _month,
                today: today,
                store: _store,
                onDay: _onDay,
                onMonth: (delta) => setState(
                  () => _month = DateTime(_month.year, _month.month + delta),
                ),
              ),
              const SizedBox(height: 22),
              Text(
                l10n.fastingUpcoming,
                style: AppTypography.sectionTitle(context),
              ),
              const SizedBox(height: 10),
              for (final upcoming in upcomingFasts(today))
                _UpcomingTile(upcoming: upcoming, today: today),
              const SizedBox(height: 12),
              Text(l10n.hijriDateNote, style: AppTypography.caption(context)),
            ],
          );
        },
      ),
    );
  }
}

enum _Choice { fast, qada, clear }

String fastDayLabel(AppLocalizations l10n, FastDay kind) => switch (kind) {
  FastDay.eid => l10n.fastDayEid,
  FastDay.tashreeq => l10n.fastDayTashreeq,
  FastDay.ramadan => l10n.fastDayRamadan,
  FastDay.arafah => l10n.fastDayArafah,
  FastDay.ashura => l10n.fastDayAshura,
  FastDay.tasua => l10n.fastDayTasua,
  FastDay.dhulHijjah => l10n.fastDayDhulHijjah,
  FastDay.whiteDays => l10n.fastDayWhiteDays,
  FastDay.monday => l10n.fastDayMonday,
  FastDay.thursday => l10n.fastDayThursday,
  FastDay.shawwal => l10n.fastDayShawwal,
  FastDay.ordinary => l10n.fastDayOrdinary,
};

IconData _kindIcon(FastDay kind) => switch (kind) {
  FastDay.eid || FastDay.tashreeq => Icons.do_not_disturb_on_rounded,
  FastDay.ramadan => AppIcons.ramadan,
  FastDay.arafah => Icons.landscape_rounded,
  FastDay.ashura || FastDay.tasua => Icons.water_rounded,
  FastDay.dhulHijjah => Icons.mosque_rounded,
  FastDay.whiteDays => Icons.brightness_1_outlined,
  FastDay.monday || FastDay.thursday => Icons.event_repeat_rounded,
  FastDay.shawwal => Icons.celebration_rounded,
  FastDay.ordinary => Icons.restaurant_menu_rounded,
};

/// Backgrounds of the upcoming fasts; other days are never listed there.
CardArt? _fastArt(FastDay kind) => switch (kind) {
  FastDay.ramadan => CardArt.fastRamadan,
  FastDay.arafah => CardArt.fastArafah,
  FastDay.ashura => CardArt.fastAshura,
  FastDay.tasua => CardArt.fastTasua,
  FastDay.dhulHijjah => CardArt.fastDhulHijjah,
  FastDay.whiteDays => CardArt.fastWhiteDays,
  FastDay.monday => CardArt.fastMonday,
  FastDay.thursday => CardArt.fastThursday,
  FastDay.shawwal => CardArt.fastShawwal,
  FastDay.eid || FastDay.tashreeq || FastDay.ordinary => null,
};

class _TodayCard extends StatelessWidget {
  const _TodayCard({
    required this.today,
    required this.fasted,
    required this.onToggle,
  });

  final DateTime today;
  final bool fasted;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = AppColors.adaptiveAccent(context);
    final kind = fastDayFor(today);
    final h = HijriCalendar.fromDate(today);
    return FeatureCard(
      highlight: true,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              FeatureIcon(_kindIcon(kind), size: 48, color: accent),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${l10n.fastingToday} · ${h.hDay} '
                      '${hijriMonthNames[h.hMonth - 1]} ${h.hYear}',
                      style: AppTypography.caption(context, size: 12),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      fastDayLabel(l10n, kind),
                      style: AppTypography.body(
                        context,
                        size: 17,
                        weight: FontWeight.w900,
                      ),
                    ),
                    if (kind.recommended) ...[
                      const SizedBox(height: 6),
                      _Tag(text: l10n.fastingSunnahTag, color: accent),
                    ],
                  ],
                ),
              ),
            ],
          ),
          if (!kind.forbidden) ...[
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: fasted
                  ? OutlinedButton.icon(
                      onPressed: onToggle,
                      icon: const AppIcon(Icons.check_circle_rounded),
                      label: Text(l10n.fastingMarkedToday),
                    )
                  : FilledButton.icon(
                      onPressed: onToggle,
                      icon: const AppIcon(Icons.restaurant_menu_rounded),
                      label: Text(l10n.fastingMarkToday),
                    ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .16),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _QadaCard extends StatelessWidget {
  const _QadaCard({required this.store});

  final FastingStore store;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return FeatureCard(
      padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.fastingQadaTitle,
                  style: AppTypography.body(
                    context,
                    size: 15,
                    weight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${l10n.fastingQadaOwed(store.qadaOwed)} · '
                  '${l10n.fastingQadaDone(store.qadaDone)}',
                  style: AppTypography.caption(context, size: 12),
                ),
              ],
            ),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            icon: const AppIcon(Icons.remove_rounded),
            onPressed: store.qadaOwed == 0
                ? null
                : () => store.setQadaOwed(store.qadaOwed - 1),
          ),
          SizedBox(
            width: 36,
            child: Text(
              '${store.qadaOwed}',
              textAlign: TextAlign.center,
              style: AppTypography.body(
                context,
                size: 16,
                weight: FontWeight.w900,
              ),
            ),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            icon: const AppIcon(Icons.add_rounded),
            onPressed: () => store.setQadaOwed(store.qadaOwed + 1),
          ),
        ],
      ),
    );
  }
}

class _MonthCard extends StatelessWidget {
  const _MonthCard({
    required this.month,
    required this.today,
    required this.store,
    required this.onDay,
    required this.onMonth,
  });

  final DateTime month;
  final DateTime today;
  final FastingStore store;
  final ValueChanged<DateTime> onDay;
  final ValueChanged<int> onMonth;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final material = MaterialLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final accent = AppColors.adaptiveAccent(context);
    final firstWeekday = material.firstDayOfWeekIndex; // 0 = Sunday
    final days = DateTime(month.year, month.month + 1, 0).day;
    // DateTime.weekday: Monday 1 … Sunday 7; % 7 makes Sunday 0.
    final lead =
        (DateTime(month.year, month.month).weekday % 7 - firstWeekday + 7) % 7;
    final cells = lead + days;
    final rows = (cells / 7).ceil();
    final h1 = HijriCalendar.fromDate(month);
    final hEnd = HijriCalendar.fromDate(
      DateTime(month.year, month.month, days),
    );
    final hijriSpan = h1.hMonth == hEnd.hMonth
        ? '${hijriMonthNames[h1.hMonth - 1]} ${h1.hYear}'
        : '${hijriMonthNames[h1.hMonth - 1]} – '
              '${hijriMonthNames[hEnd.hMonth - 1]} ${hEnd.hYear}';

    return FeatureCard(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 14),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                icon: const AppIcon(Icons.chevron_left_rounded),
                onPressed: () => onMonth(-1),
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      DateFormat.yMMMM(locale).format(month),
                      style: AppTypography.body(
                        context,
                        size: 16,
                        weight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      hijriSpan,
                      style: AppTypography.caption(context, size: 11),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const AppIcon(Icons.chevron_right_rounded),
                onPressed: () => onMonth(1),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              for (var i = 0; i < 7; i++)
                Expanded(
                  child: Center(
                    child: Text(
                      material.narrowWeekdays[(firstWeekday + i) % 7],
                      style: AppTypography.caption(context, size: 11),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          for (var r = 0; r < rows; r++)
            Row(
              children: [
                for (var c = 0; c < 7; c++)
                  Expanded(
                    child: Builder(
                      builder: (context) {
                        final day = r * 7 + c - lead + 1;
                        if (day < 1 || day > days) {
                          return const SizedBox(height: 50);
                        }
                        final date = DateTime(month.year, month.month, day);
                        return _DayCell(
                          date: date,
                          kind: fastDayFor(date),
                          entry: store.entryOn(date),
                          isToday: date == today,
                          isFuture: date.isAfter(today),
                          onTap: () => onDay(date),
                        );
                      },
                    ),
                  ),
              ],
            ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 14,
            runSpacing: 6,
            alignment: WrapAlignment.center,
            children: [
              _Legend(
                color: accent,
                filled: true,
                text: l10n.fastingLegendFasted,
              ),
              _Legend(
                color: accent,
                filled: false,
                text: l10n.fastingSunnahTag,
              ),
              _Legend(
                color: Colors.redAccent,
                filled: false,
                text: l10n.fastingLegendForbidden,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            l10n.fastingThisMonth(store.fastedInMonth(month.year, month.month)),
            style: AppTypography.caption(context, size: 12),
          ),
        ],
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.date,
    required this.kind,
    required this.entry,
    required this.isToday,
    required this.isFuture,
    required this.onTap,
  });

  final DateTime date;
  final FastDay kind;
  final FastEntry? entry;
  final bool isToday;
  final bool isFuture;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.adaptiveAccent(context);
    final text = AppColors.adaptiveText(context);
    final fasted = entry != null;
    final Color? fill;
    final Color border;
    if (fasted) {
      fill = accent;
      border = accent;
    } else if (kind.forbidden) {
      fill = Colors.redAccent.withValues(alpha: .10);
      border = Colors.redAccent.withValues(alpha: .55);
    } else if (kind.recommended || kind.obligatory) {
      fill = accent.withValues(alpha: .10);
      border = accent.withValues(alpha: .55);
    } else {
      fill = null;
      border = Colors.transparent;
    }
    final fg = fasted
        ? (AppColors.isDark(context) ? Colors.black : Colors.white)
        : text.withValues(alpha: isFuture ? .55 : 1);
    final hDay = HijriCalendar.fromDate(date).hDay;
    return Padding(
      padding: const EdgeInsets.all(2),
      child: Material(
        color: fill ?? Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: isToday && !fasted ? text : border,
            width: isToday ? 1.6 : 1,
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: SizedBox(
            height: 46,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${date.day}',
                      style: TextStyle(
                        color: fg,
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      '$hDay',
                      style: TextStyle(
                        color: fg.withValues(alpha: .7),
                        fontSize: 9.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                if (entry == FastEntry.qada)
                  Positioned(
                    top: 3,
                    right: 4,
                    child: AppIcon(Icons.history_rounded, size: 10, color: fg),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({
    required this.color,
    required this.filled,
    required this.text,
  });

  final Color color;
  final bool filled;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: filled ? color : color.withValues(alpha: .12),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: color.withValues(alpha: .7)),
          ),
        ),
        const SizedBox(width: 5),
        Text(text, style: AppTypography.caption(context, size: 11)),
      ],
    );
  }
}

class _UpcomingTile extends StatelessWidget {
  const _UpcomingTile({required this.upcoming, required this.today});

  final UpcomingFast upcoming;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final days = (upcoming.date.difference(today).inHours / 24).round();
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: ArtCard(
        art: _fastArt(upcoming.kind),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            ArtIcon(_kindIcon(upcoming.kind), size: 36),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    fastDayLabel(l10n, upcoming.kind),
                    style: AppTypography.body(
                      context,
                      size: 14,
                      weight: FontWeight.w800,
                      color: OnArt.title,
                      shadows: OnArt.shadow,
                    ),
                  ),
                  Text(
                    DateFormat.MMMEd(locale).format(upcoming.date),
                    style: AppTypography.caption(
                      context,
                      size: 12,
                      color: OnArt.caption,
                      shadows: OnArt.shadow,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            ArtBadge(l10n.fastingInDays(days)),
          ],
        ),
      ),
    );
  }
}
