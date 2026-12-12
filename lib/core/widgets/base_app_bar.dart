import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../theme/app_typography.dart';
import 'app_bar_scroll_hide.dart';
import 'tool_page.dart';
import 'app_icon.dart';

class AppBarTextStyles {
  const AppBarTextStyles._();

  static TextStyle title(BuildContext context, {Color? color, double? size}) {
    return AppTypography.displayIslamic(
      color: color ?? AppColors.adaptiveInk(context),
      size: size ?? 28,
    );
  }

  static TextStyle subtitle(BuildContext context, {Color? color}) {
    return Theme.of(context).textTheme.labelMedium!.copyWith(
      color: color ?? AppColors.adaptiveSecondaryText(context),
      fontSize: 12,
      fontWeight: FontWeight.w700,
      height: 1.2,
      letterSpacing: 0,
    );
  }
}

class AppTopBarIcon extends StatelessWidget {
  const AppTopBarIcon({
    super.key,
    required this.icon,
    this.onTap,
    this.color,
    this.backgroundColor,
    this.tooltip,
    this.iconSize = 24,
  });

  final IconData icon;
  final double iconSize;
  final VoidCallback? onTap;
  final Color? color;
  final Color? backgroundColor;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final accent = color ?? AppColors.adaptiveInk(context);
    final bg =
        backgroundColor ?? AppColors.adaptiveCard(context, lightAlpha: .72);
    final button = Material(
      color: bg,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 42,
          height: 42,
          child: AppIcon(icon, color: accent, size: iconSize),
        ),
      ),
    );

    if (tooltip == null) return button;
    return Tooltip(message: tooltip!, child: button);
  }
}

/// The one back button of the app, the same on every page: a round plate with
/// a chevron. Fits both [AppTopBar] and a Material [AppBar]'s `leading`
/// (give that bar [barWidth] as its `leadingWidth`).
class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key, this.onTap, this.color});

  static const double barWidth = 64;

  /// Instead of leaving the page.
  final VoidCallback? onTap;

  /// For pages with their own palette; the app's ink otherwise.
  final Color? color;

  @override
  Widget build(BuildContext context) => Center(
    widthFactor: 1,
    heightFactor: 1,
    child: AppTopBarIcon(
      icon: AppIcons.arrowBackIosNew,
      iconSize: 20,
      color: color,
      tooltip: MaterialLocalizations.of(context).backButtonTooltip,
      // maybePop: a page may want to say something first (PopScope).
      onTap: onTap ?? () => Navigator.of(context).maybePop(),
    ),
  );
}

class AppTopBar extends StatelessWidget {
  const AppTopBar({
    super.key,
    this.title = '',
    this.titleChild,
    this.subtitle,
    this.leading,
    this.actions = const [],
    this.padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
    this.surfaceOpacity,
    this.titleColor,
  });

  final String title;

  /// Shown instead of [title] and [subtitle] (the city on Home).
  final Widget? titleChild;
  final String? subtitle;
  final Widget? leading;
  final List<Widget> actions;
  final EdgeInsetsGeometry padding;

  /// Tint of the frosted background; null picks one that suits the title.
  final double? surfaceOpacity;
  final Color? titleColor;

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final fg = titleColor ?? AppColors.adaptiveInk(context);
    // Pages opened from the Home toolkit get a back button.
    final leading =
        this.leading ??
        (ToolPageScope.of(context) ? const AppBackButton() : null);

    // Frosted glass: a tint that keeps the title readable, over a blur of
    // whatever is behind the bar.
    final tint =
        surfaceOpacity ??
        (ThemeData.estimateBrightnessForColor(fg) == Brightness.light
            ? .42
            : .58);
    final surface = ThemeData.estimateBrightnessForColor(fg) == Brightness.light
        ? AppColors.darkSurface
        : Colors.white;

