import 'dart:async';

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/services/analytics_service.dart';
import '../../core/services/notification_service.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/feature_scaffold.dart';
import '../../language/generated/app_localizations.dart';
import '../azkar/data/azkar_repository.dart';
import '../azkar/presentation/pages/azkar_reader_page.dart';
import '../home/domain/entities/prayer_time.dart';
import '../home/presentation/providers/prayer_time_provider.dart';
import '../onboarding/presentation/pages/onboarding_gate.dart';
import 'ramadan_service.dart';
import '../../core/widgets/base_app_bar.dart';

class RamadanPage extends StatefulWidget {
  const RamadanPage({super.key});

  @override
  State<RamadanPage> createState() => _RamadanPageState();
}

class _RamadanPageState extends State<RamadanPage> {
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    AnalyticsService().trackScreenView('ramadan', source: 'home');
    RamadanService.instance.ensureLoaded();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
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
  Widget build(BuildContext context) {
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
          _TimesCard(
            fajr: times[PrayerType.fajr],
            maghrib: times[PrayerType.maghrib],
          ),
          const SizedBox(height: 14),
          const _SuhoorReminderCard(),
          const SizedBox(height: 10),
          FeatureCard(
            padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
            onTap: _openIftarDua,
            child: Row(
              children: [
                const FeatureIcon(Icons.restaurant_menu_rounded),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.ramadanDuaIftar,
                    style: AppTypography.body(
                      context,
                      size: 14,
                      weight: FontWeight.w800,
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.adaptiveSecondaryText(context),
                ),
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

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.status});

  final RamadanStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.emerald, AppColors.darkBackground],
        ),
        border: Border.all(color: AppColors.softGold.withValues(alpha: .25)),
      ),
      child: Row(
        children: [
          Icon(Icons.nights_stay_rounded, color: AppColors.softGold, size: 40),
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
                  'Ramadan ${status.hijriYear} AH',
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
  const _TimesCard({required this.fajr, required this.maghrib});

  final DateTime? fajr;
  final DateTime? maghrib;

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
          Icon(icon, color: accent),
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
          Text(label, style: AppTypography.caption(context, size: 12)),
          const SizedBox(height: 4),
          Text(
            countdown,
            style: AppTypography.screenTitle(context, size: 34, color: accent),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              time(Icons.wb_twilight_rounded, l10n.ramadanSuhoorEnds, fajr),
              time(Icons.nights_stay_rounded, l10n.ramadanIftar, maghrib),
            ],
          ),
        ],
      ),
    );
  }
}

class _SuhoorReminderCard extends StatelessWidget {
  const _SuhoorReminderCard();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ValueListenableBuilder<Box>(
      valueListenable: Hive.box(
        OnboardingGate.boxName,
      ).listenable(keys: const [RamadanService.suhoorKey]),
      builder: (context, box, _) => FeatureCard(
        padding: const EdgeInsets.fromLTRB(14, 8, 6, 8),
        child: Row(
          children: [
            const FeatureIcon(Icons.alarm_rounded),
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
                    ),
                  ),
                  Text(
                    l10n.ramadanSuhoorReminderSubtitle,
                    style: AppTypography.caption(context),
                  ),
                ],
              ),
            ),
            Switch.adaptive(
              value: RamadanService.suhoorEnabledIn(box),
              activeThumbColor: AppColors.adaptiveAccent(context),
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
                      onTap: () => service.toggleFast(year, d),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(l10n.ramadanFastHint, style: AppTypography.caption(context)),
          ],
        );
      },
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
  });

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
      onTap: enabled ? onTap : null,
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
