import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../prayer_tracker/data/prayer_tracker_store.dart';
import '../../../prayer_tracker/presentation/widgets/prayer_check_button.dart';
import '../../domain/entities/prayer_time.dart';
import '../providers/prayer_time_provider.dart';

/// Today's five prayers on the Home banner as a slim timeline: name and
/// time, a dot on a line that marks the prayer when tapped (gold check =
/// prayed, ring with a check = due, gold ring = next, small ring = ahead),
/// and each prayer's reminder bell (ring / vibrate / silent). It replaces
/// the old list of five prayer cards.
class HomePrayerTimeline extends StatelessWidget {
  const HomePrayerTimeline({super.key, required this.provider});

  final PrayerTimeProvider provider;

  static String prayerName(AppLocalizations l10n, PrayerType type) =>
      switch (type) {
        PrayerType.fajr => l10n.fajr,
        PrayerType.dhuhr => l10n.dhuhr,
        PrayerType.asr => l10n.asr,
        PrayerType.maghrib => l10n.maghrib,
        PrayerType.isha => l10n.isha,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final prayers = provider.prayerTimes;
    final next = provider.nextPrayer;
    final store = PrayerTrackerStore.instance..ensureLoaded();
    final now = DateTime.now();

    Widget columns(Widget Function(PrayerTime prayer, bool isNext) cell) {
      return Row(
        children: [
          for (final p in prayers)
            Expanded(child: cell(p, next != null && next.type == p.type)),
        ],
      );
    }

    return ListenableBuilder(
      listenable: store,
      builder: (context, _) => Column(
        children: [
          columns(
            (p, isNext) => _Label(
              name: prayerName(l10n, p.type),
              time: DateFormat(l10n.hhMmA, l10n.localeName).format(p.time),
              isNext: isNext,
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 32,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final n = prayers.length;
                final cell = constraints.maxWidth / n;
                // The line runs between the first and last dots; the part
                // up to the next prayer is gold, showing how far the day is.
                final reached = next == null
                    ? n - 1
                    : prayers.indexWhere((p) => p.type == next.type);
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned(
                      left: cell / 2,
                      right: cell / 2,
                      child: Container(
                        height: 2,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: .28),
                          borderRadius: BorderRadius.circular(1),
                        ),
                      ),
                    ),
                    if (reached > 0)
                      Positioned(
                        left: cell / 2,
                        width: cell * reached,
                        child: Container(
                          height: 2,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppColors.softGold.withValues(alpha: .5),
                                AppColors.softGold,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(1),
                          ),
                        ),
                      ),
                    columns((p, isNext) {
                      final day = DateTime(
                        p.time.year,
                        p.time.month,
                        p.time.day,
                      );
                      // Tapping a dot marks the prayer (as the check
                      // buttons did); refused with a note before its time.
                      return Semantics(
                        button: true,
                        label: l10n.markAsPrayed(prayerName(l10n, p.type)),
                        excludeSemantics: true,
                        child: InkResponse(
                          radius: 22,
                          onTap: () => togglePrayerMark(
                            context,
                            prayer: p.type,
                            day: day,
                            startsAt: p.time,
                            source: 'home_timeline',
                          ),
                          child: SizedBox(
                            height: 32,
                            child: Center(
                              child: _Dot(
                                isNext: isNext,
                                isPrayed: store.isPrayed(day, p.type),
                                hasPassed: !p.time.isAfter(now),
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 6),
          columns((p, isNext) => Center(child: _Bell(prayer: p))),
        ],
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label({required this.name, required this.time, required this.isNext});

  final String name;
  final String time;
  final bool isNext;

  @override
  Widget build(BuildContext context) {
    final color = isNext ? AppColors.softGold : Colors.white;
    return Column(
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            name,
            maxLines: 1,
            style: TextStyle(
              color: color.withValues(alpha: isNext ? 1 : .85),
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 2),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            time,
            maxLines: 1,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({
    required this.isNext,
    required this.isPrayed,
    required this.hasPassed,
  });

  final bool isNext;
  final bool isPrayed;

  /// The prayer's time has come, so it can be marked.
  final bool hasPassed;

  @override
  Widget build(BuildContext context) {
    if (isPrayed) {
      return AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          color: AppColors.softGold,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.softGold.withValues(alpha: .45),
              blurRadius: 8,
            ),
          ],
        ),
        child: Icon(
          Icons.check_rounded,
          size: 17,
          color: AppColors.darkBackground,
        ),
      );
    }
    if (hasPassed) {
      // Due and not yet marked: a ring with a faint check invites the tap.
      return Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          color: AppColors.darkBackground.withValues(alpha: .35),
          shape: BoxShape.circle,
          border: Border.all(
            color: isNext ? AppColors.softGold : Colors.white,
            width: 1.8,
          ),
        ),
        child: Icon(
          Icons.check_rounded,
          size: 15,
          color: Colors.white.withValues(alpha: .55),
        ),
      );
    }
    if (isNext) {
      return Container(
        width: 18,
        height: 18,
        decoration: BoxDecoration(
          color: AppColors.darkBackground,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.softGold, width: 3),
          boxShadow: [
            BoxShadow(
              color: AppColors.softGold.withValues(alpha: .55),
              blurRadius: 10,
            ),
          ],
        ),
      );
    }
    // Still ahead.
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        color: AppColors.darkBackground.withValues(alpha: .3),
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white.withValues(alpha: .7),
          width: 1.5,
        ),
      ),
    );
  }
}

/// The prayer's reminder mode; a tap cycles ring → vibrate → silent.
class _Bell extends StatelessWidget {
  const _Bell({required this.prayer});

  final PrayerTime prayer;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final status = prayer.soundStatus;
    final (icon, label, active) = switch (status) {
      SoundStatus.ring => (AppIcons.notifications, l10n.reminderRing, true),
      SoundStatus.vibrate => (AppIcons.vibration, l10n.reminderVibrate, true),
      SoundStatus.silent => (
        AppIcons.notificationsOff,
        l10n.reminderSilent,
        false,
      ),
    };
    final name = HomePrayerTimeline.prayerName(l10n, prayer.type);

    return Semantics(
      button: true,
      label: '$name: $label',
      excludeSemantics: true,
      child: InkResponse(
        radius: 22,
        onTap: () {
          AnalyticsService().trackButtonTap(
            'home',
            'banner_reminder_toggle',
            params: {'prayer': prayer.name, 'from_status': status.name},
          );
          context.read<PrayerTimeProvider>().toggleSoundStatus(prayer.type);
          final nextLabel = switch (status) {
            SoundStatus.ring => l10n.reminderVibrate,
            SoundStatus.vibrate => l10n.reminderSilent,
            SoundStatus.silent => l10n.reminderRing,
          };
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text('$name: $nextLabel'),
                duration: const Duration(seconds: 2),
                behavior: SnackBarBehavior.floating,
              ),
            );
        },
        child: Container(
          width: 32,
          height: 28,
          decoration: BoxDecoration(
            color: active
                ? Colors.white.withValues(alpha: .16)
                : Colors.black.withValues(alpha: .18),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(
            icon,
            size: 16,
            color: active ? Colors.white : Colors.white.withValues(alpha: .55),
          ),
        ),
      ),
    );
  }
}