    return CollapsibleAppBar(
      child: Padding(
        padding: padding,
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? .16 : .06),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: FrostedSurface(
            borderRadius: BorderRadius.circular(20),
            color: surface.withValues(alpha: tint),
            border: Border.all(color: AppColors.adaptiveBorder(context)),
            child: Container(
              constraints: const BoxConstraints(minHeight: 58),
              padding: const EdgeInsetsDirectional.fromSTEB(12, 6, 8, 6),
              child: Row(
                children: [
                  if (leading != null) ...[leading, const SizedBox(width: 12)],
                  Expanded(
                    child:
                        titleChild ??
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppBarTextStyles.title(context, color: fg),
                            ),
                            if (subtitle != null) ...[
                              const SizedBox(height: 3),
                              Text(
                                subtitle!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppBarTextStyles.subtitle(context),
                              ),
                            ],
                          ],
                        ),
                  ),
                  for (final action in actions) ...[
                    const SizedBox(width: 8),
                    action,
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Blurs what is behind [child] and lays a translucent [color] over it.
class FrostedSurface extends StatelessWidget {
  const FrostedSurface({
    super.key,
    required this.child,
    required this.color,
    this.borderRadius = BorderRadius.zero,
    this.border,
    // The blur is redone every frame while content scrolls under the bar:
    // a smaller radius costs much less and, under the tint, looks the same.
    this.sigma = 10,
  });

  final Widget child;
  final Color color;
  final BorderRadius borderRadius;
  final BoxBorder? border;
  final double sigma;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: color,
            borderRadius: borderRadius,
            border: border,
          ),
          child: child,
        ),
      ),
    );
  }
}

class AppBaseAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AppBaseAppBar({
    super.key,
    required this.title,
    this.subtitle,
    this.actions,
    this.leading,
    this.leadingWidth,
    this.centerTitle = true,
    this.backgroundColor,
    this.titleBuilder,
  });

  final String title;
  final String? subtitle;
  final List<Widget>? actions;
  final Widget? leading;
  final double? leadingWidth;
  final bool centerTitle;
  final Color? backgroundColor;

  /// Wraps the title block, e.g. in an ornamental frame (Quran reader).
  final Widget Function(BuildContext context, Widget title)? titleBuilder;

  @override
  Size get preferredSize =>
      Size.fromHeight(titleBuilder != null ? 84 : (subtitle == null ? 64 : 72));

  /// Space above the first content of a page whose body scrolls under this
  /// bar (Scaffold.extendBodyBehindAppBar): the status bar plus the bar.
  /// Fixed, so the content does not move while the bar hides on scroll.
  ///
  /// Call it with a context above the Scaffold (the page's own build). Inside
  /// the Scaffold body Flutter already counts the bar in
  /// `MediaQuery.paddingOf(context).top`: use [bodyInset] there.
  static double contentInset(
    BuildContext context, {
    bool subtitle = true,
    bool framed = false,
  }) =>
      MediaQuery.paddingOf(context).top + (framed ? 84 : (subtitle ? 72 : 64));

  /// [contentInset] for a context inside the Scaffold body.
  static double bodyInset(BuildContext context) =>
      MediaQuery.paddingOf(context).top;

  @override
  Widget build(BuildContext context) {
    final background =
        backgroundColor ??
        (AppColors.isDark(context) ? AppColors.darkSurface : Colors.white);
    // Frosted glass over whatever is behind the bar; the status-bar strip
    // keeps it while the bar folds away.
    // Its layout height never changes, so pages that scroll under it keep
    // a fixed top inset (see contentInset).
    return CollapsibleAppBar(
      keepHeight: MediaQuery.paddingOf(context).top,
      keepLayout: true,
      fadeChild: false,
      child: FrostedSurface(
        color: background.withValues(alpha: .84),
        border: Border(
          bottom: BorderSide(
            color: AppColors.adaptiveBorder(context, alpha: .12),
          ),
        ),
        child: AppBarScrollFade(child: _buildBar(context)),
      ),
    );
  }

  Widget _buildBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.transparent,
      scrolledUnderElevation: 0,
      elevation: 0,
      centerTitle: centerTitle,
      leading: leading,
      leadingWidth: leadingWidth ?? AppBackButton.barWidth,
      actions: actions,
      toolbarHeight: preferredSize.height,
      title: titleBuilder == null
          ? _plainTitle(context)
          : _framedTitle(context),
    );
  }

  Widget _plainTitle(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppBarTextStyles.title(context, size: 18),
      ),
      if (subtitle != null) ...[
        const SizedBox(height: 3),
        Text(
          subtitle!,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppBarTextStyles.subtitle(context),
        ),
      ],
    ],
  );

  /// Only the name goes in the frame, so it stays large; the subtitle sits
  /// under the frame at full size instead of being shrunk inside it.
  Widget _framedTitle(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      titleBuilder!(
        context,
        Text(
          title,
          maxLines: 1,
          style: AppBarTextStyles.title(context, size: 19),
        ),
      ),
      if (subtitle != null) ...[
        const SizedBox(height: 4),
        Text(
          subtitle!,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppBarTextStyles.subtitle(context),
        ),
      ],
    ],
  );
}
