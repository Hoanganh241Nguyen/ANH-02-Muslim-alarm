import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../core/ads/ad_unit_ids.dart';
import '../../../../core/ads/ad_policy.dart';
import '../../../../core/ads/ads_service.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/widgets/points_celebration.dart';
import '../../../gamification/presentation/providers/gamification_provider.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../home/domain/entities/prayer_time.dart';
import '../../data/prayer_hasanat_ledger.dart';
import '../../data/prayer_tracker_store.dart';
import 'prayer_check_button.dart' show prayerLabel;
import '../../../../core/widgets/app_icon.dart';

/// Celebration shown after a prayer is marked as prayed: today's progress,
/// the hasanat earned and the streak. Closes itself after a few seconds.
Future<void> showPrayerDonePopup(
  BuildContext context, {
  required PrayerType prayer,
  required DateTime day,
  required int hasanat,
}) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: Colors.black.withValues(alpha: .55),
    transitionDuration: const Duration(milliseconds: 320),
    pageBuilder: (_, _, _) =>
        _PrayerDonePopup(prayer: prayer, day: day, hasanat: hasanat),
    transitionBuilder: (context, animation, _, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutBack,
        reverseCurve: Curves.easeIn,
      );
      return FadeTransition(
        opacity: animation,
        child: ScaleTransition(scale: curved, child: child),
      );
    },
  );
}

class _PrayerDonePopup extends StatefulWidget {
  const _PrayerDonePopup({
    required this.prayer,
    required this.day,
    required this.hasanat,
  });

  final PrayerType prayer;
  final DateTime day;
  final int hasanat;

  @override
  State<_PrayerDonePopup> createState() => _PrayerDonePopupState();
}

