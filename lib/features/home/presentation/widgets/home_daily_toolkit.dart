import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../holy_message/exit_message_scope.dart';
import '../../../../core/ads/ad_unit_ids.dart';
import '../../../../core/ads/ads_service.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/ads/inline_native_slots.dart';
import '../../../../core/ads/prayer_screen_ads.dart';
import '../../../../core/widgets/art_card.dart';
import '../../../../core/widgets/base_app_bar.dart';
import '../../../../core/widgets/app_bar_scroll_hide.dart';
import '../../../../core/theme/skin_controller.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/services/holy_message_service.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/feature_banner_scope.dart';
import '../../../../core/widgets/tool_page.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../azkar/presentation/pages/azkar_page.dart';
import '../../../fasting/presentation/fasting_page.dart';
import '../../../gallery/presentation/pages/gallery_page.dart';
import '../../../guide/prayer_guide_page.dart';
import '../../../khatm/presentation/khatm_page.dart';
import '../../../qada/presentation/qada_page.dart';
import '../../../ramadan/ramadan_page.dart';
import '../../../zakat/zakat_page.dart';
import 'home_explore_row.dart';
import '../../../islamic_calendar/presentation/pages/islamic_calendar_page.dart';
import '../../../names_of_allah/presentation/pages/names_of_allah_page.dart';
import '../../../qibla/presentation/pages/qibla_page.dart';
import '../../../qibla/presentation/providers/qibla_provider.dart';
import '../../../quran/presentation/pages/quran_page.dart';
import '../../../quran/presentation/provider/quran_provider.dart';
import '../../../tasbih/presentation/pages/tasbih_page.dart';
import '../../../../core/offline/offline_gate.dart';
import '../../../../core/offline/offline_guard.dart';
import '../../../../core/services/remote_config_service.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_glyphs.dart';
import '../../../../core/widgets/scroll_fade.dart';

/// The everyday tools in one card on Home (this replaces the bottom nav):
/// Qibla, 99 Names, Quran, Calendar and Tasbih, then "More", which opens a
/// page with the rest (daily reminder, Islamic Gallery, Duas & Azkar, Khatm,
/// Zakat, the Wudu & Salah guide, Qada, Ramadan, Fasting) among natives and
/// a bottom banner. The tools open as before (same ads).
class HomeDailyToolkit extends StatefulWidget {
  const HomeDailyToolkit({super.key});

  /// Opens Quran as the toolkit does (ads, stopping recitation on exit).
  static Future<void> openQuran(BuildContext context, {String from = 'home'}) =>
      _HomeDailyToolkitState.openQuran(context, from: from);

  /// Opens Tasbih as the toolkit does.
  static Future<void> openTasbih(
    BuildContext context, {
    String from = 'home',
  }) => _HomeDailyToolkitState.openTasbih(context, from: from);

  /// Opens the tool with this id (an [OfflineFeature], or `quran`) as a tap
  /// on it would; unknown ids do nothing.
  static void openTool(BuildContext context, String id) {
    final tool = _HomeDailyToolkitState._allTools(
      context,
    ).where((t) => (t.feature ?? 'quran') == id).firstOrNull;
    if (tool == null) return;
    final feature = tool.feature;
    if (feature == null) {
      tool.onTap();
    } else {
      unawaited(runOrWaitOnline(context, feature, tool.onTap));
    }
  }

  @override
  State<HomeDailyToolkit> createState() => _HomeDailyToolkitState();
}

class _HomeDailyToolkitState extends State<HomeDailyToolkit> {
  /// Tools shown on Home; the last slot of the grid is "More".
  static const int _onHome = 5;
  static const double _tileHeight = 96;
  static const double _gap = 10;

