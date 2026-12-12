import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/services/analytics_service.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/art_card.dart';
import '../../../core/widgets/feature_scaffold.dart';
import '../../../language/generated/app_localizations.dart';
import '../../home/domain/entities/prayer_time.dart';
import '../../prayer_tracker/presentation/widgets/prayer_check_button.dart'
    show prayerLabel;
import '../data/qada_store.dart';
import '../../../core/widgets/base_app_bar.dart';
import '../../../core/offline/offline_gate.dart';
import '../../../core/offline/offline_guard.dart';
import '../../../core/widgets/app_icon.dart';

class QadaPage extends StatefulWidget {
  const QadaPage({super.key});

  @override
  State<QadaPage> createState() => _QadaPageState();
}

class _QadaPageState extends State<QadaPage> {
  final _store = QadaStore.instance;

  @override
  void initState() {
    super.initState();
    AnalyticsService().trackScreenView('qada', source: 'prayer_tracker');
    _store.ensureLoaded();
  }

  Future<void> _estimate() async {
    final l10n = AppLocalizations.of(context);
    final controller = TextEditingController();
    final days = await showDialog<int>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.qadaEstimate),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.qadaEstimateHint,
              style: AppTypography.caption(context, size: 12),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              autofocus: true,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(5),
              ],
              decoration: InputDecoration(labelText: l10n.qadaDaysField),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.pop(context, int.tryParse(controller.text) ?? 0),
            child: Text(l10n.qadaAdd),
          ),
        ],
      ),
    );
    if (days != null && days > 0) {
      AnalyticsService().trackButtonTap('qada', 'estimate');
      await _store.addDays(days);
    }
  }

  @override
  Widget build(BuildContext context) =>
      OfflineGuard(feature: OfflineFeature.qada, builder: _buildPage);

  Widget _buildPage(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = AppColors.adaptiveAccent(context);
    return FeatureScaffold(
      title: l10n.qadaTitle,
      subtitle: l10n.qadaSubtitle,
      body: ListenableBuilder(
        listenable: _store,
        builder: (context, _) => ListView(
          padding: EdgeInsets.fromLTRB(
            20,
            AppBaseAppBar.bodyInset(context) + 16,
            20,
            28 + MediaQuery.paddingOf(context).bottom,
          ),
          children: [
            ArtCard(
              art: CardArt.qadaTotal,
              highlight: true,
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  const ArtIcon(Icons.history_rounded, size: 48),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.qadaOwedTotal(_store.totalOwed),
                          style: AppTypography.body(
                            context,
                            size: 16,
                            weight: FontWeight.w900,
                            color: OnArt.title,
                            shadows: OnArt.shadow,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.qadaMadeUp(_store.madeUp),
                          style: AppTypography.caption(
                            context,
                            size: 12,
                            color: OnArt.caption,
                            shadows: OnArt.shadow,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            FeatureCard(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Column(
                children: [
                  for (final prayer in PrayerType.values)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              prayerLabel(l10n, prayer),
                              style: AppTypography.body(
                                context,
                                size: 15,
                                weight: FontWeight.w800,
                              ),
                            ),
                          ),
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            icon: const AppIcon(Icons.remove_rounded),
                            onPressed: _store.owed(prayer) == 0
                                ? null
                                : () => _store.setOwed(
                                    prayer,
                                    _store.owed(prayer) - 1,
                                  ),
                          ),
                          SizedBox(
                            width: 44,
                            child: Text(
                              '${_store.owed(prayer)}',
                              textAlign: TextAlign.center,
                              style: AppTypography.body(
                                context,
                                size: 16,
                                weight: FontWeight.w900,
                              ),
                            ),
                          ),
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            icon: const AppIcon(Icons.add_rounded),
                            onPressed: () =>
                                _store.setOwed(prayer, _store.owed(prayer) + 1),
                          ),
                          const SizedBox(width: 4),
                          FilledButton.tonal(
                            style: FilledButton.styleFrom(
                              visualDensity: VisualDensity.compact,
                              backgroundColor: accent.withValues(alpha: .16),
                              foregroundColor: accent,
                            ),
                            onPressed: _store.owed(prayer) == 0
                                ? null
                                : () {
                                    HapticFeedback.lightImpact();
                                    AnalyticsService().trackButtonTap(
                                      'qada',
                                      'make_up',
                                    );
                                    _store.makeUp(prayer);
                                  },
                            child: Text(l10n.qadaMakeUp),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            OutlinedButton.icon(
              onPressed: _estimate,
              icon: const AppIcon(Icons.calendar_month_rounded),
              label: Text(l10n.qadaEstimate),
            ),
          ],
        ),
      ),
    );
  }
}