class _PrayerDonePopupState extends State<_PrayerDonePopup>
    with SingleTickerProviderStateMixin {
  static const _autoClose = Duration(milliseconds: 3200);

  /// The x2 ad was closed without a reward (skipped): the popup stays this
  /// long before closing itself.
  static const _closeAfterAd = Duration(seconds: 1);

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..forward();
  Timer? _timer;

  // A rewarded ad can double the hasanat. While it is offered the popup
  // stays open so the user has time to choose.
  bool _canDouble = false;
  bool _doubled = false;
  bool _watching = false;

  int get _earned => _doubled ? widget.hasanat * 2 : widget.hasanat;

  @override
  void initState() {
    super.initState();
    final ads = AdsService.instance;
    if (ads.rewardedPrayerX2Enabled &&
        ads.isRewardedReady(RewardedPlacement.prayerX2)) {
      _offerDouble();
      return;
    }
    _timer = Timer(_autoClose, _close);
    // Loaded now, while the popup is up, and offered as soon as it is ready
    // (an ad loaded "for next time" usually expired unseen before the next
    // prayer, which lowered the show rate).
    if (ads.rewardedPrayerX2Enabled && AdPolicy.instance.canShowRewarded()) {
      unawaited(
        ads
            .ensureRewarded(
              RewardedPlacement.prayerX2,
              timeout: _autoClose - const Duration(milliseconds: 600),
            )
            .then((ready) {
              if (ready && mounted && !_closing) {
                _timer?.cancel();
                setState(_offerDouble);
              }
            }),
      );
    }
  }

  bool _closing = false;

  void _offerDouble() {
    _canDouble = true;
    AnalyticsService().trackEvent('prayer_x2_offered');
  }

  Future<void> _watchAd() async {
    if (_watching || _doubled) return;
    _timer?.cancel();
    setState(() => _watching = true);
    AnalyticsService().trackEvent('prayer_x2_tapped');
    final gamification = context.read<GamificationProvider>();
    // The SDK may report the reward before or after the ad closes: grant
    // it when it arrives, even after the close (the close-time check alone
    // missed late rewards).
    var rewarded = false;
    var closed = false;
    var granted = false;
    Future<void> grant() async {
      if (granted || !rewarded) return;
      granted = true;
      AnalyticsService().trackEvent('prayer_x2_rewarded');
      await gamification.addHasanat(widget.hasanat);
      // Held with the mark, so unmarking takes the bonus back too.
      await PrayerHasanatLedger.instance.addHeld(
        widget.day,
        widget.prayer,
        widget.hasanat,
      );
      HapticFeedback.mediumImpact();
      // A reward reported after the close: celebrate now.
      if (closed) _celebrateDoubled();
    }

    final shown = await AdsService.instance.showRewarded(
      RewardedPlacement.prayerX2,
      onRewarded: (_) {
        rewarded = true;
        unawaited(grant());
      },
      onClosed: () async {
        closed = true;
        if (!mounted) return;
        await grant();
        if (granted) {
          _celebrateDoubled();
          return;
        }
        setState(() => _watching = false);
        _timer = Timer(_closeAfterAd, _close);
      },
    );
    if (!shown && mounted) {
      setState(() => _watching = false);
      _timer = Timer(_autoClose, _close);
    }
  }

  /// The x2 reward is in: the popup gives way to the same celebration as
  /// points earned with a rewarded ad (skins page), showing the bonus.
  void _celebrateDoubled() {
    if (_doubled || !mounted) return;
    _doubled = true;
    _timer?.cancel();
    final l10n = AppLocalizations.of(context);
    final navigator = Navigator.of(context);
    _close();
    unawaited(
      showPointsCelebration(
        navigator.context,
        points: widget.hasanat,
        unit: _hasanatUnit(l10n),
        title: l10n.prayerDoneDoubled,
        total: l10n.prayerDoneHasanat(widget.hasanat * 2),
      ),
    );
  }

  /// "hasanat" in the app language, taken from "+{count} hasanat".
  static String _hasanatUnit(AppLocalizations l10n) {
    final unit = l10n
        .prayerDoneHasanat(0)
        .replaceAll(RegExp(r'[+\u2212-]?\s*0\s*'), '')
        .trim();
    return unit.isEmpty ? 'hasanat' : unit;
  }

  void _close() {
    _closing = true;
    if (mounted && Navigator.of(context).canPop()) Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final store = PrayerTrackerStore.instance;
    final count = store.prayedCount(widget.day);
    final allFive = count == PrayerType.values.length;
    final streak = store.currentStreak(widget.day);
    final gold = AppColors.softGold;

    return Center(
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: 312,
          margin: const EdgeInsets.symmetric(horizontal: 24),
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.emerald, AppColors.darkBackground],
            ),
            border: Border.all(color: gold.withValues(alpha: .35)),
            boxShadow: [
              BoxShadow(
                color: gold.withValues(alpha: .18),
                blurRadius: 40,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _Badge(animation: _controller, celebrate: allFive),
              const SizedBox(height: 18),
              Text(
                allFive
                    ? l10n.prayerDoneAllFive
                    : l10n.prayerDoneTitle(prayerLabel(l10n, widget.prayer)),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.w900,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'تَقَبَّلَ ٱللَّٰهُ',
                textDirection: TextDirection.rtl,
                style: AppTypography.arabic(color: gold, size: 22, height: 1.7),
              ),
              Text(
                l10n.prayerDoneAccept,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: .9),
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 18),
              _TodayDots(day: widget.day, current: widget.prayer),
              const SizedBox(height: 8),
              Text(
                l10n.prayerDoneToday(count),
                style: TextStyle(
                  color: Colors.white.withValues(alpha: .92),
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 350),
                    transitionBuilder: (child, a) =>
                        ScaleTransition(scale: a, child: child),
                    child: _Pill(
                      key: ValueKey(_earned),
                      icon: Icons.auto_awesome_rounded,
                      text: l10n.prayerDoneHasanat(_earned),
                    ),
                  ),
                  if (streak > 0)
                    _Pill(
                      icon: Icons.local_fire_department_rounded,
                      text: l10n.streakDays(streak),
                    ),
                ],
              ),
              if (_canDouble) ...[
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: _doubled
                      ? Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              AppIcon(
                                Icons.check_circle_rounded,
                                color: gold,
                                size: 20,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                l10n.prayerDoneDoubled,
                                style: TextStyle(
                                  color: gold,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ],
                          ),
                        )
                      : FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: gold,
                            foregroundColor: AppColors.darkBackground,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(23),
                            ),
                          ),
                          onPressed: _watching ? null : _watchAd,
                          icon: _watching
                              ? SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppColors.darkBackground,
                                  ),
                                )
                              : const AppIcon(Icons.play_circle_fill_rounded),
                          label: Text(
                            l10n.prayerDoneDouble,
                            style: const TextStyle(fontWeight: FontWeight.w900),
                          ),
                        ),
                ),
              ],
              const SizedBox(height: 6),
              TextButton(
                onPressed: _close,
                style: TextButton.styleFrom(foregroundColor: gold),
                child: Text(
                  l10n.prayerDoneContinue,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Gold check that pops in, with a ring that spreads out behind it (and
/// sparkles when all five prayers are done).
class _Badge extends StatelessWidget {
  const _Badge({required this.animation, required this.celebrate});

  final Animation<double> animation;
  final bool celebrate;

  @override
  Widget build(BuildContext context) {
    final gold = AppColors.softGold;
    return SizedBox(
      width: 120,
      height: 120,
      child: AnimatedBuilder(
        animation: animation,
        builder: (context, _) {
          final t = animation.value;
          final pop = Curves.elasticOut.transform((t / .6).clamp(0, 1));
          final ring = Curves.easeOut.transform(t);
          return Stack(
            alignment: Alignment.center,
            children: [
              // Spreading ring.
              Container(
                width: 70 + 50 * ring,
                height: 70 + 50 * ring,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: gold.withValues(alpha: (1 - ring) * .6),
                    width: 2,
                  ),
                ),
              ),
              if (celebrate)
                for (var i = 0; i < 8; i++)
                  Transform.translate(
                    offset: Offset.fromDirection(
                      i * math.pi / 4,
                      30 + 26 * ring,
                    ),
                    child: Opacity(
                      opacity: (1 - ring).clamp(0, 1),
                      child: AppIcon(Icons.star_rounded, color: gold, size: 12),
                    ),
                  ),
              Transform.scale(
                scale: pop,
                child: Container(
                  width: 76,
                  height: 76,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFF6DD8E), Color(0xFFD4AF37)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: gold.withValues(alpha: .45),
                        blurRadius: 24,
                      ),
                    ],
                  ),
                  child: AppIcon(
                    Icons.check_rounded,
                    color: AppColors.darkBackground,
                    size: 44,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _TodayDots extends StatelessWidget {
  const _TodayDots({required this.day, required this.current});

  final DateTime day;
  final PrayerType current;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final store = PrayerTrackerStore.instance;
    final gold = AppColors.softGold;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (final p in PrayerType.values)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Column(
              children: [
                Container(
                  width: p == current ? 14 : 10,
                  height: p == current ? 14 : 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: store.isPrayed(day, p)
                        ? gold
                        : Colors.white.withValues(alpha: .18),
                    border: p == current
                        ? Border.all(color: Colors.white, width: 2)
                        : null,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  prayerLabel(l10n, p),
                  style: TextStyle(
                    color: Colors.white.withValues(
                      alpha: p == current ? 1 : .78,
                    ),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({super.key, required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final gold = AppColors.softGold;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: gold.withValues(alpha: .14),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: gold.withValues(alpha: .35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppIcon(icon, color: gold, size: 15),
          const SizedBox(width: 6),
          Text(
            text,
            style: TextStyle(
              color: gold,
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
