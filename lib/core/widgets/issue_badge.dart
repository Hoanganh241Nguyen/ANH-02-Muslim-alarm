import 'package:flutter/material.dart';

import '../../language/generated/app_localizations.dart';
import '../constants/app_colors.dart';

/// The red number of problems found, as on a phone's app icons. Nothing at 0.
class IssueBadge extends StatelessWidget {
  const IssueBadge({super.key, required this.count});

  static const Color red = Color(0xFFE5484D);

  final int count;

  @override
  Widget build(BuildContext context) {
    if (count <= 0) return const SizedBox.shrink();
    return Semantics(
      label: AppLocalizations.of(context).troubleshootIssues(count),
      excludeSemantics: true,
      child: Container(
        constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
        padding: const EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
          color: red,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.darkBackground, width: 1.5),
        ),
        // Its own size, whatever room the parent gives.
        child: Center(
          widthFactor: 1,
          heightFactor: 1,
          child: Text(
            '$count',
            textScaler: TextScaler.noScaling,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              height: 1,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }
}
