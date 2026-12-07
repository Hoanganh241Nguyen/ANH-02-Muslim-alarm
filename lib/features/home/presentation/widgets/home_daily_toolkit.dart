import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../../../core/ads/ad_unit_ids.dart';
import '../../../../core/ads/ads_service.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/services/holy_message_service.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/tool_page.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../gallery/presentation/pages/gallery_page.dart';
import '../../../islamic_calendar/presentation/pages/islamic_calendar_page.dart';
import '../../../names_of_allah/presentation/pages/names_of_allah_page.dart';
import '../../../qibla/presentation/pages/qibla_page.dart';
import '../../../qibla/presentation/providers/qibla_provider.dart';
import '../../../quran/presentation/pages/quran_page.dart';
import '../../../quran/presentation/provider/quran_provider.dart';
import '../../../tasbih/presentation/pages/tasbih_page.dart';

/// The everyday tools in one card on Home (this replaces the bottom nav),
/// two pages the user swipes between: Qibla, 99 Names, Quran, Calendar,
/// Tasbih and the daily reminder first, then the Islamic Gallery.
class HomeDailyToolkit extends StatefulWidget {
  const HomeDailyToolkit({super.key});

  @override
  State<HomeDailyToolkit> createState() => _HomeDailyToolkitState();
}

class _HomeDailyToolkitState extends State<HomeDailyToolkit> {
  static const int _perPage = 6;
  static const double _tileHeight = 96;
  static const double _gap = 10;

  final PageController _pager = PageController();
  int _page = 0;

  @override
  void dispose() {
    _pager.dispose();
    super.dispose();
  }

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
      prayerAds: (native: ScreenAds.qiblaCollap, banner: ScreenAds.qiblaCollap),
    );
    unawaited(AdsService.instance.onToolExit());
  }

  static Future<void> _openQuran(BuildContext context) async {
    AnalyticsService().trackButtonTap('home', 'toolkit_quran');
    final quran = context.read<QuranProvider>();
    // Have an interstitial ready by the time the page is closed.
    AdsService.instance.warmInterstitial(InterTrigger.toolExit);
    await ToolPage.open(context, const QuranPage());
    // Recitation stops when the reader leaves Quran, as it did on tab change.
    await quran.stopAudio();
    // Only once recitation has stopped (docs/ads_plan.md R6).
    unawaited(AdsService.instance.onToolExit());
  }

  static Future<void> _openTasbih(BuildContext context) async {
    AnalyticsService().trackButtonTap('home', 'toolkit_tasbih');
    // Have an interstitial ready by the time the page is closed.
    AdsService.instance.warmInterstitial(InterTrigger.toolExit);
    await ToolPage.open(
      context,
      const TasbihPage(),
      prayerAds: (
        native: ScreenAds.tasbihCollap,
        banner: ScreenAds.tasbihCollap,
      ),
    );
    unawaited(AdsService.instance.onToolExit());
  }

  /// Interstitials only show when a tool is closed, never when it opens.
  static Future<void> _push(
    BuildContext context,
    String id,
    Widget page,
  ) async {
    AnalyticsService().trackButtonTap('home', id);
    // Have an interstitial ready by the time the page is closed.
    AdsService.instance.warmInterstitial(InterTrigger.toolExit);
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
    unawaited(AdsService.instance.onToolExit());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDark = AppColors.isDark(context);
    final accent = AppColors.adaptiveAccent(context);

    final tools = [
      _Tool(
        label: l10n.qibla,
        svg: 'assets/images/icon/nav/ic_qibla.svg',
        onTap: () => _openQibla(context),
      ),
      _Tool(
        label: l10n.namesOfAllah,
        icon: AppIcons.autoAwesome,
        onTap: () =>
            _push(context, 'toolkit_names_of_allah', const NamesOfAllahPage()),
      ),
      _Tool(
        label: l10n.quran,
        svg: 'assets/images/icon/nav/ic_quran.svg',
        onTap: () => _openQuran(context),
      ),
      _Tool(
        label: l10n.islamicCalendar,
        icon: Icons.calendar_month_rounded,
        onTap: () =>
            _push(context, 'toolkit_calendar', const IslamicCalendarPage()),
      ),
      _Tool(
        label: l10n.tasbih,
        svg: 'assets/images/icon/nav/ic_tasbih.svg',
        onTap: () => _openTasbih(context),
      ),
      _Tool(
        label: l10n.holyMessage,
        icon: AppIcons.mail,
        onTap: () {
          AnalyticsService().trackButtonTap('home', 'toolkit_message');
          HolyMessageService.instance.showMessage(context);
        },
      ),
      // Page 2.
      _Tool(
        label: l10n.galleryTitle,
        icon: Icons.photo_library_rounded,
        onTap: () => _push(context, 'toolkit_gallery', GalleryPage()),
      ),
    ];

    final pages = [
      for (var i = 0; i < tools.length; i += _perPage)
        tools.sublist(i, (i + _perPage).clamp(0, tools.length)),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.dailyToolkit, style: AppTypography.sectionTitle(context)),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.fromLTRB(0, 12, 0, 10),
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
          child: Column(
            children: [
              SizedBox(
                height: _tileHeight * 2 + _gap,
                child: PageView(
                  controller: _pager,
                  onPageChanged: (i) => setState(() => _page = i),
                  children: [
                    for (final page in pages)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: _ToolGrid(tools: page),
                      ),
                  ],
                ),
              ),
              if (pages.length > 1) ...[
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var i = 0; i < pages.length; i++)
                      GestureDetector(
                        onTap: () => _pager.animateToPage(
                          i,
                          duration: const Duration(milliseconds: 280),
                          curve: Curves.easeOut,
                        ),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          width: i == _page ? 18 : 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: accent.withValues(
                              alpha: i == _page ? 1 : .3,
                            ),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// Up to six tools, three per row; empty slots keep tile sizes equal.
class _ToolGrid extends StatelessWidget {
  const _ToolGrid({required this.tools});

  final List<_Tool> tools;

  @override
  Widget build(BuildContext context) {
    const gap = _HomeDailyToolkitState._gap;
    return Column(
      children: [
        for (var row = 0; row < 6; row += 3) ...[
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
  const _Tool({required this.label, required this.onTap, this.icon, this.svg});

  final String label;
  final IconData? icon;
  final String? svg;
  final VoidCallback onTap;
}

class _ToolTile extends StatelessWidget {
  const _ToolTile({required this.tool});

  final _Tool tool;

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final accent = AppColors.adaptiveAccent(context);
    final tileColor = isDark
        ? Colors.white.withValues(alpha: .06)
        : AppColors.ivory.withValues(alpha: .9);

    return Semantics(
      button: true,
      label: tool.label,
      excludeSemantics: true,
      child: Material(
        color: tileColor,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: tool.onTap,
          child: Container(
            height: 96,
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
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: isDark ? .16 : .12),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  alignment: Alignment.center,
                  child: tool.svg != null
                      ? SvgPicture.asset(
                          tool.svg!,
                          width: 22,
                          height: 22,
                          colorFilter: ColorFilter.mode(
                            accent,
                            BlendMode.srcIn,
                          ),
                        )
                      : Icon(tool.icon, color: accent, size: 22),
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
  }
}
