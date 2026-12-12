import 'dart:async';
import '../widgets/list_item_follower.dart';
import '../widgets/audio_settings_sheet.dart';
import '../../../share_card/presentation/pages/verse_share_page.dart';
import 'dart:math' as math;

import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart' show AudioPlayer;
import '../../../../core/constants/app_icons.dart';
import 'package:provider/provider.dart';
import '../../../../core/ads/ad_policy.dart';
import '../../../../core/ads/ad_shimmer.dart';
import '../../../../core/ads/ad_unit_ids.dart';
import '../../../../core/ads/ads_service.dart';
import '../../../../core/services/remote_config_service.dart';
import '../../../../core/ads/base_native_ad.dart';
import '../../../../core/ads/prayer_screen_ads.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/services/ua_events.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/skin_controller.dart';
import '../../../../core/widgets/title_frame.dart';
import '../../../skins/presentation/pages/skin_page.dart';
import '../../../../core/widgets/base_app_bar.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../../core/l10n/localizations_lookup.dart';
import '../../data/quran_translation_service.dart';
import '../../data/word_timings.dart';
import '../widgets/recited_ayah_text.dart';
import '../provider/quran_provider.dart';
import '../widgets/hifz_guide.dart';
import '../widgets/reciter_picker_sheet.dart';
import '../widgets/hifz_sheet.dart';
import '../../domain/hifz.dart';
import '../../domain/entities/ayah.dart';
import '../../domain/entities/surah.dart';
import '../../../../core/widgets/app_bar_scroll_hide.dart';
import '../../data/quran_audio_downloads.dart';
import 'quran_downloads_page.dart';
import '../../../../core/services/reward_points_service.dart';
import '../../../../core/widgets/app_icon.dart';

class SurahDetailPage extends StatefulWidget {
  final Surah surah;

  /// Ayah number to scroll to and briefly highlight once loaded (search
  /// results, bookmarks).
  final int? initialAyah;
  const SurahDetailPage({super.key, required this.surah, this.initialAyah});

  @override
  State<SurahDetailPage> createState() => _SurahDetailPageState();
}

class _SurahDetailPageState extends State<SurahDetailPage> {
  static const int _nativeAdInterval = 8;

  static const _maxInlineNativeAds = RemoteConfigService.nativeQuranDetailMax;

  final Map<int, GlobalKey> _itemKeys = {};
  final GlobalKey _hifzKey = GlobalKey();
  Ayah? _lastScrolledAyah;
  final ScrollController _listController = ScrollController();
  int? _highlightAyah;
  Timer? _highlightTimer;
  late final QuranProvider _quranProvider;

  // Ayah translations in the app language (QuranEnc); null keeps the
  // bundled English.
  Map<int, String>? _translations;
  String? _translationCredit;

  Future<void> _loadTranslation() async {
    final language = appLanguageCode();
    final service = QuranTranslationService.instance;
    if (QuranTranslationService.keyFor(language) == null) return;
    _translations = service.cachedSurah(language, widget.surah.number);
    // Show the text as soon as it is here; the credit line follows.
    final translations = await service.surah(language, widget.surah.number);
    if (!mounted || translations == null) return;
    setState(() => _translations = translations);
    final credit = await service.attribution(language);
    if (!mounted) return;
    setState(() => _translationCredit = credit);
  }

  // Memorisation: hide the Arabic text, revealing an ayah on tap.
  bool _hideText = false;
  final Set<int> _revealed = {};

