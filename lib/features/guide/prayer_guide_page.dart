import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/ads/ad_unit_ids.dart';
import '../../core/ads/base_native_ad.dart';
import '../../core/ads/inline_native_slots.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/analytics_service.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/feature_scaffold.dart';
import '../../language/generated/app_localizations.dart';
import '../../core/widgets/base_app_bar.dart';

/// Arabic text and translations for the guide's recitations, from the
/// Hisn al-Muslim data set (Muslim Data, Apache 2.0).
class _Recitation {
  const _Recitation(this.text, this.translations);

  final String text;
  final Map<String, String> translations;

  String translationFor(String languageCode) {
    final own = translations[languageCode.split(RegExp('[-_]')).first];
    return (own != null && own.isNotEmpty) ? own : translations['en'] ?? '';
  }
}

class _Step {
  const _Step(this.title, this.body, [this.recitations = const []]);

  final String title;
  final String body;

  /// Keys into prayer_guide.json, or literal Arabic for short phrases.
  final List<String> recitations;
}

/// Wudu and Salah, step by step.
class PrayerGuidePage extends StatefulWidget {
  const PrayerGuidePage({super.key});

  @override
  State<PrayerGuidePage> createState() => _PrayerGuidePageState();
}

class _PrayerGuidePageState extends State<PrayerGuidePage> {
  static const _takbir = 'ٱللَّٰهُ أَكْبَرُ';
  static const _salam = 'ٱلسَّلَامُ عَلَيْكُمْ وَرَحْمَةُ ٱللَّٰهِ';

  late final Future<Map<String, _Recitation>> _recitations;

  @override
  void initState() {
    super.initState();
    AnalyticsService().trackScreenView('prayer_guide', source: 'home');
    _recitations = rootBundle.loadString('assets/json/prayer_guide.json').then((
      raw,
    ) {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return {
        for (final e in map.entries)
          e.key: _Recitation(
            e.value['text'] as String,
            (e.value['tr'] as Map).cast<String, String>(),
          ),
      };
    });
  }

  List<_Step> _wudu(AppLocalizations l) => [
    _Step(l.wudu1T, l.wudu1B, ['bismillah']),
    _Step(l.wudu2T, l.wudu2B),
    _Step(l.wudu3T, l.wudu3B),
    _Step(l.wudu4T, l.wudu4B),
    _Step(l.wudu5T, l.wudu5B),
    _Step(l.wudu6T, l.wudu6B),
    _Step(l.wudu7T, l.wudu7B),
    _Step(l.wudu8T, l.wudu8B),
    _Step(l.wudu9T, l.wudu9B),
    _Step(l.wudu10T, l.wudu10B, ['wuduShahada', 'wuduDua']),
  ];

  List<_Step> _salah(AppLocalizations l) => [
    _Step(l.salah1T, l.salah1B),
    _Step(l.salah2T, l.salah2B, [_takbir]),
    _Step(l.salah3T, l.salah3B),
    _Step(l.salah4T, l.salah4B, ['ruku']),
    _Step(l.salah5T, l.salah5B, ['rising', 'risingReply']),
    _Step(l.salah6T, l.salah6B, ['sujud']),
    _Step(l.salah7T, l.salah7B, ['betweenSujud']),
    _Step(l.salah8T, l.salah8B, ['tashahhud']),
    _Step(l.salah9T, l.salah9B, ['salawat']),
    _Step(l.salah10T, l.salah10B, [_salam]),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = AppColors.adaptiveAccent(context);
    return DefaultTabController(
      length: 2,
      child: FeatureScaffold(
        title: l10n.guideTitle,
        subtitle: l10n.guideSubtitle,
        body: FutureBuilder<Map<String, _Recitation>>(
          future: _recitations,
          builder: (context, snapshot) {
            final recitations = snapshot.data ?? const {};
            return Column(
              children: [
                SizedBox(height: AppBaseAppBar.bodyInset(context)),
                TabBar(
                  labelColor: accent,
                  indicatorColor: accent,
                  unselectedLabelColor: AppColors.adaptiveSecondaryText(
                    context,
                  ),
                  tabs: [
                    Tab(text: l10n.guideWudu),
                    Tab(text: l10n.guideSalah),
                  ],
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      _StepList(steps: _wudu(l10n), recitations: recitations),
                      _StepList(
                        steps: _salah(l10n),
                        recitations: recitations,
                        footer: l10n.salahRakahs,
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _StepList extends StatefulWidget {
  const _StepList({
    required this.steps,
    required this.recitations,
    this.footer,
  });

  final List<_Step> steps;
  final Map<String, _Recitation> recitations;
  final String? footer;

  @override
  State<_StepList> createState() => _StepListState();
}

/// Kept when the user switches between Wudu and Salah: the place in the list
/// stays, and its natives are not requested again.
class _StepListState extends State<_StepList>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final steps = widget.steps;
    final footer = widget.footer;
    // Like Azkar: a native after the 1st step, then every 5.
    final ads = InlineNativeSlots(
      itemCount: steps.length,
      interval: 5,
      first: 1,
    );
    final l10n = AppLocalizations.of(context);
    final accent = AppColors.adaptiveAccent(context);
    return ListView(
      scrollCacheExtent: kListAdPrefetchExtent,
      padding: EdgeInsets.fromLTRB(
        20,
        16,
        20,
        28 + MediaQuery.paddingOf(context).bottom,
      ),
      children: [
        Text(l10n.guideNote, style: AppTypography.caption(context, size: 12)),
        const SizedBox(height: 14),
        for (var row = 0; row < ads.rowCount; row++)
          if (ads.isAd(row))
            const InlineNativeCard(type: ScreenAds.prayerGuideList)
          else
            _stepCard(context, ads.itemAt(row)),
        if (footer != null)
          Text(
            footer,
            textAlign: TextAlign.center,
            style: AppTypography.caption(context, size: 12, color: accent),
          ),
        const SizedBox(height: 8),
        Text(
          'Hisn al-Muslim · Muslim Data (Apache 2.0)',
          textAlign: TextAlign.center,
          style: AppTypography.caption(context, size: 10),
        ),
      ],
    );
  }

  Widget _stepCard(BuildContext context, int i) {
    final step = widget.steps[i];
    final accent = AppColors.adaptiveAccent(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: FeatureCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: .16),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '${i + 1}',
                    style: AppTypography.body(
                      context,
                      size: 13,
                      weight: FontWeight.w900,
                      color: accent,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    step.title,
                    style: AppTypography.body(
                      context,
                      size: 15,
                      weight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(step.body, style: AppTypography.body(context)),
            for (final key in step.recitations)
              _RecitationView(
                recitation:
                    widget.recitations[key] ?? _Recitation(key, const {}),
              ),
          ],
        ),
      ),
    );
  }
}

class _RecitationView extends StatelessWidget {
  const _RecitationView({required this.recitation});

  final _Recitation recitation;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = AppColors.adaptiveAccent(context);
    final translation = recitation.translationFor(l10n.localeName);
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: .08),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            recitation.text,
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
            style: AppTypography.arabic(
              color: AppColors.adaptiveText(context),
              size: 20,
              weight: FontWeight.w400,
              height: 1.8,
            ),
          ),
          if (translation.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(translation, style: AppTypography.caption(context, size: 12)),
          ],
        ],
      ),
    );
  }
}
