import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_icons.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/analytics_service.dart';
import '../../core/services/notification_service.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/art_card.dart';
import '../../core/widgets/feature_scaffold.dart';
import '../../language/generated/app_localizations.dart';
import '../azkar/data/azkar_repository.dart';
import '../azkar/presentation/pages/azkar_reader_page.dart';
import '../home/domain/entities/prayer_time.dart';
import '../home/presentation/providers/prayer_time_provider.dart';
import '../onboarding/presentation/pages/onboarding_gate.dart';
import 'ramadan_service.dart';
import '../../core/widgets/base_app_bar.dart';
import '../../core/offline/offline_gate.dart';
import '../../core/offline/offline_guard.dart';
import '../../core/widgets/app_icon.dart';

class RamadanPage extends StatefulWidget {
  const RamadanPage({super.key});

  @override
  State<RamadanPage> createState() => _RamadanPageState();
}

class _RamadanPageState extends State<RamadanPage> {
  @override
  void initState() {
    super.initState();
    AnalyticsService().trackScreenView('ramadan', source: 'home');
    RamadanService.instance.ensureLoaded();
  }

  Future<void> _openIftarDua() async {
    final categories = await AzkarRepository.instance.load();
    final iftar = categories.where((c) => c.key == 'iftar').firstOrNull;
    if (iftar == null || !mounted) return;
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => AzkarReaderPage(category: iftar)));
  }

  @override
  Widget build(BuildContext context) =>
      OfflineGuard(feature: OfflineFeature.ramadan, builder: _buildPage);

  Widget _buildPage(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final status = RamadanService.statusFor(DateTime.now());
    final times = {
      for (final p in context.watch<PrayerTimeProvider>().prayerTimes)
        p.type: p.time,
    };
    return FeatureScaffold(
      title: l10n.ramadanTitle,
      subtitle: l10n.ramadanSubtitle,
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          20,
          AppBaseAppBar.contentInset(context) + 16,
          20,
          28,
        ),
        children: [
          _StatusCard(status: status),
          const SizedBox(height: 14),
          // Only the countdown rebuilds every second, not the whole page.
          _EverySecond(
            builder: (_) => _TimesCard(
              fajr: times[PrayerType.fajr],
              maghrib: times[PrayerType.maghrib],
              inRamadan: status.inRamadan,
            ),
          ),
          const SizedBox(height: 14),
          _SuhoorReminderCard(inRamadan: status.inRamadan),
          const SizedBox(height: 10),
          ArtCard(
            art: CardArt.ramadanDua,
            padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
            onTap: _openIftarDua,
            child: Row(
              children: [
                const ArtIcon(Icons.restaurant_menu_rounded),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.ramadanDuaIftar,
                    style: AppTypography.body(
                      context,
                      size: 14,
                      weight: FontWeight.w800,
                      color: OnArt.title,
                      shadows: OnArt.shadow,
                    ),
                  ),
                ),
                const ArtChevron(),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _FastLog(status: status),
        ],
      ),
    );
  }
}

/// Rebuilds [builder] once a second (the suhoor / iftar countdown).
class _EverySecond extends StatefulWidget {
  const _EverySecond({required this.builder});

  final WidgetBuilder builder;

  @override
  State<_EverySecond> createState() => _EverySecondState();
}

class _EverySecondState extends State<_EverySecond> {
  late final Timer _timer = Timer.periodic(
    const Duration(seconds: 1),
    (_) => setState(() {}),
  );

