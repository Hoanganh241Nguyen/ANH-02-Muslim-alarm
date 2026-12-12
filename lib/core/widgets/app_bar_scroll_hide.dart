import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

/// Hides the page's app bar while the user scrolls the content down and
/// brings it back as soon as they scroll up (or reach the top).
///
/// Wrap a page (above its Scaffold, so a Scaffold `appBar` sees it too).
/// [AppBaseAppBar] and [AppTopBar] read it through [CollapsibleAppBar]:
/// the bar fades out first, then folds its height away so the content
/// moves up; showing plays the reverse. Only scrolls the user starts move
/// the bar; programmatic jumps (auto-scroll to the ayah playing) don't.
class AppBarScrollHide extends StatefulWidget {
  const AppBarScrollHide({super.key, required this.child});

  final Widget child;

  /// Visibility of the bar, 1 shown and 0 hidden; null outside a scope.
  static Animation<double>? maybeOf(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<_AppBarScrollHideScope>()
      ?.visibility;

  @override
  State<AppBarScrollHide> createState() => _AppBarScrollHideState();
}

class _AppBarScrollHideState extends State<AppBarScrollHide>
    with SingleTickerProviderStateMixin {
  /// Scroll distance in one direction before the bar reacts.
  static const double _threshold = 14;

  late final AnimationController _visibility = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 320),
    value: 1,
  );

  bool _userScrolling = false;
  double _travel = 0;

  @override
  void dispose() {
    _visibility.dispose();
    super.dispose();
  }

  void _show() {
    if (_visibility.status == AnimationStatus.forward ||
        _visibility.value == 1) {
      return;
    }
    _visibility.animateTo(1, curve: Curves.easeOutCubic);
  }

  void _hide() {
    if (_visibility.status == AnimationStatus.reverse ||
        _visibility.value == 0) {
      return;
    }
    _visibility.animateBack(0, curve: Curves.easeInOutCubic);
  }

  /// Off (owner's decision, 2026-12-11): app bars stay on screen while the
  /// content scrolls. Turn back on to hide them on scroll down again.
  static const bool hideOnScroll = false;

  bool _onScroll(ScrollNotification n) {
    if (!hideOnScroll) return false;
    if (n.metrics.axis != Axis.vertical) return false;
    if (n is ScrollStartNotification) {
      if (n.dragDetails != null) _userScrolling = true;
      _travel = 0;
    } else if (n is ScrollEndNotification) {
      _userScrolling = false;
      _travel = 0;
    } else if (n is ScrollUpdateNotification) {
      final m = n.metrics;
      if (m.pixels <= m.minScrollExtent + 1) {
        _travel = 0;
        _show();
        return false;
      }
      // Ignore the rubber band past either end and scrolls nobody dragged.
      if (!_userScrolling || m.pixels >= m.maxScrollExtent) return false;
      final delta = n.scrollDelta ?? 0;
      if (delta == 0) return false;
      if ((delta > 0) != (_travel > 0)) _travel = 0;
      _travel += delta;
      if (_travel > _threshold) {
        _hide();
      } else if (_travel < -_threshold) {
        _show();
      }
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: _onScroll,
      child: _AppBarScrollHideScope(
        visibility: _visibility,
        child: widget.child,
      ),
    );
  }
}

class _AppBarScrollHideScope extends InheritedWidget {
  const _AppBarScrollHideScope({
    required this.visibility,
    required super.child,
  });

  final Animation<double> visibility;

  @override
  bool updateShouldNotify(_AppBarScrollHideScope oldWidget) =>
      oldWidget.visibility != visibility;
}

/// Fades [child] out, then folds its height to [keepHeight], following the
/// nearest [AppBarScrollHide]. Without one it is just [child].
class CollapsibleAppBar extends StatelessWidget {
  const CollapsibleAppBar({
    super.key,
    required this.child,
    this.keepHeight = 0,
    this.backgroundColor,
    this.keepLayout = false,
    this.fadeChild = true,
  });

  final Widget child;

  /// Keep the full height in layout and only clip what shows, so the page
  /// under a Scaffold bar with extendBodyBehindAppBar keeps a fixed inset.
  final bool keepLayout;

  /// Fade all of [child]; turn off to fade only part of it with
  /// [AppBarScrollFade] (e.g. keep a frosted background on the status bar).
  final bool fadeChild;

  /// Height kept while hidden, e.g. the status bar under a Scaffold app bar.
  final double keepHeight;

  /// Painted under the bar so the kept area keeps the bar's color.
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final visibility = AppBarScrollHide.maybeOf(context);
    if (visibility == null) return child;
    // Hiding plays 1 → 0: fade during the first half, fold the second.
    final opacity = CurvedAnimation(
      parent: visibility,
      curve: const Interval(.45, 1, curve: Curves.easeOut),
    );
    return AnimatedBuilder(
      animation: visibility,
      builder: (context, bar) {
        final fold = const Interval(
          0,
          .6,
          curve: Curves.easeInOut,
        ).transform(visibility.value);
        Widget result = _FoldBox(
          fraction: fold,
          keepHeight: keepHeight,
          keepLayout: keepLayout,
          child: bar!,
        );
        if (backgroundColor != null) {
          result = ColoredBox(color: backgroundColor!, child: result);
        }
        return IgnorePointer(ignoring: visibility.value < .5, child: result);
      },
      child: fadeChild ? FadeTransition(opacity: opacity, child: child) : child,
    );
  }
}