  static Future<void> _openQibla(BuildContext context) async {
    AnalyticsService().trackButtonTap('home', 'toolkit_qibla');
    // Qibla checks location once at startup, often before the user has
    // answered the permission prompt; check again on open.
    final qibla = context.read<QiblaProvider>();
    if (!qibla.isPermissionGranted) unawaited(qibla.init());
    // Have an interstitial ready by the time the page is closed.
    AdsService.instance.warmInterstitial(InterTrigger.toolExit);
    await ToolPage.open(
      context,
      const QiblaPage(),
      exitMessage: 'qibla',
      prayerAds: (native: ScreenAds.qiblaCollap, banner: ScreenAds.qiblaCollap),
    );
  }

  static Future<void> openQuran(
    BuildContext context, {
    String from = 'home',
  }) async {
    AnalyticsService().trackButtonTap(from, 'toolkit_quran');
    final quran = context.read<QuranProvider>();
    // Have an interstitial ready by the time the page is closed.
    AdsService.instance.warmInterstitial(InterTrigger.toolExit);
    // Its exit interstitial waits for the recitation to stop (below), so
    // Home does not show one on its own.
    AdsService.instance.claimNextExit();
    await ToolPage.open(
      context,
      const QuranPage(),
      // Not for someone sent here by the athan.
      exitMessage: from == 'prayer_alarm' ? null : 'quran',
      prayerAds: (native: ScreenAds.quranListCollap, banner: ScreenAds.tool),
    );
    // Recitation stops when the reader leaves Quran, as it did on tab change.
    await quran.stopAudio();
    // Only once recitation has stopped (docs/ads_plan.md R6).
    unawaited(AdsService.instance.onToolExit());
  }

  static Future<void> openTasbih(
    BuildContext context, {
    String from = 'home',
  }) async {
    AnalyticsService().trackButtonTap(from, 'toolkit_tasbih');
    // Have an interstitial ready by the time the page is closed.
    AdsService.instance.warmInterstitial(InterTrigger.toolExit);
    await ToolPage.open(
      context,
      const TasbihPage(),
      exitMessage: 'tasbih',
      prayerAds: (
        native: ScreenAds.tasbihCollap,
        banner: ScreenAds.tasbihCollap,
      ),
    );
  }

  /// Opens [page]; a tap's own interstitial came before ([_Tool.tap]).
  static Future<void> _push(
    BuildContext context,
    String id,
    Widget page,
  ) async {
    AnalyticsService().trackButtonTap('home', id);
    // Have an interstitial ready by the time the page is closed.
    AdsService.instance.warmInterstitial(InterTrigger.toolExit);
    await Navigator.of(context).push(
      MaterialPageRoute(
        // "More" is a menu: its tools show their own on the way back to it.
        builder: (_) => page is _MoreToolsPage
            ? page
            : ExitMessageScope(screen: id, child: page),
      ),
    );
  }

  bool _openingMore = false;

  /// "More": an interstitial first when one may show, then the page.
  Future<void> _openMore() async {
    if (_openingMore) return;
    _openingMore = true;
    await AdsService.instance.beforeTool(placement: 'inter_tool_more', () {
      _openingMore = false;
      if (mounted) {
        unawaited(_push(context, 'toolkit_more', const _MoreToolsPage()));
      }
    });
  }

