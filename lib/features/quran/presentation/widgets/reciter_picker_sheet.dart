import 'dart:async';

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:provider/provider.dart';

import '../../../../core/services/audio_player_dispose.dart';
import '../../../../core/ads/ad_unit_ids.dart';
import '../../../../core/ads/ads_service.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/services/premium_service.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../data/quran_audio_downloads.dart';
import '../../data/reciter_access.dart';
import '../../data/reciter_preview_cache.dart';
import '../../data/reciters.dart';
import '../../../shop/presentation/pages/shop_page.dart';
import '../provider/quran_provider.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/scroll_fade.dart';

/// Pick the Quran reciter. Every row can play a short sample for free; the
/// free reciters (Alafasy) recite for everyone, the others after a rewarded
/// ad (for a while) or with Premium (ReciterAccess).
class ReciterPickerSheet extends StatefulWidget {
  const ReciterPickerSheet({super.key});

  static Future<void> show(BuildContext context) {
    AnalyticsService().trackButtonTap('reciter', 'open');
    return showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => ChangeNotifierProvider.value(
        value: context.read<QuranProvider>(),
        child: const ReciterPickerSheet(),
      ),
    );
  }

  @override
  State<ReciterPickerSheet> createState() => _ReciterPickerSheetState();
}

class _ReciterPickerSheetState extends State<ReciterPickerSheet> {
  /// Sample ayah: Al-Fatiha 1:1, short and recited by everyone.
  static const int _previewAyah = 1;

  final AudioPlayer _preview = AudioPlayer();
  String? _previewing;
  bool _previewLoading = false;
  StreamSubscription<PlayerState>? _sub;

  @override
  void initState() {
    super.initState();
    // Samples on disk play at once; fetch the missing ones now, while the
    // user reads the list.
    unawaited(
      ReciterPreviewCache.instance.prefetch(Reciters.all, _previewAyah),
    );
    _sub = _preview.playerStateStream.listen((state) {
      if (state.processingState == ProcessingState.completed && mounted) {
        setState(() => _previewing = null);
      }
    });
  }

  @override
  void dispose() {
    _sub?.cancel();
    unawaited(_preview.disposeQuietly());
    super.dispose();
  }

