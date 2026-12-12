import 'dart:async';

import '../../../../core/ads/ad_unit_ids.dart';
import '../../../../core/ads/ad_policy.dart';
import '../../../../core/ads/ads_service.dart';
import '../../../../core/ads/inline_native_slots.dart';
import '../../../../core/ads/prayer_screen_ads.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/l10n/localizations_lookup.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/services/premium_service.dart';
import '../../../../core/services/remote_config_service.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/base_app_bar.dart';
import '../../../../core/widgets/feature_scaffold.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../shop/presentation/pages/shop_page.dart';
import '../../data/quran_audio_downloads.dart';
import '../../data/quran_translation_service.dart';
import '../../domain/entities/surah.dart';
import '../provider/quran_provider.dart';
import '../widgets/reciter_picker_sheet.dart';
import '../../../../core/widgets/app_icon.dart';

/// Offline Quran: save the translation in the app language and the
/// recitation audio, surah by surah (free up to a limit) or all at once
/// (Premium).
class QuranDownloadsPage extends StatefulWidget {
  const QuranDownloadsPage({super.key});

  static Future<void> open(BuildContext context) {
    AnalyticsService().trackEvent('offline_downloads_open');
    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => const PrayerScreenAds(
          nativeType: ScreenAds.offlineDownloadsCollap,
          bannerType: ScreenAds.offlineDownloads,
          child: QuranDownloadsPage(),
        ),
      ),
    );
  }

  @override
  State<QuranDownloadsPage> createState() => _QuranDownloadsPageState();
}

/// How many surahs a free user may keep downloaded at once.
int freeAudioSurahLimit() => RemoteConfigService.audioFreeSurahDownloads;

/// Whether one more surah may be downloaded; otherwise shows the limit
/// dialog (with the way to Premium) and returns false.
Future<bool> ensureAudioDownloadAllowed(BuildContext context) async {
  if (PremiumService.instance.isPremium) return true;
  final limit = freeAudioSurahLimit();
  if (QuranAudioDownloads.instance.usedSlots < limit) return true;
  AnalyticsService().trackEvent('offline_limit_hit');
  final l10n = AppLocalizations.of(context);
  final goPremium = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.offlineLimitTitle),
      content: Text(l10n.offlineLimitBody(limit)),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(l10n.offlineGoPremium),
        ),
      ],
    ),
  );
  if (goPremium == true && context.mounted) openPremiumPaywall(context);
  return false;
}

/// The paywall with the yearly Premium plan selected.
void openPremiumPaywall(BuildContext context) {
  AnalyticsService().trackEvent('premium_paywall_open');
  Navigator.of(context).push<void>(
    MaterialPageRoute(
      builder: (_) => const ShopPage(initialProductId: PremiumService.yearlyId),
    ),
  );
}

String formatBytes(int bytes) {
  if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(0)} KB';
  if (bytes < 1024 * 1024 * 1024) {
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
  return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
}

class _QuranDownloadsPageState extends State<QuranDownloadsPage> {
  final _audio = QuranAudioDownloads.instance;
  final _translations = QuranTranslationService.instance;
  late final String _language = appLanguageCode();

  int _usedBytes = 0;
  int _translationSaved = 0;
  bool _translationBusy = false;

  /// Waiting for the rewarded ad that unlocks "download all".
  bool _translationAdLoading = false;

  /// "Download all" shows the video icon until the ad was watched.
  bool _translationNeedsAd = false;

  static const _prefsBox = 'offline_downloads';
  String get _unlockKey => 'translation_unlocked_$_language';

  /// The ad is asked once per language: resuming after a cancel or a lost
  /// connection does not ask again.
  Future<bool> _translationUnlocked() async {
    if (!AdsService.instance.rewardedTranslationEnabled) return true;
    try {
      final box = await Hive.openBox(_prefsBox);
      return box.get(_unlockKey) == true;
    } catch (_) {
      return false;
    }
  }

  Future<void> _markTranslationUnlocked() async {
    try {
      final box = await Hive.openBox(_prefsBox);
      await box.put(_unlockKey, true);
      if (mounted) setState(() => _translationNeedsAd = false);
    } catch (e) {
      debugPrint('Could not save translation unlock: $e');
    }
  }