  /// Every tool, in order; [context] is the screen the tool opens from.
  static List<_Tool> _allTools(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return [
      _Tool(
        feature: OfflineFeature.qibla,
        label: l10n.qibla,
        description: l10n.toolDescQibla,
        glyph: AppGlyph.qibla,
        onTap: () => _openQibla(context),
      ),
      _Tool(
        feature: OfflineFeature.names,
        label: l10n.namesOfAllah,
        description: l10n.toolDescNames,
        glyph: AppGlyph.names,
        onTap: () => _push(
          context,
          'toolkit_names_of_allah',
          const PrayerScreenAds(
            nativeType: ScreenAds.namesAllahCollap,
            bannerType: ScreenAds.feature,
            child: NamesOfAllahPage(),
          ),
        ),
      ),
      _Tool(
        label: l10n.quran,
        description: l10n.toolDescQuran,
        glyph: AppGlyph.quran,
        onTap: () => openQuran(context),
      ),
      _Tool(
        feature: OfflineFeature.calendar,
        label: l10n.islamicCalendar,
        description: l10n.toolDescCalendar,
        glyph: AppGlyph.calendar,
        onTap: () =>
            _push(context, 'toolkit_calendar', const IslamicCalendarPage()),
      ),
      _Tool(
        feature: OfflineFeature.tasbih,
        label: l10n.tasbih,
        description: l10n.toolDescTasbih,
        glyph: AppGlyph.tasbih,
        onTap: () => openTasbih(context),
      ),
      _Tool(
        feature: OfflineFeature.message,
        label: l10n.holyMessage,
        description: l10n.toolDescMessage,
        glyph: AppGlyph.message,
        onTap: () {
          AnalyticsService().trackButtonTap('home', 'toolkit_message');
          HolyMessageService.instance.showMessage(context);
        },
      ),
      _Tool(
        feature: OfflineFeature.gallery,
        label: l10n.galleryTitle,
        description: l10n.toolDescGallery,
        glyph: AppGlyph.gallery,
        onTap: () => _push(
          context,
          'toolkit_gallery',
          FeatureBannerScope(child: GalleryPage()),
        ),
      ),
      _Tool(
        feature: OfflineFeature.azkar,
        label: l10n.azkarTitle,
        description: l10n.toolDescAzkar,
        glyph: AppGlyph.azkar,
        onTap: () => HomeExploreRow.open(
          context,
          'toolkit_azkar',
          const AzkarPage(),
          prayerAds: ScreenAds.azkarListCollap,
          banner: ScreenAds.feature,
        ),
      ),
      _Tool(
        feature: OfflineFeature.khatm,
        label: l10n.toolkitKhatm,
        description: l10n.toolDescKhatm,
        glyph: AppGlyph.khatm,
        onTap: () =>
            HomeExploreRow.open(context, 'toolkit_khatm', const KhatmPage()),
      ),
      _Tool(
        feature: OfflineFeature.zakat,
        label: l10n.toolkitZakat,
        description: l10n.toolDescZakat,
        glyph: AppGlyph.zakat,
        onTap: () =>
            HomeExploreRow.open(context, 'toolkit_zakat', const ZakatPage()),
      ),
      _Tool(
        feature: OfflineFeature.guide,
        label: l10n.toolkitGuide,
        description: l10n.toolDescGuide,
        glyph: AppGlyph.guide,
        onTap: () => HomeExploreRow.open(
          context,
          'toolkit_prayer_guide',
          const PrayerGuidePage(),
          prayerAds: ScreenAds.prayerGuide,
        ),
      ),
      _Tool(
        feature: OfflineFeature.qada,
        label: l10n.toolkitQada,
        description: l10n.toolDescQada,
        glyph: AppGlyph.qada,
        onTap: () => HomeExploreRow.open(
          context,
          'toolkit_qada',
          const QadaPage(),
          prayerAds: ScreenAds.qada,
        ),
      ),
      _Tool(
        feature: OfflineFeature.ramadan,
        label: l10n.ramadanTitle,
        description: l10n.toolDescRamadan,
        glyph: AppGlyph.ramadan,
        onTap: () => HomeExploreRow.open(
          context,
          'toolkit_ramadan',
          const RamadanPage(),
        ),
      ),
      _Tool(
        feature: OfflineFeature.fasting,
        label: l10n.toolkitFasting,
        description: l10n.toolDescFasting,
        glyph: AppGlyph.fasting,
        onTap: () => HomeExploreRow.open(
          context,
          'toolkit_fasting',
          const FastingPage(),
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDark = AppColors.isDark(context);
    final accent = AppColors.adaptiveAccent(context);

    final all = _allTools(context);
    final tools = all.length <= _onHome + 1
        ? all
        : [
            ...all.take(_onHome),
            _Tool(
              label: l10n.toolkitMore,
              glyph: AppGlyph.more,
              onTap: _openMore,
              ownAd: true,
            ),
          ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.dailyToolkit, style: AppTypography.sectionTitle(context)),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.adaptiveCard(context),
            borderRadius: BorderRadius.circular(26),
            border: Border.all(
              color: accent.withValues(alpha: isDark ? .38 : .28),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: (isDark ? Colors.black : AppColors.emerald).withValues(
                  alpha: isDark ? .22 : .08,
                ),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: _ToolGrid(tools: tools),
        ),
      ],
    );
  }
}

/// Every tool ("More" on Home), in four themed groups with a small header
/// each, two compact cards per row. Natives sit between groups: the first
/// after [RemoteConfigService.moreToolsNativeFirst] tools, then after every
/// [RemoteConfigService.moreToolsNativeEvery] tools. They load only when their row is built, near the
/// viewport. A Home-style native is pinned at the bottom (PrayerScreenAds);
/// once it is closed, the banner takes over and gives way while a native is
/// on screen, so those two never show together. Colors follow the current
/// skin.
class _MoreToolsPage extends StatefulWidget {
  const _MoreToolsPage();

