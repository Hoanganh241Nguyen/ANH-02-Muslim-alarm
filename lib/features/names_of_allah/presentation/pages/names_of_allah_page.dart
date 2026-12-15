import 'package:flutter/material.dart';

import '../../../../core/ads/ad_shimmer.dart';
import '../../../../core/ads/ad_unit_ids.dart';
import '../../../../core/ads/base_native_ad.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/services/remote_config_service.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/base_app_bar.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../data/names_of_allah_data.dart';
import '../../../../core/widgets/app_bar_scroll_hide.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/scroll_fade.dart';

class NamesOfAllahPage extends StatefulWidget {
  const NamesOfAllahPage({super.key});

  @override
  State<NamesOfAllahPage> createState() => _NamesOfAllahPageState();
}

class _NamesOfAllahPageState extends State<NamesOfAllahPage> {
  // The first native ad sits after this many names, then one every
  // [RemoteConfigService.names99NativeEveryN] names, when not searching.
  static const _adAfter = 6;

  /// List positions (in the combined list) that hold a native ad.
  Set<int> _adSlots(int nameCount) {
    const every = RemoteConfigService.names99NativeEveryN;
    final slots = <int>{};
    var namesBefore = _adAfter;
    while (namesBefore < nameCount) {
      slots.add(namesBefore + slots.length);
      namesBefore += every;
    }
    return slots;
  }

  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    AnalyticsService().trackScreenView('names_of_allah', source: 'home');
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<NameOfAllah> get _filtered {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) return namesOfAllah;
    return namesOfAllah.where((name) {
      return name.transliteration.toLowerCase().contains(query) ||
          name.meaning.toLowerCase().contains(query) ||
          name.arabic.contains(query) ||
          '${name.number}' == query;
    }).toList();
  }

  void _showName(NameOfAllah name) {
    AnalyticsService().trackButtonTap(
      'names_of_allah',
      'open_name',
      params: {'number': name.number},
    );
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      // Full width: the sheet otherwise shrinks to its content.
      constraints: const BoxConstraints(minWidth: double.infinity),
      backgroundColor: AppColors.isDark(context)
          ? AppColors.darkSurface
          : Colors.white,
      builder: (context) => _NameDetail(name: name),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDark = AppColors.isDark(context);
    final names = _filtered;
    final showAd = _query.trim().isEmpty;
    final adSlots = showAd ? _adSlots(names.length) : const <int>{};

    return AppBarScrollHide(
      child: Scaffold(
        backgroundColor: isDark ? AppColors.darkBackground : AppColors.ivory,
        extendBodyBehindAppBar: true,
        appBar: AppBaseAppBar(
          backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
          leading: const AppBackButton(),
          title: l10n.namesOfAllah,
          subtitle: l10n.asmaUlHusna,
        ),
        body: Column(
          children: [
            // Moves up with the app bar when it hides on scroll, so the
            // search field never floats under an empty strip.
            AppBarFollowingInset(
              shownInset: AppBaseAppBar.contentInset(context) + 14,
              hiddenInset: MediaQuery.paddingOf(context).top + 10,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value),
                  style: AppTypography.body(context, size: 14),
                  decoration: InputDecoration(
                    hintText: l10n.searchNames,
                    prefixIcon: const AppIcon(AppIcons.search),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            icon: const AppIcon(AppIcons.close),
                            onPressed: () => setState(() {
                              _searchController.clear();
                              _query = '';
                            }),
                          ),
                    filled: true,
                    fillColor: isDark ? AppColors.darkCard : Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: AppColors.adaptiveBorder(context),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: AppColors.adaptiveBorder(context),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: names.isEmpty
                  ? Center(
                      child: Text(
                        l10n.noNamesFound,
                        style: AppTypography.body(
                          context,
                          color: AppColors.adaptiveSecondaryText(context),
                        ),
                      ),
                    )
                  : ScrollFade(
                      child: ListView.builder(
                        scrollCacheExtent: kListAdPrefetchExtent,
                        padding: const EdgeInsets.fromLTRB(20, 6, 20, 24),
                        itemCount: names.length + adSlots.length,
                        itemBuilder: (context, index) {
                          if (adSlots.contains(index)) {
                            return BaseNativeAd(
                              // One widget per slot, so each keeps its ad
                              // while the list scrolls.
                              key: ValueKey('names-native-$index'),
                              type: ScreenAds.namesAllah,
                              height: 260,
                              margin: const EdgeInsets.only(bottom: 10),
                              decoration: BoxDecoration(
                                color: kAdBackground,
                                borderRadius: BorderRadius.circular(18),
                              ),
                            );
                          }
                          final name =
                              names[index -
                                  adSlots.where((slot) => slot < index).length];
                          return _NameTile(
                            name: name,
                            onTap: () => _showName(name),
                          );
                        },
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NameTile extends StatelessWidget {
  const _NameTile({required this.name, required this.onTap});

  final NameOfAllah name;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final accent = AppColors.adaptiveAccent(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.adaptiveBorder(context)),
            ),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: .12),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '${name.number}',
                    style: AppTypography.caption(
                      context,
                      color: accent,
                      size: 12,
                      weight: FontWeight.w900,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name.transliteration,
                        style: AppTypography.body(
                          context,
                          size: 15,
                          weight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        name.meaning,
                        style: AppTypography.caption(context, size: 12),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  name.arabic,
                  textDirection: TextDirection.rtl,
                  style: AppTypography.arabic(
                    color: isDark ? AppColors.softGold : AppColors.emerald,
                    size: 24,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NameDetail extends StatelessWidget {
  const _NameDetail({required this.name});

  final NameOfAllah name;

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '${name.number} / 99',
              style: AppTypography.caption(context, size: 12),
            ),
            // Room for the tall Arabic diacritics above the name.
            const SizedBox(height: 24),
            Text(
              name.arabic,
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
              style: AppTypography.arabic(
                color: isDark ? AppColors.softGold : AppColors.emerald,
                size: 52,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              name.transliteration,
              textAlign: TextAlign.center,
              style: AppTypography.screenTitle(context, size: 22),
            ),
            const SizedBox(height: 6),
            Text(
              name.meaning,
              textAlign: TextAlign.center,
              style: AppTypography.body(
                context,
                size: 15,
                color: AppColors.adaptiveSecondaryText(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
