import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';

import '../../core/constants/app_colors.dart';
import '../../core/services/analytics_service.dart';
import '../../core/ads/ad_policy.dart';
import '../../core/ads/ads_service.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/feature_scaffold.dart';
import '../../language/generated/app_localizations.dart';
import 'zakat_calculator.dart';
import '../../core/widgets/base_app_bar.dart';
import '../../core/offline/offline_gate.dart';
import '../../core/offline/offline_guard.dart';

/// Zakat calculator. Amounts are in the user's own currency; entries are
/// kept on the device so prices need not be typed again.
class ZakatPage extends StatefulWidget {
  const ZakatPage({super.key});

  @override
  State<ZakatPage> createState() => _ZakatPageState();
}

class _ZakatPageState extends State<ZakatPage> {
  static const _boxName = 'zakat_inputs';
  static const _fields = [
    'cash',
    'goldGrams',
    'silverGrams',
    'investments',
    'receivables',
    'debts',
    'goldPrice',
    'silverPrice',
  ];

  final Map<String, TextEditingController> _controllers = {
    for (final f in _fields) f: TextEditingController(),
  };
  bool _nisabOnGold = true;
  Box? _box;

  @override
  void initState() {
    super.initState();
    AnalyticsService().trackScreenView('zakat', source: 'home');
    Hive.openBox(_boxName).then((box) {
      if (!mounted) return;
      _box = box;
      setState(() {
        for (final f in _fields) {
          final v = box.get(f) as double?;
          if (v != null && v != 0) _controllers[f]!.text = _plain(v);
        }
        _nisabOnGold = box.get('nisabOnGold', defaultValue: true) as bool;
      });
    });
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  static String _plain(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toString();

  double _value(String field) =>
      double.tryParse(_controllers[field]!.text.replaceAll(',', '')) ?? 0;

  void _changed(String field) {
    _box?.put(field, _value(field));
    setState(() {});
    // Assets entered in this visit: leaving Zakat may show the
    // interstitial (values saved from an earlier visit do not count).
    if (_result.netWealth > 0) {
      AdsService.instance.noteBreak(InterBreak.zakatDone);
    }
  }

  ZakatResult get _result => ZakatCalculator.calculate(
    ZakatInput(
      cash: _value('cash'),
      goldGrams: _value('goldGrams'),
      silverGrams: _value('silverGrams'),
      investments: _value('investments'),
      receivables: _value('receivables'),
      debts: _value('debts'),
      goldPrice: _value('goldPrice'),
      silverPrice: _value('silverPrice'),
      nisabOnGold: _nisabOnGold,
    ),
  );

  @override
  Widget build(BuildContext context) =>
      OfflineGuard(feature: OfflineFeature.zakat, builder: _buildPage);

  Widget _buildPage(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final result = _result;
    return FeatureScaffold(
      title: l10n.zakatTitle,
      subtitle: l10n.zakatSubtitle,
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          20,
          AppBaseAppBar.contentInset(context) + 16,
          20,
          28,
        ),
        children: [
          _ResultCard(result: result),
          const SizedBox(height: 18),
          Text(l10n.zakatAssets, style: AppTypography.sectionTitle(context)),
          const SizedBox(height: 10),
          FeatureCard(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
            child: Column(
              children: [
                _field('cash', l10n.zakatCash),
                _field('goldGrams', l10n.zakatGoldGrams),
                _field('silverGrams', l10n.zakatSilverGrams),
                _field('investments', l10n.zakatInvestments),
                _field('receivables', l10n.zakatReceivables),
                _field('debts', l10n.zakatDebts),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(l10n.zakatPrices, style: AppTypography.sectionTitle(context)),
          const SizedBox(height: 10),
          FeatureCard(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _field('goldPrice', l10n.zakatGoldPrice),
                _field('silverPrice', l10n.zakatSilverPrice),
                const SizedBox(height: 14),
                Text(
                  l10n.zakatNisabBasis,
                  style: AppTypography.caption(context, size: 12),
                ),
                const SizedBox(height: 8),
                SegmentedButton<bool>(
                  segments: [
                    ButtonSegment(
                      value: true,
                      label: Text(l10n.zakatGoldNisab),
                    ),
                    ButtonSegment(
                      value: false,
                      label: Text(l10n.zakatSilverNisab),
                    ),
                  ],
                  selected: {_nisabOnGold},
                  onSelectionChanged: (v) {
                    setState(() => _nisabOnGold = v.first);
                    _box?.put('nisabOnGold', _nisabOnGold);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Text(
            l10n.zakatDisclaimer,
            style: AppTypography.caption(context, size: 11),
          ),
        ],
      ),
    );
  }

  Widget _field(String key, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(label, style: AppTypography.body(context, size: 13)),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 2,
            child: TextField(
              controller: _controllers[key],
              textAlign: TextAlign.end,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
              ],
              decoration: const InputDecoration(
                hintText: '0',
                isDense: true,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
              ),
              onChanged: (_) => _changed(key),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.result});

  final ZakatResult result;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = AppColors.adaptiveAccent(context);
    final number = NumberFormat.decimalPatternDigits(
      locale: l10n.localeName,
      decimalDigits: 2,
    );
    final nisab = result.nisab;
    return FeatureCard(
      highlight: true,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.zakatDue, style: AppTypography.caption(context, size: 12)),
          const SizedBox(height: 4),
          Text(
            number.format(result.due),
            style: AppTypography.screenTitle(context, size: 30, color: accent),
          ),
          const SizedBox(height: 12),
          _row(context, l10n.zakatNetWealth, number.format(result.netWealth)),
          _row(
            context,
            l10n.zakatNisab,
            nisab == null ? '—' : number.format(nisab),
          ),
          const SizedBox(height: 8),
          Text(
            nisab == null
                ? l10n.zakatNeedPrice
                : result.aboveNisab
                ? '2.5% × ${number.format(result.netWealth)}'
                : l10n.zakatBelowNisab,
            style: AppTypography.caption(context, size: 12),
          ),
        ],
      ),
    );
  }

  Widget _row(BuildContext context, String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Row(
      children: [
        Expanded(child: Text(label, style: AppTypography.body(context))),
        Text(
          value,
          style: AppTypography.body(context, weight: FontWeight.w800),
        ),
      ],
    ),
  );
}
