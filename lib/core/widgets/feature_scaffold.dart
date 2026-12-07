import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import 'base_app_bar.dart';
import 'app_bar_scroll_hide.dart';

/// Page frame shared by the secondary feature screens (tracker style).
class FeatureScaffold extends StatelessWidget {
  const FeatureScaffold({
    super.key,
    required this.title,
    required this.body,
    this.subtitle,
    this.actions,
    this.bottom,
  });

  final String title;
  final String? subtitle;
  final List<Widget>? actions;
  final Widget body;
  final Widget? bottom;

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    return AppBarScrollHide(
      child: Scaffold(
        backgroundColor: isDark ? AppColors.darkBackground : AppColors.ivory,
        // Content scrolls under the frosted bar; bodies start below it with
        // AppBaseAppBar.contentInset.
        extendBodyBehindAppBar: true,
        appBar: AppBaseAppBar(
          backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
          leading: IconButton(
            icon: Icon(
              AppIcons.arrowBackIosNew,
              color: AppColors.adaptiveText(context),
              size: 20,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: title,
          subtitle: subtitle,
          actions: actions,
        ),
        body: body,
        bottomNavigationBar: bottom,
      ),
    );
  }
}

/// Rounded card used across the feature screens.
class FeatureCard extends StatelessWidget {
  const FeatureCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
    this.highlight = false,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.adaptiveAccent(context);
    return Material(
      color: AppColors.isDark(context) ? AppColors.darkCard : Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: highlight
                  ? accent.withValues(alpha: .6)
                  : AppColors.adaptiveBorder(context),
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Round tinted icon badge used at the start of feature rows.
class FeatureIcon extends StatelessWidget {
  const FeatureIcon(this.icon, {super.key, this.color, this.size = 38});

  final IconData icon;
  final Color? color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.adaptiveAccent(context);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: c.withValues(alpha: AppColors.isDark(context) ? .18 : .12),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: c, size: size * .52),
    );
  }
}