/// Top padding for content that does NOT scroll under the bar (a search
/// field above a list): it is [shownInset] while the bar shows and shrinks
/// to [hiddenInset] in step with the bar's fold, so the content moves up
/// with the bar instead of floating below an empty strip.
class AppBarFollowingInset extends StatelessWidget {
  const AppBarFollowingInset({
    super.key,
    required this.shownInset,
    required this.hiddenInset,
    required this.child,
  });

  final double shownInset;
  final double hiddenInset;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final visibility = AppBarScrollHide.maybeOf(context);
    if (visibility == null) {
      return Padding(
        padding: EdgeInsets.only(top: shownInset),
        child: child,
      );
    }
    return AnimatedBuilder(
      animation: visibility,
      builder: (context, child) {
        // Same fold curve as CollapsibleAppBar.
        final fold = const Interval(
          0,
          .6,
          curve: Curves.easeInOut,
        ).transform(visibility.value);
        return Padding(
          padding: EdgeInsets.only(
            top: hiddenInset + (shownInset - hiddenInset) * fold,
          ),
          child: child,
        );
      },
      child: child,
    );
  }
}

/// Fades [child] with the nearest [AppBarScrollHide], like
/// [CollapsibleAppBar] does with its whole child.
class AppBarScrollFade extends StatelessWidget {
  const AppBarScrollFade({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final visibility = AppBarScrollHide.maybeOf(context);
    if (visibility == null) return child;
    return FadeTransition(
      opacity: CurvedAnimation(
        parent: visibility,
        curve: const Interval(.45, 1, curve: Curves.easeOut),
      ),
      child: child,
    );
  }
}

/// Lays [child] out at its full height and shows only
/// `keepHeight + (full - keepHeight) * fraction` of it, anchored at the
/// bottom so a status-bar inset slides away first.
class _FoldBox extends SingleChildRenderObjectWidget {
  const _FoldBox({
    required this.fraction,
    required this.keepHeight,
    required this.keepLayout,
    required super.child,
  });

  final double fraction;
  final double keepHeight;
  final bool keepLayout;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderFoldBox(fraction, keepHeight, keepLayout);

  @override
  void updateRenderObject(BuildContext context, _RenderFoldBox renderObject) {
    renderObject
      ..fraction = fraction
      ..keepHeight = keepHeight
      ..keepLayout = keepLayout;
  }
}

class _RenderFoldBox extends RenderProxyBox {
  _RenderFoldBox(this._fraction, this._keepHeight, this._keepLayout);

  bool _keepLayout;
  bool get keepLayout => _keepLayout;
  set keepLayout(bool v) {
    if (v == _keepLayout) return;
    _keepLayout = v;
    markNeedsLayout();
  }

  double _fraction;
  double get fraction => _fraction;
  set fraction(double v) {
    if (v == _fraction) return;
    _fraction = v;
    markNeedsLayout();
  }

  double _keepHeight;
  double get keepHeight => _keepHeight;
  set keepHeight(double v) {
    if (v == _keepHeight) return;
    _keepHeight = v;
    markNeedsLayout();
  }

  double _offset = 0;
  double _shown = 0;
  final LayerHandle<ClipRectLayer> _clip = LayerHandle<ClipRectLayer>();

  @override
  void dispose() {
    _clip.layer = null;
    super.dispose();
  }

  @override
  void performLayout() {
    final child = this.child!;
    child.layout(constraints.loosen(), parentUsesSize: true);
    final full = child.size.height;
    final keep = _keepHeight.clamp(0.0, full);
    final shown = keep + (full - keep) * _fraction;
    size = constraints.constrain(
      Size(child.size.width, _keepLayout ? full : shown),
    );
    _shown = shown.clamp(0.0, size.height);
    _offset = _shown - full;
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    if (_offset >= 0) {
      _clip.layer = null;
      context.paintChild(child!, offset);
      return;
    }
    _clip.layer = context.pushClipRect(
      needsCompositing,
      offset,
      Offset.zero & Size(size.width, _shown),
      (context, offset) =>
          context.paintChild(child!, offset.translate(0, _offset)),
      oldLayer: _clip.layer,
    );
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    if (!(Offset.zero & Size(size.width, _shown)).contains(position)) {
      return false;
    }
    return result.addWithPaintOffset(
      offset: Offset(0, _offset),
      position: position,
      hitTest: (result, transformed) =>
          child!.hitTest(result, position: transformed),
    );
  }

  @override
  void applyPaintTransform(RenderBox child, Matrix4 transform) {
    transform.translateByDouble(0, _offset, 0, 1);
  }
}