  /// "Download all" of the translation: one rewarded ad first (unless off,
  /// Premium, or already watched for this language). If no ad can be
  /// loaded at all, the download goes ahead rather than leaving the user
  /// stuck.
  Future<void> _onDownloadTranslationTap() async {
    if (_translationBusy || _translationAdLoading) return;
    if (await _translationUnlocked()) {
      await _downloadTranslation();
      return;
    }
    if (!mounted) return;
    final ads = AdsService.instance;
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    if (!ads.isRewardedReady(RewardedPlacement.translation)) {
      setState(() => _translationAdLoading = true);
      final loaded = await ads.ensureRewarded(RewardedPlacement.translation);
      if (!mounted) return;
      setState(() => _translationAdLoading = false);
      if (!loaded) {
        AnalyticsService().trackEvent('offline_translation_ad_unavailable');
        await _downloadTranslation();
        return;
      }
    }
    var earned = false;
    var closed = false;
    var started = false;
    Future<void> start() async {
      if (started || !earned || !closed) return;
      started = true;
      AnalyticsService().trackEvent(
        'offline_translation_ad_unlock',
        params: {'language': _language},
      );
      await _markTranslationUnlocked();
      if (mounted) await _downloadTranslation();
    }

    final shown = await ads.showRewarded(
      RewardedPlacement.translation,
      onRewarded: (_) {
        earned = true;
        unawaited(start());
      },
      onClosed: () {
        closed = true;
        unawaited(start());
        // The reward can arrive just after the close: wait a moment before
        // saying the ad was skipped.
        Future.delayed(const Duration(seconds: 1), () {
          if (!earned) {
            messenger.showSnackBar(
              SnackBar(content: Text(l10n.offlineTranslationAdSkipped)),
            );
          }
        });
      },
    );
    if (!shown) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.skinAdNotReady)));
    }
  }

  bool _translationCancelled = false;

  @override
  void initState() {
    super.initState();
    _audio.addListener(_onAudioChanged);
    PremiumService.instance.active.addListener(_onChanged);
    unawaited(_refreshSizes());
    _translationUnlocked().then((unlocked) {
      if (mounted) setState(() => _translationNeedsAd = !unlocked);
    });
  }

  @override
  void dispose() {
    _audio.removeListener(_onAudioChanged);
    PremiumService.instance.active.removeListener(_onChanged);
    _translationCancelled = true;
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  // Sizes are re-read when a surah finishes or is removed, not on every
  // progress tick.
  int _lastDoneCount = -1;
  void _onAudioChanged() {
    if (!mounted) return;
    setState(() {});
    if (_audio.downloadedSurahs.length != _lastDoneCount) {
      unawaited(_refreshSizes());
    }
  }

  Future<void> _refreshSizes() async {
    _lastDoneCount = _audio.downloadedSurahs.length;
    final bytes = await _audio.usedBytes();
    final saved = await _translations.savedSurahCount(_language);
    if (!mounted) return;
    setState(() {
      _usedBytes = bytes;
      _translationSaved = saved;
    });
  }

  void _showFailed() {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(AppLocalizations.of(context).offlineDownloadFailed),
      ),
    );
  }

  Future<void> _downloadTranslation() async {
    AnalyticsService().trackEvent(
      'offline_translation_download',
      params: {'language': _language},
    );
    setState(() {
      _translationBusy = true;
      _translationCancelled = false;
    });
    final ok = await _translations.downloadAll(
      _language,
      isCancelled: () => _translationCancelled,
      onProgress: (_) {
        if (mounted) unawaited(_refreshSizes());
      },
    );
    if (!mounted) return;
    setState(() => _translationBusy = false);
    await _refreshSizes();
    if (ok) _noteDownloaded();
    if (!ok && !_translationCancelled) _showFailed();
  }

  Future<void> _downloadSurah(QuranProvider provider, Surah surah) async {
    if (!await ensureAudioDownloadAllowed(context)) return;
    AnalyticsService().trackEvent(
      'offline_audio_download',
      params: {'surah': surah.number},
    );
    final ok = await provider.downloadSurahAudio(surah.number);
    if (ok) _noteDownloaded();
    if (!ok && !_audio.takeCancelled(surah.number)) _showFailed();
  }

  Future<void> _downloadAll(QuranProvider provider) async {
    if (!PremiumService.instance.isPremium) {
      openPremiumPaywall(context);
      return;
    }
    AnalyticsService().trackEvent('offline_audio_download_all');
    final ok = await _audio.downloadAll(provider.globalAyahsBySurah);
    if (ok) _noteDownloaded();
    if (!ok && !_audio.takeCancelled()) _showFailed();
  }

  /// A download finished: leaving Quran may show the interstitial.
  static void _noteDownloaded() =>
      AdsService.instance.noteBreak(InterBreak.downloadDone);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = context.watch<QuranProvider>();
    final surahs = [...provider.surahsAll]
      ..sort((a, b) => a.number.compareTo(b.number));
    final premium = PremiumService.instance.isPremium;
    final hasTranslation = QuranTranslationService.keyFor(_language) != null;

    // 114 surahs: a native after the 1st, then every 12 (at most 4).
    final adSlots = InlineNativeSlots(
      itemCount: surahs.length,
      interval: 12,
      maxAds: 4,
    );

    return FeatureScaffold(
      title: l10n.offlineDownloads,
      subtitle: l10n.offlineDownloadsSubtitle,
      body: ListView.builder(
        padding: EdgeInsets.fromLTRB(
          20,
          AppBaseAppBar.contentInset(context) + 16,
          20,
          28 + MediaQuery.paddingOf(context).bottom,
        ),
        itemCount: adSlots.rowCount + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _translationCard(context, l10n, hasTranslation),
                const SizedBox(height: 14),
                _audioCard(context, l10n, provider, premium),
                const SizedBox(height: 14),
              ],
            );
          }
          if (adSlots.isAd(index - 1)) {
            return const InlineNativeCard(
              type: ScreenAds.offlineDownloads,
              margin: EdgeInsets.only(bottom: 8),
            );
          }
          final surah = surahs[adSlots.itemAt(index - 1)];
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _SurahRow(
              surah: surah,
              downloaded: _audio.isDownloaded(surah.number),
              progress: _audio.progressOf(surah.number),
              onDownload: () => _downloadSurah(provider, surah),
              onCancel: () => _audio.cancel(surah.number),
              onDelete: () => _audio.delete(
                surah.number,
                provider.globalAyahsOf(surah.number),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _translationCard(
    BuildContext context,
    AppLocalizations l10n,
    bool hasTranslation,
  ) {
    final muted = AppColors.adaptiveSecondaryText(context);
    final complete = _translationSaved >= 114;
    return FeatureCard(
      child: Row(
        children: [
          const FeatureIcon(AppIcons.translate),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.offlineTranslationTitle,
                  style: AppTypography.body(
                    context,
                    size: 15,
                    weight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  hasTranslation
                      ? l10n.offlineTranslationSaved(_translationSaved)
                      : l10n.offlineTranslationBuiltIn,
                  style: AppTypography.body(context, size: 12.5, color: muted),
                ),
                if (_translationBusy) ...[
                  const SizedBox(height: 8),
                  LinearProgressIndicator(value: _translationSaved / 114),
                ],
              ],
            ),
          ),
          if (hasTranslation) ...[
            const SizedBox(width: 10),
            if (complete)
              AppIcon(AppIcons.offlinePin, color: AppColors.emerald)
            else if (_translationBusy)
              IconButton(
                tooltip: MaterialLocalizations.of(context).cancelButtonLabel,
                onPressed: () => setState(() => _translationCancelled = true),
                icon: const AppIcon(AppIcons.close),
              )
            else if (_translationAdLoading)
              const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2.5),
              )
            else
              FilledButton.tonalIcon(
                onPressed: _onDownloadTranslationTap,
                icon: _translationNeedsAd
                    ? const AppIcon(Icons.ondemand_video_rounded, size: 18)
                    : const SizedBox.shrink(),
                label: Text(l10n.offlineDownloadAll),
              ),
          ],
        ],
      ),
    );
  }

  Widget _audioCard(
    BuildContext context,
    AppLocalizations l10n,
    QuranProvider provider,
    bool premium,
  ) {
    final muted = AppColors.adaptiveSecondaryText(context);
    final accent = AppColors.adaptiveAccent(context);
    final allDone =
        surahsDone(provider) >= 114 && provider.surahsAll.isNotEmpty;
    return FeatureCard(
      highlight: !premium,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const FeatureIcon(AppIcons.headphones),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.offlineAudioTitle,
                      style: AppTypography.body(
                        context,
                        size: 15,
                        weight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      l10n.offlineAudioUsed(
                        _audio.reciterName,
                        formatBytes(_usedBytes),
                      ),
                      style: AppTypography.body(
                        context,
                        size: 12.5,
                        color: muted,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () async {
                  AnalyticsService().trackButtonTap('downloads', 'reciter');
                  await ReciterPickerSheet.show(context);
                  unawaited(_refreshSizes());
                },
                child: Text(l10n.reciterChange),
              ),
            ],
          ),
          if (!premium) ...[
            const SizedBox(height: 10),
            Text(
              l10n.offlineAudioFreeLimit(freeAudioSurahLimit()),
              style: AppTypography.body(context, size: 12.5, color: muted),
            ),
          ],
          const SizedBox(height: 12),
          if (allDone)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppIcon(AppIcons.offlinePin, color: AppColors.emerald),
                const SizedBox(width: 6),
                Text(
                  l10n.offlineAvailable,
                  style: AppTypography.body(context, weight: FontWeight.w800),
                ),
              ],
            )
          else if (_audio.downloadingAll)
            OutlinedButton.icon(
              onPressed: _audio.cancelAll,
              icon: const AppIcon(AppIcons.close),
              label: Text(
                '${MaterialLocalizations.of(context).cancelButtonLabel} · '
                '${surahsDone(provider)}/114',
              ),
            )
          else
            FilledButton.icon(
              onPressed: () => _downloadAll(provider),
              style: FilledButton.styleFrom(
                backgroundColor: accent,
                foregroundColor: AppColors.isDark(context)
                    ? AppColors.darkBackground
                    : Colors.white,
                minimumSize: const Size.fromHeight(46),
              ),
              icon: AppIcon(premium ? AppIcons.download : AppIcons.lock),
              label: Text(l10n.offlineAudioDownloadQuran),
            ),
        ],
      ),
    );
  }

  int surahsDone(QuranProvider provider) => _audio.downloadedSurahs.length;
}

