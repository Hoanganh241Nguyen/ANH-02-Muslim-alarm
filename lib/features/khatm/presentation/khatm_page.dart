import 'package:flutter/material.dart';

import '../../../core/ads/ad_policy.dart';
import '../../../core/ads/ads_service.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/services/analytics_service.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/feature_scaffold.dart';
import '../../../language/generated/app_localizations.dart';
import '../data/khatm_store.dart';
import '../../../core/widgets/base_app_bar.dart';
import '../../../core/offline/offline_gate.dart';
import '../../../core/offline/offline_guard.dart';
import '../../../core/widgets/app_icon.dart';

class KhatmPage extends StatefulWidget {
  const KhatmPage({super.key});

  @override
  State<KhatmPage> createState() => _KhatmPageState();
}

class _KhatmPageState extends State<KhatmPage> {
  final _store = KhatmStore.instance;
  bool _choosing = false;

  @override
  void initState() {
    super.initState();
    AnalyticsService().trackScreenView('khatm', source: 'home');
    _store.ensureLoaded();
  }

  @override
  Widget build(BuildContext context) =>
      OfflineGuard(feature: OfflineFeature.khatm, builder: _buildPage);

  Widget _buildPage(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return FeatureScaffold(
      title: l10n.khatmTitle,
      subtitle: l10n.khatmSubtitle,
      body: ListenableBuilder(
        listenable: _store,
        builder: (context, _) {
          final showChooser = _choosing || !_store.hasPlan;
          return ListView(
            padding: EdgeInsets.fromLTRB(
              20,
              AppBaseAppBar.bodyInset(context) + 16,
              20,
              28,
            ),
            children: [
              if (showChooser)
                _PlanChooser(
                  initialDays: _store.targetDays,
                  onStart: (days) async {
                    AnalyticsService().trackButtonTap('khatm', 'start_$days');
                    await _store.startPlan(days);
                    setState(() => _choosing = false);
                  },
                )
              else
                _PlanView(onChange: () => setState(() => _choosing = true)),
              if (_store.completedKhatms > 0) ...[
                const SizedBox(height: 16),
                Text(
                  l10n.khatmCompleted(_store.completedKhatms),
                  textAlign: TextAlign.center,
                  style: AppTypography.caption(context, size: 12),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _PlanChooser extends StatefulWidget {
  const _PlanChooser({required this.initialDays, required this.onStart});

  final int initialDays;
  final ValueChanged<int> onStart;

  @override
  State<_PlanChooser> createState() => _PlanChooserState();
}

class _PlanChooserState extends State<_PlanChooser> {
  static const _options = [7, 15, 30, 60, 90];
  late int _days = _options.contains(widget.initialDays)
      ? widget.initialDays
      : 30;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = AppColors.adaptiveAccent(context);
    return FeatureCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.khatmChoosePlan,
            style: AppTypography.sectionTitle(context),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final d in _options)
                ChoiceChip(
                  label: Text(l10n.khatmDays(d)),
                  selected: d == _days,
                  selectedColor: accent.withValues(alpha: .22),
                  onSelected: (_) => setState(() => _days = d),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            l10n.khatmPerDay((KhatmStore.totalPages / _days).ceil()),
            style: AppTypography.caption(context, size: 12),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: accent,
                foregroundColor: AppColors.isDark(context)
                    ? AppColors.darkBackground
                    : Colors.white,
              ),
              onPressed: () => widget.onStart(_days),
              child: Text(
                l10n.khatmStart,
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PlanView extends StatelessWidget {
  const _PlanView({required this.onChange});

  final VoidCallback onChange;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final store = KhatmStore.instance;
    final accent = AppColors.adaptiveAccent(context);
    final onAccent = AppColors.isDark(context)
        ? AppColors.darkBackground
        : Colors.white;
    final today = DateTime.now();
    final finished = store.page >= KhatmStore.totalPages;
    final from = store.dayStartPage(today) + 1;
    final to = store.todayEndPage(today);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FeatureCard(
          highlight: true,
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SizedBox(
                    width: 74,
                    height: 74,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        CircularProgressIndicator(
                          value: store.progress,
                          strokeWidth: 7,
                          color: accent,
                          backgroundColor: accent.withValues(alpha: .14),
                        ),
                        Center(
                          child: Text(
                            '${(store.progress * 100).round()}%',
                            style: AppTypography.body(
                              context,
                              size: 16,
                              weight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.khatmProgress(store.page),
                          style: AppTypography.body(
                            context,
                            size: 15,
                            weight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${l10n.khatmDays(store.targetDays)} • '
                          '${l10n.khatmDaysLeft(store.daysLeft(today))}',
                          style: AppTypography.caption(context, size: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        if (finished)
          FeatureCard(
            padding: const EdgeInsets.all(18),
            child: Column(
              children: [
                AppIcon(Icons.celebration_rounded, color: accent, size: 36),
                const SizedBox(height: 10),
                Text(
                  l10n.khatmFinished,
                  textAlign: TextAlign.center,
                  style: AppTypography.body(
                    context,
                    size: 15,
                    weight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 14),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: accent,
                    foregroundColor: onAccent,
                  ),
                  onPressed: () {
                    AnalyticsService().trackButtonTap('khatm', 'finish');
                    store.finishKhatm();
                  },
                  child: Text(l10n.khatmStartAgain),
                ),
              ],
            ),
          )
        else
          FeatureCard(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.khatmToday,
                  style: AppTypography.caption(context, size: 12),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.khatmPages(from.clamp(1, KhatmStore.totalPages), to),
                  style: AppTypography.screenTitle(context, size: 22),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: store.isTodayDone(today)
                      ? OutlinedButton.icon(
                          onPressed: null,
                          icon: AppIcon(
                            Icons.check_circle_rounded,
                            color: accent,
                          ),
                          label: Text(
                            l10n.khatmTodayDone,
                            style: TextStyle(color: accent),
                          ),
                        )
                      : FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: accent,
                            foregroundColor: onAccent,
                          ),
                          icon: const AppIcon(Icons.check_rounded),
                          label: Text(
                            l10n.khatmMarkDone,
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                          onPressed: () {
                            AnalyticsService().trackButtonTap(
                              'khatm',
                              'today_done',
                            );
                            store.completeToday();
                            // Leaving Khatm afterwards is a natural break.
                            AdsService.instance.noteBreak(InterBreak.khatmDone);
                          },
                        ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 14),
        FeatureCard(
          padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  l10n.khatmCurrentPage,
                  style: AppTypography.body(
                    context,
                    size: 14,
                    weight: FontWeight.w700,
                  ),
                ),
              ),
              IconButton(
                icon: const AppIcon(Icons.remove_circle_outline_rounded),
                onPressed: store.page == 0
                    ? null
                    : () => store.setPage(store.page - 1),
              ),
              Text(
                '${store.page}',
                style: AppTypography.body(
                  context,
                  size: 16,
                  weight: FontWeight.w900,
                ),
              ),
              IconButton(
                icon: const AppIcon(Icons.add_circle_outline_rounded),
                onPressed: finished
                    ? null
                    : () => store.setPage(store.page + 1),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        TextButton(onPressed: onChange, child: Text(l10n.khatmChangePlan)),
      ],
    );
  }
}