  Future<void> _togglePreview(Reciter reciter) async {
    if (_previewing == reciter.id) {
      await _preview.stop();
      if (mounted) setState(() => _previewing = null);
      return;
    }
    AnalyticsService().trackButtonTap('reciter', 'preview_${reciter.id}');
    // The surah playing underneath would talk over the sample.
    final provider = context.read<QuranProvider>();
    if (provider.isPlaying) provider.togglePlay();
    setState(() {
      _previewing = reciter.id;
      _previewLoading = true;
    });
    try {
      final saved = await ReciterPreviewCache.instance.fileFor(reciter);
      if (saved != null) {
        await _preview.setFilePath(saved.path);
      } else {
        await _preview.setUrl(reciter.remoteUrl(_previewAyah));
      }
      if (!mounted || _previewing != reciter.id) return;
      setState(() => _previewLoading = false);
      // Not awaited: play() completes only when playback ends.
      unawaited(_preview.play());
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _previewing = null;
        _previewLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).offlineDownloadFailed),
        ),
      );
    }
  }

  bool _adLoading = false;

  Future<void> _select(Reciter reciter) async {
    AnalyticsService().trackButtonTap('reciter', 'select_${reciter.id}');
    if (ReciterAccess.instance.isLocked(reciter)) {
      await _offerUnlock(reciter);
      return;
    }
    await _apply(reciter);
  }

  Future<void> _apply(Reciter reciter) async {
    await _preview.stop();
    if (!mounted) return;
    final provider = context.read<QuranProvider>();
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    Navigator.pop(context);
    await provider.setReciter(reciter);
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.reciterChanged(reciter.name))),
    );
  }

  /// A locked reciter was picked: a rewarded ad opens it for a while,
  /// Premium opens every reciter.
  Future<void> _offerUnlock(Reciter reciter) async {
    final ads = AdsService.instance;
    final adOn = ads.rewardedReciterEnabled;
    // Loads while the user reads the choice; usually ready on tap.
    if (adOn) unawaited(ads.loadRewarded(RewardedPlacement.reciter));
    AnalyticsService().trackButtonTap('reciter', 'locked_${reciter.id}');
    final hours = ReciterAccess.instance.unlockDuration.inHours;
    final choice = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        final l10n = AppLocalizations.of(context);
        final accent = AppColors.adaptiveAccent(context);
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppIcon(AppIcons.lock, color: accent, size: 30),
                const SizedBox(height: 10),
                Text(
                  l10n.reciterLockedTitle(reciter.name),
                  textAlign: TextAlign.center,
                  style: AppTypography.body(
                    context,
                    size: 18,
                    weight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.reciterLockedBody(hours),
                  textAlign: TextAlign.center,
                  style: AppTypography.body(
                    context,
                    size: 13,
                    color: AppColors.adaptiveSecondaryText(context),
                  ),
                ),
                const SizedBox(height: 18),
                if (adOn) ...[
                  FilledButton.icon(
                    onPressed: () => Navigator.pop(context, 'ad'),
                    icon: const AppIcon(Icons.play_circle_outline_rounded),
                    label: Text(l10n.reciterWatchAd(hours)),
                  ),
                  const SizedBox(height: 8),
                ],
                OutlinedButton.icon(
                  onPressed: () => Navigator.pop(context, 'premium'),
                  icon: const AppIcon(Icons.workspace_premium_rounded),
                  label: Text(l10n.reciterUnlockAll),
                ),
              ],
            ),
          ),
        );
      },
    );
    if (!mounted) return;
    if (choice == 'premium') {
      AnalyticsService().trackButtonTap('reciter', 'premium_${reciter.id}');
      await _preview.stop();
      if (!mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) =>
              const ShopPage(initialProductId: PremiumService.yearlyId),
        ),
      );
      if (!mounted) return;
      setState(() {}); // Premium bought: the locks go.
      if (ReciterAccess.instance.isUnlocked(reciter)) {
        await _apply(reciter);
      }
    } else if (choice == 'ad') {
      await _watchAd(reciter);
    }
  }

  Future<void> _watchAd(Reciter reciter) async {
    final ads = AdsService.instance;
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    await _preview.stop();
    if (!ads.isRewardedReady(RewardedPlacement.reciter)) {
      setState(() => _adLoading = true);
      await ads.ensureRewarded(RewardedPlacement.reciter);
      if (!mounted) return;
      setState(() => _adLoading = false);
    }
    // The reward may come before or after the close: grant once both did.
    var earned = false;
    var closed = false;
    var granted = false;
    Future<void> grant() async {
      if (granted || !earned || !closed) return;
      granted = true;
      AnalyticsService().trackButtonTap('reciter', 'ad_unlock_${reciter.id}');
      await ReciterAccess.instance.unlock(reciter);
      if (mounted) await _apply(reciter);
    }

    final shown = await ads.showRewarded(
      RewardedPlacement.reciter,
      onRewarded: (_) {
        earned = true;
        unawaited(grant());
      },
      onClosed: () {
        closed = true;
        unawaited(grant());
      },
    );
    if (!shown) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.skinAdNotReady)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final downloads = QuranAudioDownloads.instance;
    final current = downloads.reciter.id;
    final muted = AppColors.adaptiveSecondaryText(context);
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * .85,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 4),
              child: Text(
                l10n.reciterTitle,
                style: AppTypography.body(
                  context,
                  size: 20,
                  weight: FontWeight.w900,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
              child: Text(
                l10n.reciterSubtitle,
                style: AppTypography.body(context, size: 13, color: muted),
              ),
            ),
            if (_adLoading) const LinearProgressIndicator(minHeight: 2),
            Flexible(
              child: ListenableBuilder(
                listenable: ReciterAccess.instance,
                builder: (context, _) => ScrollFade(
                  child: ListView.builder(
                    shrinkWrap: true,
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                    itemCount: Reciters.all.length,
                    itemBuilder: (context, i) {
                      final reciter = Reciters.all[i];
                      return _ReciterRow(
                        reciter: reciter,
                        selected: reciter.id == current,
                        downloaded: downloads.downloadedCountOf(reciter.id),
                        previewing: _previewing == reciter.id,
                        previewLoading:
                            _previewing == reciter.id && _previewLoading,
                        onPreview: () => _togglePreview(reciter),
                        onTap: () => _select(reciter),
                        locked: ReciterAccess.instance.isLocked(reciter),
                        unlockedUntil: ReciterAccess.instance.unlockedUntil(
                          reciter,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _styleLabel(AppLocalizations l10n, ReciterStyle style) =>
    switch (style) {
      ReciterStyle.murattal => l10n.reciterStyleMurattal,
      ReciterStyle.mujawwad => l10n.reciterStyleMujawwad,
      ReciterStyle.muallim => l10n.reciterStyleMuallim,
    };

class _ReciterRow extends StatelessWidget {
  const _ReciterRow({
    required this.reciter,
    required this.selected,
    required this.downloaded,
    required this.previewing,
    required this.previewLoading,
    required this.onPreview,
    required this.onTap,
    required this.locked,
    required this.unlockedUntil,
  });

  /// Needs an ad or Premium to recite with (the preview stays free).
  final bool locked;

  /// End of its ad unlock, shown as the time left.
  final DateTime? unlockedUntil;

  final Reciter reciter;
  final bool selected;
  final int downloaded;
  final bool previewing;
  final bool previewLoading;
  final VoidCallback onPreview;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = AppColors.adaptiveAccent(context);
    final muted = AppColors.adaptiveSecondaryText(context);
    final initials = reciter.name
        .split(RegExp(r'[\s-]+'))
        .where((w) => w.isNotEmpty && w[0] == w[0].toUpperCase())
        .take(2)
        .map((w) => w[0])
        .join();
    final details = [
      _styleLabel(l10n, reciter.style),
      if (reciter.wordTimings) l10n.reciterWordHighlight,
      if (downloaded > 0) l10n.reciterDownloaded(downloaded),
      if (unlockedUntil != null)
        l10n.reciterHoursLeft(
          (unlockedUntil!.difference(DateTime.now()).inMinutes / 60).ceil(),
        ),
    ].join(' · ');
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Material(
        color: selected ? accent.withValues(alpha: .12) : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 4, 8),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 21,
                  backgroundColor: accent.withValues(alpha: .18),
                  child: Text(
                    initials,
                    style: TextStyle(
                      color: accent,
                      fontWeight: FontWeight.w900,
                      fontSize: 14,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        reciter.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.body(
                          context,
                          size: 14.5,
                          weight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        details,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.body(
                          context,
                          size: 12,
                          color: muted,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: l10n.reciterPreview,
                  onPressed: onPreview,
                  icon: previewLoading
                      ? const SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : AppIcon(
                          previewing
                              ? AppIcons.pauseCircleFilled
                              : AppIcons.playCircleFill,
                          color: accent,
                          size: 30,
                        ),
                ),
                SizedBox(
                  width: 28,
                  child: selected
                      ? AppIcon(AppIcons.check, color: accent)
                      : locked
                      ? AppIcon(AppIcons.lock, color: muted, size: 18)
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
