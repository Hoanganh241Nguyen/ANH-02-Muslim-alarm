import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'dart:async';

import '../../../../core/ads/ad_policy.dart';
import '../../../../core/ads/ads_service.dart';
import '../../../../core/ads/ad_unit_ids.dart';
import '../../../../core/ads/inline_native_slots.dart';
import '../../../../core/ads/prayer_screen_ads.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/feature_scaffold.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../../core/services/islamic_reminders_service.dart';
import '../../data/azkar_progress_store.dart';
import '../../data/azkar_repository.dart';
import '../../../share_card/presentation/pages/verse_share_page.dart';
import '../../../../core/widgets/base_app_bar.dart';
import '../../../../core/services/reward_points_service.dart';
import '../../../../core/ads/base_native_ad.dart';
import '../../../../core/widgets/app_icon.dart';

/// Reads one category: tap a card to count it down; a finished card moves
/// the list on to the next one. Today's counts are kept, so the reader picks
/// up where it was left.
class AzkarReaderPage extends StatefulWidget {
  const AzkarReaderPage({super.key, required this.category});

  final AzkarCategory category;

  @override
  State<AzkarReaderPage> createState() => _AzkarReaderPageState();
}

class _AzkarReaderPageState extends State<AzkarReaderPage> {
  late List<int> _remaining;
  late final List<GlobalKey> _keys;

  List<Zikr> get _items => widget.category.items;

  final _progress = AzkarProgressStore.instance;

  @override
  void initState() {
    super.initState();
    _keys = [for (final _ in _items) GlobalKey()];
    _remaining = [for (final z in _items) z.count];
    _progress.ensureLoaded().then((_) {
      final saved = _progress.remaining(widget.category.key, _items.length);
      if (saved != null && mounted) setState(() => _remaining = saved);
    });
  }

  // Finished the whole category during this visit: leaving it is then a
  // natural break for the in-app interstitial.
  bool _finishedThisVisit = false;

  @override
  void dispose() {
    if (_finishedThisVisit) {
      unawaited(AdsService.instance.onNaturalBreak(InterBreak.azkarDone));
    }
    super.dispose();
  }

  void _reset() {
    _remaining = [for (final z in _items) z.count];
    _save();
  }

  void _save() => _progress.save(widget.category.key, _remaining);

  int get _doneCount => _remaining.where((r) => r == 0).length;