  @override
  State<_MoreToolsPage> createState() => _MoreToolsPageState();
}

class _ToolGroup {
  const _ToolGroup(this.title, this.tools);

  final String title;
  final List<_Tool> tools;
}

class _MoreToolsPageState extends State<_MoreToolsPage> {
  final _listKey = GlobalKey();
  final List<GlobalKey> _adKeys = [];

  /// Whether the banner is shown; false while a native is on screen.
  final _showBanner = ValueNotifier<bool>(true);
  Timer? _bannerDebounce;
  bool _checkScheduled = false;

  @override
  void initState() {
    super.initState();
    _scheduleCheck();
  }

  @override
  void dispose() {
    _bannerDebounce?.cancel();
    _showBanner.dispose();
    super.dispose();
  }

  void _scheduleCheck() {
    if (_checkScheduled) return;
    _checkScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkScheduled = false;
      if (mounted) _checkNatives();
    });
  }

  /// Hides the banner while any loaded native shows at least 48 px inside
  /// the list. The switch waits a moment so a fling past a native does not
  /// make the banner blink (each new banner is a new request).
  void _checkNatives() {
    final list = _listKey.currentContext?.findRenderObject() as RenderBox?;
    if (list == null || !list.attached || !list.hasSize) return;
    final top = list.localToGlobal(Offset.zero).dy;
    final bottom = top + list.size.height;
    var nativeOnScreen = false;
    for (final key in _adKeys) {
      final box = key.currentContext?.findRenderObject() as RenderBox?;
      if (box == null || !box.attached || !box.hasSize) continue;
      if (box.size.height < 48) continue; // empty or collapsed slot
      final y = box.localToGlobal(Offset.zero).dy;
      final visible =
          (bottom.clamp(y, y + box.size.height) -
                  top.clamp(y, y + box.size.height))
              .abs();
      if (visible >= 48) {
        nativeOnScreen = true;
        break;
      }
    }
    final want = !nativeOnScreen;
    if (want == _showBanner.value) {
      _bannerDebounce?.cancel();
      return;
    }
    if (_bannerDebounce?.isActive ?? false) return;
    _bannerDebounce = Timer(const Duration(milliseconds: 700), () {
      if (mounted) _showBanner.value = want;
    });
  }

  List<_ToolGroup> _groups(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final all = _HomeDailyToolkitState._allTools(context);
    // Indices into _allTools, whose order is fixed.
    const qibla = 0, names = 1, quran = 2, calendar = 3, tasbih = 4;
    const message = 5, gallery = 6, azkar = 7, khatm = 8, zakat = 9;
    const guide = 10, qada = 11, ramadan = 12, fasting = 13;
    List<_Tool> pick(List<int> ids) => [for (final i in ids) all[i]];
    return [
      _ToolGroup(l10n.toolGroupPrayer, pick([qibla, guide, qada, calendar])),
      _ToolGroup(l10n.toolGroupQuran, pick([quran, khatm, names])),
      _ToolGroup(l10n.toolGroupDaily, pick([tasbih, azkar, message, gallery])),
      _ToolGroup(l10n.toolGroupUtilities, pick([zakat, ramadan, fasting])),
    ];
  }

  /// Rows of the list: a group index (>= 0) or an ad (-1), ads only
  /// between groups.
  List<int> _rows(List<_ToolGroup> groups) {
    const first = RemoteConfigService.moreToolsNativeFirst;
    const every = RemoteConfigService.moreToolsNativeEvery;
    final rows = <int>[];
    var shown = 0;
    var nextAd = first;
    for (var g = 0; g < groups.length; g++) {
      rows.add(g);
      shown += groups[g].tools.length;
      if (g < groups.length - 1 && shown >= nextAd) {
        rows.add(-1);
        nextAd = shown + every;
      }
    }
    return rows;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final ink = AppColors.adaptiveInk(context);
    final groups = _groups(context);
    final rows = _rows(groups);
    final adCount = rows.where((r) => r < 0).length;
    while (_adKeys.length < adCount) {
      _adKeys.add(GlobalKey());
    }

    return PrayerScreenAds(
      nativeType: ScreenAds.moreToolsCollap,
      bannerType: ScreenAds.moreTools,
      bannerVisible: _showBanner,
      child: AppBarScrollHide(
        child: Scaffold(
          backgroundColor: AppColors.isDark(context)
              ? AppColors.darkBackground
              : AppColors.ivory,
          body: Stack(
            children: [
              const Positioned.fill(child: AppBackground()),
              SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
                      child: AppTopBar(
                        title: l10n.dailyToolkit,
                        titleColor: ink,
                        padding: EdgeInsets.zero,
                        leading: const AppBackButton(),
                      ),
                    ),
                    Expanded(
                      child: NotificationListener<Notification>(
                        onNotification: (notification) {
                          if (notification is ScrollNotification ||
                              notification is SizeChangedLayoutNotification) {
                            _scheduleCheck();
                          }
                          return false;
                        },
                        // The list also resizes when the pinned native goes.
                        child: SizeChangedLayoutNotifier(
                          child: ScrollFade(
                            child: ListView.builder(
                              key: _listKey,
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                              itemCount: rows.length,
                              itemBuilder: (context, index) {
                                final row = rows[index];
                                if (row >= 0) {
                                  return _ToolGroupSection(group: groups[row]);
                                }
                                final adIndex = rows
                                    .take(index)
                                    .where((r) => r < 0)
                                    .length;
                                return SizeChangedLayoutNotifier(
                                  child: KeyedSubtree(
                                    key: _adKeys[adIndex],
                                    child: const InlineNativeCard(
                                      type: ScreenAds.moreTools,
                                      margin: EdgeInsets.only(bottom: 18),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A group header (accent bar, title, count) and its tools, two per row;
/// an odd last tool takes the whole row and shows its description.
class _ToolGroupSection extends StatelessWidget {
  const _ToolGroupSection({required this.group});

  final _ToolGroup group;

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.adaptiveAccent(context);
    final tools = group.tools;
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(2, 0, 2, 10),
            child: Row(
              children: [
                Container(
                  width: 4,
                  height: 18,
                  decoration: BoxDecoration(
                    color: accent,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    group.title,
                    style: AppTypography.body(
                      context,
                      size: 16,
                      weight: FontWeight.w800,
                    ).copyWith(color: AppColors.adaptiveText(context)),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: .14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '${tools.length}',
                    style: AppTypography.body(
                      context,
                      size: 12,
                      weight: FontWeight.w800,
                    ).copyWith(color: accent),
                  ),
                ),
              ],
            ),
          ),
          for (var i = 0; i < tools.length; i += 2) ...[
            if (i > 0) const SizedBox(height: 10),
            if (i + 1 < tools.length)
              Row(
                children: [
                  Expanded(child: _MoreToolCard(tool: tools[i])),
                  const SizedBox(width: 10),
                  Expanded(child: _MoreToolCard(tool: tools[i + 1])),
                ],
              )
            else
              _MoreToolCard(tool: tools[i], wide: true),
          ],
        ],
      ),
    );
  }
}

/// A compact tool card on its own illustration: the icon in an accent tile
/// and the name; [wide]
/// cards (a whole row) also show the tool's description.
class _MoreToolCard extends StatelessWidget {
  const _MoreToolCard({required this.tool, this.wide = false});

  final _Tool tool;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final feature = tool.feature;
    if (feature == null) return _build(context, false);
    return ValueListenableBuilder<bool>(
      valueListenable: OfflineGate.instance.online,
      builder: (context, _, _) =>
          _build(context, OfflineGate.instance.blocks(feature)),
    );
  }

  Widget _build(BuildContext context, bool offline) {
    final isDark = AppColors.isDark(context);
    final skin = SkinController.current;
    final accent = AppColors.adaptiveAccent(context);
    final description = wide ? tool.description : null;

    final card = Semantics(
      button: true,
      label: tool.label,
      excludeSemantics: true,
      child: ArtCard(
        art: tool.art,
        compact: !wide,
        radius: 18,
        minHeight: 76,
        padding: const EdgeInsets.fromLTRB(12, 0, 10, 0),
        onTap: () => tool.tap(context),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color.lerp(accent, Colors.white, .28)!, accent],
                ),
                boxShadow: [
                  BoxShadow(
                    color: accent.withValues(alpha: .25),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: GlyphIcon(
                tool.glyph,
                color: isDark ? skin.background : Colors.white,
                size: 25,
              ),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tool.label,
                    maxLines: description == null ? 2 : 1,
                    overflow: TextOverflow.ellipsis,
                    style:
                        AppTypography.body(
                          context,
                          size: 13.5,
                          weight: FontWeight.w800,
                        ).copyWith(
                          height: 1.2,
                          color: OnArt.title,
                          shadows: OnArt.shadow,
                        ),
                  ),
                  if (description != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      description,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.body(
                        context,
                        size: 12,
                      ).copyWith(color: OnArt.caption, shadows: OnArt.shadow),
                    ),
                  ],
                ],
              ),
            ),
            if (offline)
              const AppIcon(
                Icons.cloud_off_rounded,
                size: 15,
                color: OnArt.gold,
                shadows: OnArt.shadow,
              )
            else if (wide)
              const ArtChevron(),
          ],
        ),
      ),
    );
    return offline ? Opacity(opacity: .5, child: card) : card;
  }
}

/// Tools three per row; empty slots keep tile sizes equal.
class _ToolGrid extends StatelessWidget {
  const _ToolGrid({required this.tools});

  final List<_Tool> tools;

  @override
  Widget build(BuildContext context) {
    const gap = _HomeDailyToolkitState._gap;
    return Column(
      children: [
        for (var row = 0; row < tools.length; row += 3) ...[
          if (row > 0) const SizedBox(height: gap),
          Row(
            children: [
              for (var i = row; i < row + 3; i++) ...[
                if (i > row) const SizedBox(width: gap),
                Expanded(
                  child: i < tools.length
                      ? _ToolTile(tool: tools[i])
                      : const SizedBox(
                          height: _HomeDailyToolkitState._tileHeight,
                        ),
                ),
              ],
            ],
          ),
        ],
      ],
    );
  }
}

class _Tool {
  const _Tool({
    required this.label,
    this.description,
    required this.onTap,
    required this.glyph,
    this.feature,
    this.ownAd = false,
  });

  /// [onTap] shows its interstitial itself ("More").
  final bool ownAd;

  /// Set for tools that wait for a connection offline ([OfflineGate]).
  final String? feature;
  final String label;

  /// One line under the name on the "More" page.
  final String? description;
  final AppGlyph glyph;

  /// Opens the tool, without an ad (push, shortcuts); a tap on it is [tap].
  final VoidCallback onTap;

  /// The user tapped it: an interstitial first when the gaps allow one, then
  /// the tool. Offline, the tool waits for a connection before both.
  void tap(BuildContext context) {
    void open() {
      if (ownAd) return onTap();
      unawaited(
        AdsService.instance.beforeTool(() {
          if (context.mounted) onTap();
        }),
      );
    }

    final feature = this.feature;
    if (feature == null) return open();
    unawaited(runOrWaitOnline(context, feature, open));
  }

  /// Background on the "More" page.
  CardArt? get art => switch (glyph) {
    AppGlyph.qibla => CardArt.toolQibla,
    AppGlyph.names => CardArt.toolNames,
    AppGlyph.quran => CardArt.toolQuran,
    AppGlyph.calendar => CardArt.toolCalendar,
    AppGlyph.tasbih => CardArt.toolTasbih,
    AppGlyph.message => CardArt.toolMessage,
    AppGlyph.gallery => CardArt.toolGallery,
    AppGlyph.azkar => CardArt.toolAzkar,
    AppGlyph.khatm => CardArt.toolKhatm,
    AppGlyph.zakat => CardArt.toolZakat,
    AppGlyph.guide => CardArt.toolGuide,
    AppGlyph.qada => CardArt.toolQada,
    AppGlyph.ramadan => CardArt.toolRamadan,
    AppGlyph.fasting => CardArt.toolFasting,
    _ => null,
  };
}

class _ToolTile extends StatelessWidget {
  const _ToolTile({required this.tool});

  final _Tool tool;

  @override
  Widget build(BuildContext context) {
    final feature = tool.feature;
    if (feature == null) return _buildTile(context, false);
    return ValueListenableBuilder<bool>(
      valueListenable: OfflineGate.instance.online,
      builder: (context, _, _) =>
          _buildTile(context, OfflineGate.instance.blocks(feature)),
    );
  }

  Widget _buildTile(BuildContext context, bool offline) {
    final isDark = AppColors.isDark(context);
    final accent = AppColors.adaptiveAccent(context);
    final tileColor = isDark
        ? Colors.white.withValues(alpha: .06)
        : AppColors.ivory.withValues(alpha: .9);
    final tile = Semantics(
      button: true,
      label: tool.label,
      excludeSemantics: true,
      child: Material(
        color: tileColor,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () => tool.tap(context),
          child: Container(
            // Two label lines, at the user's font size.
            height: 69 + MediaQuery.textScalerOf(context).scale(27),
            padding: const EdgeInsets.fromLTRB(6, 12, 6, 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: accent.withValues(alpha: isDark ? .22 : .16),
              ),
            ),
            child: Column(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        accent.withValues(alpha: isDark ? .24 : .18),
                        accent.withValues(alpha: isDark ? .08 : .06),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: accent.withValues(alpha: isDark ? .30 : .24),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: GlyphIcon(tool.glyph, color: accent, size: 26),
                ),
                const Spacer(),
                Text(
                  tool.label,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.body(
                    context,
                    size: 11.5,
                    weight: FontWeight.w800,
                  ).copyWith(height: 1.15),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (!offline) return tile;
    // Offline: dimmed, with a cloud badge. Tapping still opens the tool,
    // which then asks for a connection.
    return Stack(
      fit: StackFit.passthrough,
      children: [
        Opacity(opacity: .45, child: tile),
        PositionedDirectional(
          top: 6,
          end: 6,
          child: AppIcon(
            Icons.cloud_off_rounded,
            size: 15,
            color: accent.withValues(alpha: .9),
          ),
        ),
      ],
    );
  }
}
