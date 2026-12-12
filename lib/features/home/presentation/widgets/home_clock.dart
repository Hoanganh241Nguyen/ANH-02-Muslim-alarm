import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../language/generated/app_localizations.dart';

/// The time now over today's date. Repaints on its own once a minute, on the
/// minute.
class HomeClock extends StatefulWidget {
  const HomeClock({super.key});

  @override
  State<HomeClock> createState() => _HomeClockState();
}

class _HomeClockState extends State<HomeClock> with WidgetsBindingObserver {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _schedule();
  }

  void _schedule() {
    _timer?.cancel();
    final now = DateTime.now();
    _timer = Timer(
      Duration(milliseconds: 60000 - now.second * 1000 - now.millisecond + 20),
      _tick,
    );
  }

  void _tick() {
    if (!mounted) return;
    setState(() {});
    _schedule();
  }

  /// Timers stand still while the app sleeps.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _tick();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final now = DateTime.now();
    // As the prayer times below are written.
    final time = DateFormat(l10n.hhMmA, l10n.localeName).format(now);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          time,
          maxLines: 1,
          style:
              AppTypography.body(
                context,
                size: 21,
                weight: FontWeight.w800,
                color: AppColors.adaptiveInk(context),
              ).copyWith(
                height: 1.15,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
        ),
        const SizedBox(height: 2),
        Text(
          toBeginningOfSentenceCase(
            DateFormat.MMMMEEEEd(l10n.localeName).format(now),
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppTypography.body(
            context,
            size: 13,
            color: AppColors.adaptiveSecondaryText(context),
          ).copyWith(height: 1.25),
        ),
      ],
    );
  }
}
