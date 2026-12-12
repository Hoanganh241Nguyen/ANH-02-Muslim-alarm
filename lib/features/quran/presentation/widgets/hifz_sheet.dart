import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../onboarding/presentation/pages/onboarding_gate.dart';
import '../../domain/hifz.dart';
import '../../../../core/widgets/app_icon.dart';

/// Picks the range and repetitions for a memorisation session.
///
/// Repetitions, rounds and "hide text" are remembered from the last start;
/// [current] (the running session, if any) also restores its range.
class HifzSheet extends StatefulWidget {
  const HifzSheet({
    super.key,
    required this.ayahCount,
    this.initialIndex = 0,
    this.current,
  });

  final int ayahCount;
  final int initialIndex;
  final HifzSettings? current;

  @override
  State<HifzSheet> createState() => _HifzSheetState();
}

class _HifzSheetState extends State<HifzSheet> {
  late RangeValues _range;
  int _repeatEach = 3;
  int _rounds = 3;
  bool _hideText = false;

  static const _repeatKey = 'hifz_repeat_each';
  static const _roundsKey = 'hifz_rounds';
  static const _hideKey = 'hifz_hide_text';

  Box? get _box => Hive.isBoxOpen(OnboardingGate.boxName)
      ? Hive.box(OnboardingGate.boxName)
      : null;

  @override
  void initState() {
    super.initState();
    final last = (widget.ayahCount - 1).toDouble();
    final current = widget.current;
    if (current != null && current.endIndex < widget.ayahCount) {
      _range = RangeValues(
        current.startIndex.toDouble(),
        current.endIndex.toDouble(),
      );
      _repeatEach = current.repeatEach;
      _rounds = current.rounds;
      _hideText = current.hideText;
      return;
    }
    final start = widget.initialIndex.clamp(0, widget.ayahCount - 1).toDouble();
    _range = RangeValues(start, (start + 2).clamp(0, last));
    final box = _box;
    if (box == null) return;
    final repeat = box.get(_repeatKey);
    if (repeat is int && const [1, 3, 5, 10, 20].contains(repeat)) {
      _repeatEach = repeat;
    }
    final rounds = box.get(_roundsKey);
    if (rounds is int && const [1, 3, 5, 0].contains(rounds)) {
      _rounds = rounds;
    }
    _hideText = box.get(_hideKey) == true;
  }

  void _start(int from, int to) {
    _box
      ?..put(_repeatKey, _repeatEach)
      ..put(_roundsKey, _rounds)
      ..put(_hideKey, _hideText);
    Navigator.pop(
      context,
      HifzSettings(
        startIndex: from,
        endIndex: to,
        repeatEach: _repeatEach,
        rounds: _rounds,
        hideText: _hideText,
      ),
    );
  }

  Widget _chips<T>(
    List<T> values,
    T selected,
    String Function(T) label,
    ValueChanged<T> onSelected,
  ) {
    final accent = AppColors.adaptiveAccent(context);
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final v in values)
          ChoiceChip(
            label: Text(label(v)),
            selected: v == selected,
            selectedColor: accent.withValues(alpha: .22),
            onSelected: (_) => setState(() => onSelected(v)),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = AppColors.adaptiveAccent(context);
    final isDark = AppColors.isDark(context);
    final from = _range.start.round();
    final to = _range.end.round();
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.adaptiveBorder(context),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              l10n.hifzTitle,
              style: AppTypography.screenTitle(context, size: 20),
            ),
            Text(
              l10n.hifzSubtitle,
              style: AppTypography.caption(context, size: 12),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.hifzRange(from + 1, to + 1),
              style: AppTypography.body(
                context,
                size: 14,
                weight: FontWeight.w800,
              ),
            ),
            if (widget.ayahCount > 1)
              RangeSlider(
                values: _range,
                min: 0,
                max: (widget.ayahCount - 1).toDouble(),
                divisions: widget.ayahCount - 1,
                activeColor: accent,
                onChanged: (v) => setState(() => _range = v),
              ),
            const SizedBox(height: 6),
            Text(
              l10n.hifzRepeatEach,
              style: AppTypography.caption(context, size: 12),
            ),
            const SizedBox(height: 8),
            _chips<int>(
              [1, 3, 5, 10, 20],
              _repeatEach,
              l10n.hifzTimes,
              (v) => _repeatEach = v,
            ),
            const SizedBox(height: 14),
            Text(
              l10n.hifzRounds,
              style: AppTypography.caption(context, size: 12),
            ),
            const SizedBox(height: 8),
            _chips<int>(
              [1, 3, 5, 0],
              _rounds,
              (v) => v == 0 ? l10n.hifzEndless : l10n.hifzTimes(v),
              (v) => _rounds = v,
            ),
            const SizedBox(height: 8),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              value: _hideText,
              activeThumbColor: accent,
              title: Text(
                l10n.hifzHideText,
                style: AppTypography.body(
                  context,
                  size: 14,
                  weight: FontWeight.w700,
                ),
              ),
              subtitle: Text(
                l10n.hifzHideTextHint,
                style: AppTypography.caption(context),
              ),
              onChanged: (v) => setState(() => _hideText = v),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: accent,
                  foregroundColor: isDark
                      ? AppColors.darkBackground
                      : Colors.white,
                ),
                icon: const AppIcon(Icons.play_arrow_rounded),
                label: Text(
                  l10n.hifzStart,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                onPressed: () => _start(from, to),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