class _SurahRow extends StatelessWidget {
  const _SurahRow({
    required this.surah,
    required this.downloaded,
    required this.progress,
    required this.onDownload,
    required this.onCancel,
    required this.onDelete,
  });

  final Surah surah;
  final bool downloaded;
  final double? progress;
  final VoidCallback onDownload;
  final VoidCallback onCancel;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final muted = AppColors.adaptiveSecondaryText(context);
    final accent = AppColors.adaptiveAccent(context);
    final busy = progress != null;
    return FeatureCard(
      padding: const EdgeInsets.fromLTRB(14, 8, 6, 8),
      child: Row(
        children: [
          SizedBox(
            width: 32,
            child: Text(
              '${surah.number}',
              textAlign: TextAlign.center,
              style: AppTypography.body(
                context,
                color: accent,
                weight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  surah.englishName,
                  style: AppTypography.body(
                    context,
                    size: 14,
                    weight: FontWeight.w800,
                  ),
                ),
                Text(
                  downloaded
                      ? l10n.offlineAvailable
                      : l10n.surahAyahCount(surah.numberOfAyahs),
                  style: AppTypography.body(
                    context,
                    size: 12,
                    color: downloaded ? _offlineGreen(context) : muted,
                  ),
                ),
              ],
            ),
          ),
          if (busy)
            SizedBox(
              width: 48,
              height: 48,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 28,
                    height: 28,
                    child: CircularProgressIndicator(
                      value: progress == 0 ? null : progress,
                      strokeWidth: 3,
                    ),
                  ),
                  IconButton(
                    tooltip: MaterialLocalizations.of(
                      context,
                    ).cancelButtonLabel,
                    onPressed: onCancel,
                    icon: const AppIcon(AppIcons.close, size: 16),
                  ),
                ],
              ),
            )
          else if (downloaded)
            IconButton(
              tooltip: l10n.offlineRemoveDownload,
              onPressed: onDelete,
              icon: AppIcon(AppIcons.deleteOutline, color: muted),
            )
          else
            IconButton(
              tooltip: l10n.offlineDownloadAudio,
              onPressed: onDownload,
              icon: AppIcon(AppIcons.download, color: accent),
            ),
        ],
      ),
    );
  }
}

/// Green for "available offline" that stays readable on the dark theme.
Color _offlineGreen(BuildContext context) =>
    AppColors.isDark(context) ? const Color(0xFF6EE7B7) : AppColors.emerald;