  @override
  void initState() {
    super.initState();
    _timer;
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context);
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.status});

  final RamadanStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ArtCard(
      art: CardArt.ramadanStatus,
      padding: const EdgeInsets.all(20),
      radius: 24,
      minHeight: 96,
      highlight: true,
      child: Row(
        children: [
          AppIcon(AppIcons.ramadan, color: AppColors.softGold, size: 40),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  status.inRamadan
                      ? l10n.ramadanDayOf(status.day)
                      : l10n.ramadanDaysUntil(status.daysUntil),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  status.inRamadan
                      ? 'Ramadan ${status.hijriYear} AH'
                      : 'Ramadan ${status.hijriYear} AH · ${l10n.ramadanStartsOn(DateFormat.yMMMd(l10n.localeName).format(status.start))}',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: .7),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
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

class _TimesCard extends StatelessWidget {
  const _TimesCard({
    required this.fajr,
    required this.maghrib,
    required this.inRamadan,
  });

  final DateTime? fajr;
  final DateTime? maghrib;

  /// Outside Ramadan the countdown is left out: the times are a reference
  /// for voluntary fasts.
  final bool inRamadan;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final fajr = this.fajr;
    final maghrib = this.maghrib;
    if (fajr == null || maghrib == null) {
      return FeatureCard(child: Text(l10n.ramadanNeedLocation));
    }
    final format = DateFormat(l10n.hhMmA, l10n.localeName);
    final now = DateTime.now();
    final (label, target) = now.isBefore(fajr)
        ? (l10n.ramadanUntilSuhoor, fajr)
        : now.isBefore(maghrib)
        ? (l10n.ramadanUntilIftar, maghrib)
        : (l10n.ramadanUntilSuhoor, fajr.add(const Duration(days: 1)));
    final left = target.difference(now);
    String two(int n) => n.toString().padLeft(2, '0');
    final countdown =
        '${two(left.inHours)}:${two(left.inMinutes % 60)}:${two(left.inSeconds % 60)}';
    final accent = AppColors.adaptiveAccent(context);

    Widget time(IconData icon, String title, DateTime at) => Expanded(
      child: Column(
        children: [
          AppIcon(icon, color: accent),
          const SizedBox(height: 6),
          Text(title, style: AppTypography.caption(context, size: 12)),
          Text(
            format.format(at),
            style: AppTypography.body(
              context,
              size: 18,
              weight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );

    return FeatureCard(
      highlight: true,
      padding: const EdgeInsets.all(18),
      child: Column(
        children: [
          if (inRamadan) ...[
            Text(label, style: AppTypography.caption(context, size: 12)),
            const SizedBox(height: 4),
            Text(
              countdown,
              style: AppTypography.screenTitle(
                context,
                size: 34,
                color: accent,
              ),
            ),
          ] else
            Text(
              l10n.ramadanTimesVoluntary,
              textAlign: TextAlign.center,
              style: AppTypography.caption(context, size: 12),
            ),
          const SizedBox(height: 16),
          Row(
            children: [
              time(AppIcons.fajr, l10n.ramadanSuhoorEnds, fajr),
              time(AppIcons.wbTwilight, l10n.ramadanIftar, maghrib),
            ],
          ),
        ],
      ),
    );
  }
}

class _SuhoorReminderCard extends StatelessWidget {
  const _SuhoorReminderCard({required this.inRamadan});

  final bool inRamadan;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ValueListenableBuilder<Box>(
      valueListenable: Hive.box(
        OnboardingGate.boxName,
      ).listenable(keys: const [RamadanService.suhoorKey]),
      builder: (context, box, _) => ArtCard(
        art: CardArt.ramadanSuhoor,
        padding: const EdgeInsets.fromLTRB(14, 8, 6, 8),
        child: Row(
          children: [
            const ArtIcon(Icons.alarm_rounded),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.ramadanSuhoorReminder,
                    style: AppTypography.body(
                      context,
                      size: 14,
                      weight: FontWeight.w800,
                      color: OnArt.title,
                      shadows: OnArt.shadow,
                    ),
                  ),
                  Text(
                    inRamadan
                        ? l10n.ramadanSuhoorReminderSubtitle
                        : l10n.ramadanSuhoorReminderLater,
                    style: AppTypography.caption(
                      context,
                      color: OnArt.caption,
                      shadows: OnArt.shadow,
                    ),
                  ),
                ],
              ),
            ),
            ArtSwitch(
              value: RamadanService.suhoorEnabledIn(box),
              onChanged: (on) async {
                AnalyticsService().trackButtonTap(
                  'ramadan',
                  on ? 'suhoor_on' : 'suhoor_off',
                );
                if (on) await NotificationService().requestPermissions();
                await RamadanService.instance.setSuhoorEnabled(on);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _FastLog extends StatelessWidget {
  const _FastLog({required this.status});

  final RamadanStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final service = RamadanService.instance;
    final accent = AppColors.adaptiveAccent(context);
    final onAccent = AppColors.isDark(context)
        ? AppColors.darkBackground
        : Colors.white;
    return ListenableBuilder(
      listenable: service,
      builder: (context, _) {
        final year = status.hijriYear;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.ramadanFastLog,
                    style: AppTypography.sectionTitle(context),
                  ),
                ),
                Text(
                  l10n.ramadanFastCount(
                    service.fastedCount(year, status.length),
                    status.length,
                  ),
                  style: AppTypography.caption(
                    context,
                    color: accent,
                    size: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            FeatureCard(
              padding: const EdgeInsets.all(12),
              child: GridView.count(
                // Without it the grid adds the app bar inset on top (the
                // page draws under the bar) and leaves a big empty band.
                padding: EdgeInsets.zero,
                crossAxisCount: 7,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                children: [
                  for (var d = 1; d <= status.length; d++)
                    _DayCell(
                      day: d,
                      fasted: service.isFasted(year, d),
                      enabled: status.inRamadan && d <= status.day,
                      accent: accent,
                      onAccent: onAccent,
                      onTap: () {
                        AnalyticsService().trackButtonTap(
                          'ramadan',
                          service.isFasted(year, d)
                              ? 'fast_unmark'
                              : 'fast_mark',
                        );
                        service.toggleFast(year, d);
                      },
                      onLockedTap: () => _explainLocked(context, d),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              status.inRamadan
                  ? l10n.ramadanFastHint
                  : l10n.ramadanLogLocked(_startText(context)),
              style: AppTypography.caption(context),
            ),
            if (!status.inRamadan) _LastRamadanSummary(year: year - 1),
          ],
        );
      },
    );
  }
}

extension on _FastLog {
  String _startText(BuildContext context) => DateFormat.yMMMd(
    AppLocalizations.of(context).localeName,
  ).format(status.start);

  /// A day that cannot be marked yet says why instead of doing nothing.
  void _explainLocked(BuildContext context, int day) {
    final l10n = AppLocalizations.of(context);
    HapticFeedback.selectionClick();
    final text = status.inRamadan
        ? l10n.ramadanDayNotYet(day)
        : l10n.ramadanLogLocked(_startText(context));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }
}

/// Outside Ramadan: how last Ramadan went, when anything was logged.
class _LastRamadanSummary extends StatelessWidget {
  const _LastRamadanSummary({required this.year});

  final int year;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final service = RamadanService.instance;
    final length = HijriCalendar().getDaysInMonth(year, 9);
    final count = service.fastedCount(year, length);
    if (count == 0) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: FeatureCard(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
        child: Row(
          children: [
            const FeatureIcon(Icons.history_rounded),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                l10n.ramadanLastYear(year, count, length),
                style: AppTypography.body(
                  context,
                  size: 13.5,
                  weight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.fasted,
    required this.enabled,
    required this.accent,
    required this.onAccent,
    required this.onTap,
    required this.onLockedTap,
  });

  final VoidCallback onLockedTap;

  final int day;
  final bool fasted;
  final bool enabled;
  final Color accent;
  final Color onAccent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: enabled ? onTap : onLockedTap,
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: fasted ? accent : accent.withValues(alpha: enabled ? .1 : .04),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          '$day',
          style: TextStyle(
            color: fasted
                ? onAccent
                : AppColors.adaptiveText(
                    context,
                  ).withValues(alpha: enabled ? .9 : .35),
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}