  Future<void> _openHifz(QuranProvider provider) async {
    final ayahs = provider.ayahs;
    if (ayahs.isEmpty) return;
    final current = provider.currentAyah;
    final initial = current == null
        ? 0
        : ayahs
              .indexWhere((a) => a.number == current.number)
              .clamp(0, ayahs.length - 1);
    AnalyticsService().trackButtonTap(
      'surah_detail',
      'hifz_open',
      params: {'surah_number': widget.surah.number},
    );
    final settings = await showModalBottomSheet<HifzSettings>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => HifzSheet(
        ayahCount: ayahs.length,
        initialIndex: initial,
        current: provider.hifz,
      ),
    );
    if (settings == null || !mounted) return;
    AnalyticsService().trackButtonTap('surah_detail', 'hifz_start');
    setState(() {
      _hideText = settings.hideText;
      _revealed.clear();
    });
    await provider.startHifz(settings);
  }

  Widget _hifzBanner(QuranProvider provider) {
    final l10n = AppLocalizations.of(context);
    final settings = provider.hifz!;
    final progress = provider.hifzProgress;
    final accent = AppColors.adaptiveAccent(context);
    return Material(
      color: AppColors.isDark(context) ? AppColors.darkCard : Colors.white,
      borderRadius: BorderRadius.circular(16),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 6, 6, 6),
        child: Row(
          children: [
            AppIcon(Icons.psychology_rounded, color: accent),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                l10n.hifzStatus(
                  provider.currentAyah?.number ?? settings.startIndex + 1,
                  progress?.repetition ?? 1,
                  settings.repeatEach,
                  progress?.round ?? 1,
                ),
                style: AppTypography.body(
                  context,
                  size: 13,
                  weight: FontWeight.w800,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                setState(() => _hideText = false);
                provider.stopHifz();
              },
              child: Text(l10n.hifzStop),
            ),
          ],
        ),
      ),
    );
  }

  // When the surah was opened: leaving after a real read is a natural
  // break for the in-app interstitial (a quick peek is not).
  final DateTime _openedAt = DateTime.now();

  // Loads the interstitial shortly before the read counts as a real one,
  // so it is ready on leaving, and not at all for a quick peek.
  Timer? _warmTimer;

  /// Two minutes reading counts as today's Quran task (points).
  Timer? _readTaskTimer;

  @override
  void initState() {
    super.initState();
    _quranProvider = context.read<QuranProvider>();
    AnalyticsService().trackScreenView(
      'surah_detail',
      source: 'quran',
      params: {
        'surah_number': widget.surah.number,
        'surah_name': widget.surah.englishName,
      },
    );
    Future.microtask(() async {
      await _quranProvider.loadSurahDetail(widget.surah);
      final target = widget.initialAyah;
      if (target != null && target > 1 && mounted) {
        _lastScrolledAyah = _quranProvider.currentAyah;
        _jumpToAyah(target);
      }
      // The ad unlock of the reciter in use ran out: say why it changed.
      final expired = _quranProvider.takeExpiredReciter();
      if (expired == null || !mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context).reciterExpired(
              expired.name,
              QuranAudioDownloads.instance.reciter.name,
            ),
          ),
        ),
      );
    });
    const warmAfter = RemoteConfigService.interSurahMinReadSeconds - 15;
    _warmTimer = Timer(
      const Duration(seconds: warmAfter),
      () => AdsService.instance.warmInterstitial(InterTrigger.surahExit),
    );
    _readTaskTimer = Timer(
      const Duration(minutes: 2),
      () => RewardPointsService.instance.complete(DailyTask.quran),
    );
    _loadTranslation();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) HifzGuide.maybeShow(context, _hifzKey);
    });
    if (!WordTimings.isLoaded) {
      WordTimings.ensureLoaded().then((_) {
        if (mounted) setState(() {});
      });
    }
  }

  @override
  void dispose() {
    HifzGuide.dismiss();
    _highlightTimer?.cancel();
    _follower.cancel();
    _listController.dispose();
    _warmTimer?.cancel();
    _readTaskTimer?.cancel();
    unawaited(_quranProvider.stopAudio());
    final readSeconds = DateTime.now().difference(_openedAt).inSeconds;
    unawaited(
      UaEvents.instance.quranSessionEnd(
        surah: widget.surah.number,
        seconds: readSeconds,
      ),
    );
    if (readSeconds >= RemoteConfigService.interSurahMinReadSeconds) {
      unawaited(AdsService.instance.onNaturalBreak(InterBreak.surahExit));
    }
    super.dispose();
  }

  /// Brings ayah [number] into view at once and highlights it briefly.
  void _jumpToAyah(int number) {
    final ayahs = _quranProvider.ayahs;
    final index = ayahs.indexWhere((a) => a.number == number);
    if (index <= 0) return;
    setState(() => _highlightAyah = number);
    _highlightTimer?.cancel();
    _highlightTimer = Timer(const Duration(milliseconds: 2600), () {
      if (mounted) setState(() => _highlightAyah = null);
    });
    _follower.bring(index);
  }

  /// Keeps the ayah being read in view, whatever the ads between the ayahs
  /// do (see [ListItemFollower]).
  late final ListItemFollower _follower = ListItemFollower(
    controller: _listController,
    contextOf: (index) => _itemKeys[index]?.currentContext,
    highestBuilt: () {
      var highest = -1;
      _itemKeys.forEach((i, key) {
        if (key.currentContext != null && i > highest) highest = i;
      });
      return highest;
    },
    insets: () {
      final playerShown =
          _quranProvider.hasActiveAudioSession &&
          _quranProvider.currentAyah != null;
      return (
        top: AppBaseAppBar.contentInset(context),
        bottom: playerShown ? 152 : 0,
      );
    },
  );

  void _scrollToCurrentAyah(Ayah? currentAyah, List<Ayah> ayahs) {
    if (currentAyah == null || ayahs.isEmpty) return;
    if (_lastScrolledAyah?.number == currentAyah.number &&
        _lastScrolledAyah?.surahNumber == currentAyah.surahNumber) {
      return;
    }

    final index = ayahs.indexWhere(
      (a) =>
          a.number == currentAyah.number &&
          a.surahNumber == currentAyah.surahNumber,
    );

    if (index != -1) {
      _lastScrolledAyah = currentAyah;
      // The first ayah is already in view under the surah banner: scrolling
      // to it would push the banner out.
      if (index == 0) return;
      _follower.bring(index, duration: const Duration(milliseconds: 600));
    }
  }

  /// Opened from several screens, so it brings its own ads: the pinned
  /// native, then the banner. The audio player sits above them.
  @override
  Widget build(BuildContext context) => PrayerScreenAds(
    nativeType: ScreenAds.surahDetailCollap,
    bannerType: ScreenAds.surahDetail,
    child: Builder(builder: _buildPage),
  );

  Widget _buildPage(BuildContext context) {
    return Consumer<QuranProvider>(
      builder: (context, provider, child) {
        final ayahs = provider.ayahs;
        final isDark = AppColors.isDark(context);
        final textColor = AppColors.adaptiveText(context);
        final mutedColor = AppColors.adaptiveSecondaryText(context);
        final showAudioPlayer =
            provider.hasActiveAudioSession && provider.currentAyah != null;
        _scrollToCurrentAyah(provider.currentAyah, ayahs);

        return AppBarScrollHide(
          child: Scaffold(
            backgroundColor: isDark
                ? AppColors.darkBackground
                : AppColors.ivory,
            extendBodyBehindAppBar: true,
            appBar: AppBaseAppBar(
              backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
              leading: AppBackButton(
                onTap: () {
                  AnalyticsService().trackButtonTap(
                    'surah_detail',
                    'back',
                    params: {'surah_number': widget.surah.number},
                  );
                  Navigator.maybePop(context);
                },
              ),
              title: widget.surah.englishName,
              subtitle: [
                widget.surah.englishTranslate,
                if (widget.surah.onJuz != null)
                  AppLocalizations.of(context).juzNumber(widget.surah.onJuz!),
                if (widget.surah.firstPage != null)
                  AppLocalizations.of(
                    context,
                  ).pageNumber(widget.surah.firstPage!),
              ].join(' • '),
              actions: [
                _HeaderButton(
                  key: _hifzKey,
                  tooltip: AppLocalizations.of(context).hifzTitle,
                  onTap: () => _openHifz(provider),
                  child: HifzIcon(
                    color: textColor,
                    badgeColor: AppColors.adaptiveAccent(context),
                  ),
                ),
                const SizedBox(width: 8),
                _SurahDownloadButton(
                  surahNumber: widget.surah.number,
                  color: textColor,
                ),
                const SizedBox(width: 12),
              ],
            ),
            body: provider.isLoading
                ? Center(
                    child: CircularProgressIndicator(color: AppColors.emerald),
                  )
                : Stack(
                    children: [
                      Listener(
                        // A touch takes over from the jump to an ayah.
                        onPointerDown: (_) => _follower.cancel(),
                        child: ListView.builder(
                          scrollCacheExtent: kListAdPrefetchExtent,
                          controller: _listController,
                          padding: EdgeInsets.fromLTRB(
                            20,
                            AppBaseAppBar.contentInset(context) + 20,
                            20,
                            showAudioPlayer ? 152 : 20,
                          ),
                          itemCount:
                              ayahs.length + 1 + _nativeAdCount(ayahs.length),
                          itemBuilder: (context, index) {
                            if (index == 0) {
                              final credit = _translationCredit;
                              if (credit == null) {
                                return Column(
                                  children: [
                                    _buildSurahBanner(),
                                    _buildBismillah(),
                                  ],
                                );
                              }
                              return Column(
                                children: [
                                  _buildSurahBanner(),
                                  _buildBismillah(),
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 16),
                                    child: Text(
                                      credit,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: mutedColor,
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            }
                            final contentIndex = index - 1;
                            if (_isNativeAdSlot(contentIndex, ayahs.length)) {
                              return _buildInlineNativeAd(isDark);
                            }

                            final ayahIndex = _ayahIndexForContentIndex(
                              contentIndex,
                              ayahs.length,
                            );
                            final ayah = ayahs[ayahIndex];
                            final isPlaying =
                                provider.currentAyah?.number == ayah.number &&
                                provider.currentAyah?.surahNumber ==
                                    ayah.surahNumber;

                            _itemKeys[ayahIndex] ??= GlobalKey();

                            return AnimatedContainer(
                              key: _itemKeys[ayahIndex],
                              duration: const Duration(milliseconds: 400),
                              margin: const EdgeInsets.only(bottom: 24),
                              decoration: BoxDecoration(
                                color: _highlightAyah == ayah.number
                                    ? AppColors.emerald.withValues(alpha: .12)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.adaptiveAccent(
                                        context,
                                      ).withValues(alpha: isDark ? .16 : .12),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: AppColors.adaptiveBorder(
                                          context,
                                          alpha: .14,
                                        ),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 28,
                                          height: 28,
                                          decoration: BoxDecoration(
                                            color: AppColors.adaptiveAccent(
                                              context,
                                            ),
                                            shape: BoxShape.circle,
                                          ),
                                          child: Center(
                                            child: Text(
                                              '${ayah.number}',
                                              style: TextStyle(
                                                color: isDark
                                                    ? AppColors.darkBackground
                                                    : Colors.white,
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Flexible(
                                          child: Text(
                                            [
                                              AppLocalizations.of(
                                                context,
                                              ).juzNumber(ayah.juz),
                                              if (ayah.page != null)
                                                AppLocalizations.of(
                                                  context,
                                                ).pageNumber(ayah.page!),
                                            ].join(' • '),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              color: mutedColor.withValues(
                                                alpha: 0.82,
                                              ),
                                              fontSize: 11,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                        const Spacer(),
                                        IconButton(
                                          icon: AppIcon(
                                            provider.isBookmarked(ayah)
                                                ? AppIcons.bookmark
                                                : AppIcons.bookmarkBorder,
                                            color: AppColors.emerald,
                                            size: 20,
                                          ),
                                          onPressed: () {
                                            AnalyticsService().trackButtonTap(
                                              'surah_detail',
                                              provider.isBookmarked(ayah)
                                                  ? 'ayah_bookmark_remove'
                                                  : 'ayah_bookmark_add',
                                              params: {
                                                'surah_number':
                                                    widget.surah.number,
                                                'ayah': ayah.number,
                                              },
                                            );
                                            provider.toggleBookmark(ayah);
                                          },
                                        ),
                                        IconButton(
                                          tooltip: AppLocalizations.of(
                                            context,
                                          ).shareAsImage,
                                          icon: AppIcon(
                                            Icons.ios_share_rounded,
                                            color: AppColors.emerald,
                                            size: 20,
                                          ),
                                          onPressed: () => VerseSharePage.open(
                                            context,
                                            VerseShareContent(
                                              arabic: ayah.text,
                                              transliteration:
                                                  ayah.transliteration,
                                              translation: ayah.translation,
                                              reference:
                                                  '${widget.surah.englishName} ${widget.surah.number}:${ayah.number}',
                                            ),
                                          ),
                                        ),
                                        IconButton(
                                          icon: AppIcon(
                                            isPlaying && provider.isPlaying
                                                ? AppIcons.pauseCircleFilled
                                                : AppIcons.playCircleFill,
                                            color: AppColors.emerald,
                                            size: 24,
                                          ),
                                          onPressed: () {
                                            AnalyticsService().trackButtonTap(
                                              'surah_detail',
                                              isPlaying && provider.isPlaying
                                                  ? 'ayah_audio_pause'
                                                  : 'ayah_audio_play',
                                              params: {
                                                'surah_number':
                                                    widget.surah.number,
                                                'ayah': ayah.number,
                                              },
                                            );
                                            provider.saveLastRead(
                                              widget.surah,
                                              ayah.number,
                                            );
                                            if (isPlaying) {
                                              provider.togglePlay();
                                            } else {
                                              provider.playAyah(ayah);
                                            }
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  GestureDetector(
                                    onTap: _hideText
                                        ? () => setState(() {
                                            if (!_revealed.remove(ayahIndex)) {
                                              _revealed.add(ayahIndex);
                                            }
                                          })
                                        : null,
                                    child: ImageFiltered(
                                      enabled:
                                          _hideText &&
                                          !_revealed.contains(ayahIndex),
                                      imageFilter: ImageFilter.blur(
                                        sigmaX: 9,
                                        sigmaY: 9,
                                      ),
                                      child: RecitedAyahText(
                                        text: ayah.text,
                                        surah: ayah.surahNumber,
                                        ayah: ayah.number,
                                        player:
                                            isPlaying &&
                                                provider.hasActiveAudioSession
                                            ? provider.audioHandler.player
                                            : null,
                                        highlightColor:
                                            AppColors.adaptiveAccent(context),
                                        style: AppTypography.arabic(
                                          color: textColor,
                                          size: 28,
                                          height: 2.2,
                                        ),
                                      ),
                                    ),
                                  ),
                                  if (ayah.transliteration.isNotEmpty &&
                                      !(_hideText &&
                                          !_revealed.contains(ayahIndex))) ...[
                                    const SizedBox(height: 14),
                                    Text(
                                      ayah.transliteration,
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: textColor,
                                        fontWeight: FontWeight.w700,
                                        height: 1.45,
                                      ),
                                    ),
                                  ],
                                  const SizedBox(height: 16),
                                  Text(
                                    _translations?[ayah.number] ??
                                        ayah.translation,
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: mutedColor,
                                      height: 1.5,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  Divider(
                                    color: isDark
                                        ? AppColors.softGold.withValues(
                                            alpha: .16,
                                          )
                                        : Colors.black12,
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      if (provider.hifz != null)
                        Positioned(
                          left: 16,
                          right: 16,
                          top: 8,
                          child: _hifzBanner(provider),
                        ),
                      if (showAudioPlayer)
                        Positioned(
                          left: 16,
                          right: 16,
                          bottom: 12,
                          child: _buildAudioPlayer(
                            provider,
                            isDark,
                            textColor,
                            mutedColor,
                          ),
                        ),
                    ],
                  ),
          ),
        );
      },
    );
  }

  Widget _buildAudioPlayer(
    QuranProvider provider,
    bool isDark,
    Color textColor,
    Color mutedColor,
  ) {
    final ayah = provider.currentAyah!;
    final surface = isDark ? AppColors.darkSurface : Colors.white;
    final accent = AppColors.adaptiveAccent(context);

    return SafeArea(
      top: false,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: surface.withValues(alpha: .96),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.adaptiveBorder(context)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? .32 : .12),
              blurRadius: 26,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: isDark ? .18 : .10),
                      shape: BoxShape.circle,
                    ),
                    child: AppIcon(AppIcons.graphicEq, color: accent),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${widget.surah.englishName} • Ayah ${ayah.number}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.body(
                            context,
                            color: textColor,
                            size: 13,
                            weight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          ayah.text,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textDirection: TextDirection.rtl,
                          style: AppTypography.arabic(
                            color: mutedColor,
                            size: 16,
                            height: 1.25,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: AppLocalizations.of(context).stopAudio,
                    onPressed: () {
                      AnalyticsService().trackButtonTap(
                        'surah_detail',
                        'audio_player_stop',
                        params: {
                          'surah_number': widget.surah.number,
                          'ayah': ayah.number,
                        },
                      );
                      unawaited(provider.stopAudio());
                    },
                    icon: AppIcon(AppIcons.close, color: mutedColor, size: 20),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _PlaybackProgress(
                player: provider.audioPlayer,
                accent: accent,
                mutedColor: mutedColor,
                onSeek: provider.seek,
              ),
              const SizedBox(height: 2),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Reciter on the left, the controls stay centred.
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: _ReciterChip(color: accent),
                    ),
                  ),
                  _buildPlayerIconButton(
                    icon: AppIcons.skipPrevious,
                    tooltip: AppLocalizations.of(context).previousAyah,
                    onPressed: provider.audioPlayer.hasPrevious
                        ? () {
                            AnalyticsService().trackButtonTap(
                              'surah_detail',
                              'audio_player_previous',
                              params: {'surah_number': widget.surah.number},
                            );
                            unawaited(provider.playPrevious());
                          }
                        : null,
                  ),
                  const SizedBox(width: 10),
                  Material(
                    color: accent,
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () {
                        AnalyticsService().trackButtonTap(
                          'surah_detail',
                          provider.isPlaying
                              ? 'audio_player_pause'
                              : 'audio_player_play',
                          params: {
                            'surah_number': widget.surah.number,
                            'ayah': ayah.number,
                          },
                        );
                        provider.togglePlay();
                      },
                      child: SizedBox(
                        width: 48,
                        height: 48,
                        child: AppIcon(
                          provider.isPlaying
                              ? AppIcons.pause
                              : AppIcons.playArrow,
                          color: isDark
                              ? AppColors.darkBackground
                              : Colors.white,
                          size: 30,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  _buildPlayerIconButton(
                    icon: AppIcons.skipNext,
                    tooltip: AppLocalizations.of(context).nextAyah,
                    onPressed: provider.audioPlayer.hasNext
                        ? () {
                            AnalyticsService().trackButtonTap(
                              'surah_detail',
                              'audio_player_next',
                              params: {'surah_number': widget.surah.number},
                            );
                            unawaited(provider.playNext());
                          }
                        : null,
                  ),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: _AudioSettingsButton(
                        color: accent,
                        active:
                            provider.playbackSpeed != 1.0 ||
                            provider.loop != QuranLoop.off,
                        label: provider.playbackSpeed != 1.0
                            ? AudioSettingsSheet.speedLabel(
                                provider.playbackSpeed,
                              )
                            : null,
                        icon: provider.loop == QuranLoop.off
                            ? Icons.tune_rounded
                            : AudioSettingsSheet.loopIcon(provider.loop),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlayerIconButton({
    required IconData icon,
    required String tooltip,
    required VoidCallback? onPressed,
  }) {
    return IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      icon: AppIcon(icon, size: 26),
      color: AppColors.adaptiveAccent(context),
      disabledColor: AppColors.adaptiveSecondaryText(
        context,
      ).withValues(alpha: .34),
    );
  }

  /// The surah's name in an ornamental frame at the head of the text, as
  /// in a printed Mushaf. The frame style is picked on the skins page (free);
  /// tapping the banner opens it.
  Widget _buildSurahBanner() {
    final l10n = AppLocalizations.of(context);
    final accent = AppColors.adaptiveAccent(context);
    final muted = AppColors.adaptiveSecondaryText(context);
    final surah = widget.surah;
    final type = switch (surah.revelationType.toLowerCase()) {
      'meccan' => l10n.meccan,
      'medinan' => l10n.medinan,
      _ => surah.revelationType,
    };
    return Padding(
      padding: const EdgeInsets.only(bottom: 22),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => SkinPage.open(context, initialTab: 2),
        child: ListenableBuilder(
          listenable: SkinController.instance,
          builder: (context, _) => Column(
            children: [
              TitleFrame(
                style: SkinController.instance.titleFrame,
                color: accent,
                fill: accent.withValues(alpha: .07),
                // Arabic marks rise above and dip below the line: keep them
                // clear of the frame's rules.
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 10,
                  ),
                  child: Text(
                    surah.name,
                    textDirection: TextDirection.rtl,
                    style: AppTypography.arabic(
                      color: AppColors.adaptiveText(context),
                      size: 28,
                      height: 1.6,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                '${surah.englishName} · ${surah.englishTranslate}',
                textAlign: TextAlign.center,
                style: AppTypography.body(
                  context,
                  size: 14,
                  weight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                '${type.toUpperCase()} • ${l10n.surahAyahCount(surah.numberOfAyahs)}',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: muted,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: .8,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBismillah() {
    if (widget.surah.number == 1 || widget.surah.number == 9) {
      return const SizedBox.shrink();
    }
    return Container(
      margin: const EdgeInsets.only(bottom: 32),
      child: Text(
        'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
        textAlign: TextAlign.center,
        style: AppTypography.arabic(
          color: AppColors.adaptiveAccent(context),
          size: 32,
        ),
      ),
    );
  }

  int _nativeAdCount(int ayahCount) {
    if (ayahCount <= _nativeAdInterval) return 0;
    return math.min(_maxInlineNativeAds, (ayahCount - 1) ~/ _nativeAdInterval);
  }

  bool _isNativeAdSlot(int contentIndex, int ayahCount) {
    final adCount = _nativeAdCount(ayahCount);
    for (var adNumber = 1; adNumber <= adCount; adNumber++) {
      if (contentIndex == adNumber * _nativeAdInterval + adNumber - 1) {
        return true;
      }
    }
    return false;
  }

  int _ayahIndexForContentIndex(int contentIndex, int ayahCount) {
    final adsBefore = math.min(
      _nativeAdCount(ayahCount),
      contentIndex ~/ (_nativeAdInterval + 1),
    );
    return contentIndex - adsBefore;
  }

  Widget _buildInlineNativeAd(bool isDark) {
    return Builder(
      builder: (slot) => BaseNativeAd(
        type: ScreenAds.quranDetailList,
        onUnavailable: () => _follower.onSlotCollapsing(slot),
        height: kListNativeHeight,
        margin: const EdgeInsets.only(bottom: 24),
        decoration: BoxDecoration(
          // Same grey as the template, so the shimmer and the ad match.
          color: kAdBackground,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: AppColors.adaptiveBorder(context, alpha: .12),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? .20 : .05),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
      ),
    );
  }
}

/// Time, seek bar and length of the ayah playing. Listens to the player
/// itself, a few times a second, so the position does not rebuild the page.
class _PlaybackProgress extends StatefulWidget {
  const _PlaybackProgress({
    required this.player,
    required this.accent,
    required this.mutedColor,
    required this.onSeek,
  });

  final AudioPlayer player;
  final Color accent;
  final Color mutedColor;
  final ValueChanged<Duration> onSeek;

  @override
  State<_PlaybackProgress> createState() => _PlaybackProgressState();
}

class _PlaybackProgressState extends State<_PlaybackProgress> {
  late Stream<Duration> _position;

  @override
  void initState() {
    super.initState();
    _position = _positionOf(widget.player);
  }

  @override
  void didUpdateWidget(_PlaybackProgress old) {
    super.didUpdateWidget(old);
    if (old.player != widget.player) _position = _positionOf(widget.player);
  }

  static Stream<Duration> _positionOf(AudioPlayer player) =>
      player.createPositionStream(
        minPeriod: const Duration(milliseconds: 250),
        maxPeriod: const Duration(milliseconds: 250),
      );

  static String _format(Duration duration) {
    final totalSeconds = duration.inSeconds;
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final player = widget.player;
    final accent = widget.accent;
    final labelStyle = AppTypography.caption(
      context,
      color: widget.mutedColor,
      size: 10,
    );
    return StreamBuilder<Duration?>(
      stream: player.durationStream,
      initialData: player.duration,
      builder: (context, durationSnap) {
        final duration = durationSnap.data ?? Duration.zero;
        return StreamBuilder<Duration>(
          stream: _position,
          initialData: player.position,
          builder: (context, positionSnap) {
            final position = positionSnap.data ?? Duration.zero;
            final hasDuration = duration > Duration.zero;
            final sliderMax = hasDuration
                ? duration.inMilliseconds.toDouble()
                : 1.0;
            final sliderValue = hasDuration
                ? math.min(position.inMilliseconds.toDouble(), sliderMax)
                : 0.0;
            return Row(
              children: [
                Text(_format(position), style: labelStyle),
                Expanded(
                  child: SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackHeight: 3,
                      thumbShape: const RoundSliderThumbShape(
                        enabledThumbRadius: 6,
                      ),
                      overlayShape: const RoundSliderOverlayShape(
                        overlayRadius: 14,
                      ),
                      activeTrackColor: accent,
                      inactiveTrackColor: accent.withValues(alpha: .16),
                      thumbColor: accent,
                      overlayColor: accent.withValues(alpha: .12),
                    ),
                    child: Slider(
                      value: sliderValue,
                      min: 0,
                      max: sliderMax,
                      onChanged: hasDuration
                          ? (value) => widget.onSeek(
                              Duration(milliseconds: value.round()),
                            )
                          : null,
                    ),
                  ),
                ),
                Text(_format(duration), style: labelStyle),
              ],
            );
          },
        );
      },
    );
  }
}

/// Saves this surah's audio for offline listening; shows progress, then a
/// done mark (tap it to open the downloads page).
class _SurahDownloadButton extends StatelessWidget {
  const _SurahDownloadButton({required this.surahNumber, required this.color});

  final int surahNumber;
  final Color color;

  Future<void> _download(BuildContext context) async {
    if (!await ensureAudioDownloadAllowed(context)) return;
    if (!context.mounted) return;
    AnalyticsService().trackEvent(
      'offline_audio_download',
      params: {'surah': surahNumber, 'from': 'surah_detail'},
    );
    final messenger = ScaffoldMessenger.of(context);
    final failed = AppLocalizations.of(context).offlineDownloadFailed;
    final ok = await context.read<QuranProvider>().downloadSurahAudio(
      surahNumber,
    );
    if (!ok && !QuranAudioDownloads.instance.takeCancelled(surahNumber)) {
      messenger.showSnackBar(SnackBar(content: Text(failed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final downloads = QuranAudioDownloads.instance;
    final l10n = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: downloads,
      builder: (context, _) {
        final progress = downloads.progressOf(surahNumber);
        if (progress != null) {
          return _HeaderButton(
            tooltip: MaterialLocalizations.of(context).cancelButtonLabel,
            onTap: () => downloads.cancel(surahNumber),
            child: SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                value: progress == 0 ? null : progress,
                strokeWidth: 2.5,
                color: color,
              ),
            ),
          );
        }
        if (downloads.isDownloaded(surahNumber)) {
          return _HeaderButton(
            tooltip: l10n.offlineAvailable,
            onTap: () => QuranDownloadsPage.open(context),
            child: AppIcon(
              AppIcons.offlinePin,
              color: AppColors.adaptiveAccent(context),
              size: 20,
            ),
          );
        }
        return _HeaderButton(
          tooltip: l10n.offlineDownloadAudio,
          onTap: () => _download(context),
          child: AppIcon(AppIcons.download, color: color, size: 20),
        );
      },
    );
  }
}

/// The current reciter in the player; opens the reciter picker. Pulses a
/// few times when the surah opens, so the reciter choice is easy to spot.
class _ReciterChip extends StatefulWidget {
  const _ReciterChip({required this.color});

  final Color color;

  @override
  State<_ReciterChip> createState() => _ReciterChipState();
}

class _ReciterChipState extends State<_ReciterChip>
    with SingleTickerProviderStateMixin {
  static const _pulses = 4;

  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 550),
  );
  int _halfCycles = 0;

  @override
  void initState() {
    super.initState();
    _pulse.addStatusListener((status) {
      if (status != AnimationStatus.completed &&
          status != AnimationStatus.dismissed) {
        return;
      }
      if (++_halfCycles >= _pulses * 2) return;
      status == AnimationStatus.completed ? _pulse.reverse() : _pulse.forward();
    });
    // After the page transition, so the pulse is seen.
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) _pulse.forward();
    });
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  void _open() {
    _halfCycles = _pulses * 2;
    _pulse.reverse();
    ReciterPickerSheet.show(context);
  }

  @override
  Widget build(BuildContext context) {
    final downloads = QuranAudioDownloads.instance;
    final color = widget.color;
    return AnimatedBuilder(
      animation: _pulse,
      builder: (context, child) {
        final t = Curves.easeInOut.transform(_pulse.value);
        return Transform.scale(
          scale: 1 + .08 * t,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: color.withValues(alpha: .22 * t),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: color.withValues(alpha: .7 * t)),
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: .35 * t),
                  blurRadius: 12 * t,
                ),
              ],
            ),
            child: child,
          ),
        );
      },
      child: ListenableBuilder(
        listenable: downloads,
        builder: (context, _) {
          final name = downloads.reciter.shortName;
          return TextButton.icon(
            style: TextButton.styleFrom(
              foregroundColor: color,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              visualDensity: VisualDensity.compact,
            ),
            onPressed: _open,
            icon: const AppIcon(Icons.record_voice_over_rounded, size: 18),
            label: Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
            ),
          );
        },
      ),
    );
  }
}

/// Round button of the reader's header: a soft disc with a hairline gold
/// edge, the same for back, memorise and download.
class _HeaderButton extends StatelessWidget {
  const _HeaderButton({
    super.key,
    required this.child,
    required this.onTap,
    this.tooltip,
  });

  final Widget child;
  final VoidCallback onTap;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final accent = AppColors.adaptiveAccent(context);
    final button = Center(
      child: Material(
        color: isDark
            ? Colors.white.withValues(alpha: .06)
            : accent.withValues(alpha: .07),
        shape: CircleBorder(
          side: BorderSide(color: accent.withValues(alpha: isDark ? .28 : .22)),
        ),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(width: 40, height: 40, child: Center(child: child)),
        ),
      ),
    );
    return tooltip == null ? button : Tooltip(message: tooltip!, child: button);
  }
}

/// Opens the audio settings sheet; tinted with the speed shown when
/// speed or repeat differ from the defaults.
class _AudioSettingsButton extends StatelessWidget {
  const _AudioSettingsButton({
    required this.color,
    required this.active,
    required this.icon,
    this.label,
  });

  final Color color;
  final bool active;
  final IconData icon;
  final String? label;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color.withValues(alpha: active ? .18 : .08),
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => AudioSettingsSheet.show(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppIcon(icon, size: 18, color: color),
              if (label != null) ...[
                const SizedBox(width: 4),
                Text(
                  label!,
                  style: TextStyle(
                    color: color,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