  void _tap(int index) {
    if (_remaining[index] == 0) return;
    setState(() => _remaining[index]--);
    _save();
    // One dhikr left: load the interstitial now, so it is ready when the
    // finished category is closed (and is not loaded for unfinished ones).
    if (_items.length - _doneCount <= 1) {
      AdsService.instance.warmInterstitial(InterTrigger.azkarDone);
    }
    if (_remaining[index] > 0) {
      HapticFeedback.selectionClick();
      return;
    }
    HapticFeedback.mediumImpact();
    if (_doneCount == _items.length) {
      AnalyticsService().trackButtonTap(
        'azkar',
        'finish_${widget.category.key}',
      );
      // Already read today: no need for today's reminder.
      IslamicRemindersService.instance.skipAzkarToday(widget.category.key);
      RewardPointsService.instance.complete(DailyTask.azkar);
      _finishedThisVisit = true;
      return;
    }
    final next = _remaining.indexWhere((r) => r > 0, index);
    final target = next == -1 ? _remaining.indexWhere((r) => r > 0) : next;
    final ctx = target == -1 ? null : _keys[target].currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOut,
        alignment: .05,
      );
    }
  }

  /// Long categories (Morning, Evening...) get a native after the 1st dua,
  /// then every 5; short ones none.
  InlineNativeSlots get _adSlots =>
      InlineNativeSlots(itemCount: _items.length, interval: 5, first: 1);

  /// Opened from several screens, so it brings its own ads.
  @override
  Widget build(BuildContext context) => PrayerScreenAds(
    nativeType: ScreenAds.azkarReaderCollap,
    bannerType: ScreenAds.feature,
    child: Builder(builder: _buildPage),
  );

  Widget _buildPage(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = AppColors.adaptiveAccent(context);
    final allDone = _doneCount == _items.length;
    return FeatureScaffold(
      title: widget.category.title(l10n),
      subtitle: '$_doneCount / ${_items.length}',
      actions: [
        IconButton(
          tooltip: l10n.azkarReset,
          icon: AppIcon(
            Icons.restart_alt_rounded,
            color: AppColors.adaptiveText(context),
          ),
          onPressed: () => setState(_reset),
        ),
      ],
      // The list starts under the bar and scrolls beneath it, so nothing is
      // left behind when the bar folds away on scroll.
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              scrollCacheExtent: kListAdPrefetchExtent,
              padding: EdgeInsets.fromLTRB(
                16,
                AppBaseAppBar.contentInset(context),
                16,
                28,
              ),
              itemCount: _adSlots.rowCount + 2,
              itemBuilder: (context, listRow) {
                if (listRow == 0) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(2),
                      child: LinearProgressIndicator(
                        value: _items.isEmpty ? 0 : _doneCount / _items.length,
                        minHeight: 3,
                        color: accent,
                        backgroundColor: accent.withValues(alpha: .12),
                      ),
                    ),
                  );
                }
                final row = listRow - 1;
                if (row < _adSlots.rowCount && _adSlots.isAd(row)) {
                  return const InlineNativeCard(type: ScreenAds.azkarReader);
                }
                final i = row == _adSlots.rowCount
                    ? _items.length
                    : _adSlots.itemAt(row);
                if (i == _items.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      allDone ? l10n.azkarAllDone : l10n.azkarTapToCount,
                      textAlign: TextAlign.center,
                      style: AppTypography.caption(
                        context,
                        size: 12,
                        color: allDone ? accent : null,
                      ),
                    ),
                  );
                }
                return Padding(
                  key: _keys[i],
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _ZikrCard(
                    zikr: _items[i],
                    remaining: _remaining[i],
                    onTap: () => _tap(i),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ZikrCard extends StatelessWidget {
  const _ZikrCard({
    required this.zikr,
    required this.remaining,
    required this.onTap,
  });

  final Zikr zikr;
  final int remaining;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = AppColors.adaptiveAccent(context);
    final done = remaining == 0;
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 250),
      opacity: done ? .55 : 1,
      child: FeatureCard(
        onTap: onTap,
        highlight: !done,
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              zikr.text,
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
              style: AppTypography.arabic(
                color: AppColors.adaptiveText(context),
                size: 22,
                weight: FontWeight.w400,
                height: 1.9,
              ),
            ),
            if (zikr.transliteration.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                zikr.transliteration,
                style: AppTypography.body(
                  context,
                  size: 13,
                  weight: FontWeight.w600,
                  color: AppColors.adaptiveAccent(context),
                ).copyWith(fontStyle: FontStyle.italic),
              ),
            ],
            if (zikr.translationFor(l10n.localeName).isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(
                zikr.translationFor(l10n.localeName),
                style: AppTypography.body(
                  context,
                  size: 13,
                  weight: FontWeight.w500,
                  color: AppColors.adaptiveText(context).withValues(alpha: .8),
                ),
              ),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Text(
                    zikr.source.isEmpty ? '' : l10n.azkarSource(zikr.source),
                    style: AppTypography.caption(context),
                  ),
                ),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  tooltip: l10n.shareAsImage,
                  icon: AppIcon(
                    Icons.ios_share_rounded,
                    size: 20,
                    color: AppColors.adaptiveAccent(context),
                  ),
                  onPressed: () => VerseSharePage.open(
                    context,
                    VerseShareContent(
                      arabic: zikr.text,
                      transliteration: zikr.transliteration,
                      translation: zikr.translationFor(l10n.localeName),
                      reference: zikr.source,
                    ),
                  ),
                ),
                if (zikr.count > 1 && !done)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Text(
                      l10n.azkarRepeat(zikr.count),
                      style: AppTypography.caption(context),
                    ),
                  ),
                Container(
                  constraints: const BoxConstraints(minWidth: 44),
                  height: 32,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: done ? accent : accent.withValues(alpha: .14),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: done
                      ? AppIcon(
                          Icons.check_rounded,
                          size: 18,
                          color: AppColors.isDark(context)
                              ? AppColors.darkBackground
                              : Colors.white,
                        )
                      : Text(
                          '$remaining',
                          style: AppTypography.body(
                            context,
                            size: 14,
                            weight: FontWeight.w900,
                            color: accent,
                          ),
                        ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
