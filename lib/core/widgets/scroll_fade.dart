import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

/// Lets what scrolls out of [child] fade away at the edge instead of being
/// cut off in a straight line under a title, tabs or a search field.
///
/// Wrap the scroll view itself (a vertical one). Nothing is faded while the
/// content rests at that edge: the fade grows with the distance scrolled, so
/// the first row stays fully readable without any extra padding.
class ScrollFade extends StatefulWidget {
  const ScrollFade({
    super.key,
    required this.child,
    this.top = true,
    this.bottom = false,
    this.extent = 32,
  });

  final Widget child;

  /// Fade at the top edge, under a fixed header.
  final bool top;

  /// Fade at the bottom edge, above something fixed (a dialog's buttons).
  final bool bottom;

  /// Height of the fade.
  final double extent;

  @override
  State<ScrollFade> createState() => _ScrollFadeState();
}

class _ScrollFadeState extends State<ScrollFade> {
  /// How much is hidden past each edge, 0 (at rest) to 1 (full fade).
  final ValueNotifier<(double, double)> _hidden = ValueNotifier((0, 0));

  @override
  void dispose() {
    _hidden.dispose();
    super.dispose();
  }

  void _read(ScrollMetrics m, int depth) {
    if (depth != 0 || m.axis != Axis.vertical) return;
    // At full strength well before the first row has left, so a short
    // scroll shows no cut either.
    double part(double hidden) => (hidden / (widget.extent * .4)).clamp(0, 1);
    _hidden.value = (part(m.extentBefore), part(m.extentAfter));
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<Notification>(
      onNotification: (n) {
        if (n is ScrollNotification) _read(n.metrics, n.depth);
        // Also the first layout, and content that grows or shrinks.
        if (n is ScrollMetricsNotification) _read(n.metrics, n.depth);
        return false;
      },
      child: _FadeMask(
        hidden: _hidden,
        top: widget.top,
        bottom: widget.bottom,
        extent: widget.extent,
        child: widget.child,
      ),
    );
  }
}

class _FadeMask extends SingleChildRenderObjectWidget {
  const _FadeMask({
    required this.hidden,
    required this.top,
    required this.bottom,
    required this.extent,
    required super.child,
  });

  final ValueNotifier<(double, double)> hidden;
  final bool top;
  final bool bottom;
  final double extent;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderFadeMask(hidden, top, bottom, extent);

  @override
  void updateRenderObject(BuildContext context, _RenderFadeMask renderObject) =>
      renderObject.update(top, bottom, extent);
}

/// A ShaderMask that only repaints while scrolling, and costs nothing while
/// there is nothing to fade.
class _RenderFadeMask extends RenderProxyBox {
  _RenderFadeMask(this._hidden, this._top, this._bottom, this._extent);

  final ValueNotifier<(double, double)> _hidden;
  bool _top;
  bool _bottom;
  double _extent;

  void update(bool top, bool bottom, double extent) {
    if (top == _top && bottom == _bottom && extent == _extent) return;
    _top = top;
    _bottom = bottom;
    _extent = extent;
    markNeedsPaint();
  }

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    _hidden.addListener(markNeedsPaint);
  }

  @override
  void detach() {
    _hidden.removeListener(markNeedsPaint);
    super.detach();
  }

  @override
  bool get alwaysNeedsCompositing => child != null;

  @override
  ShaderMaskLayer? get layer => super.layer as ShaderMaskLayer?;

  @override
  void paint(PaintingContext context, Offset offset) {
    final before = _top ? _hidden.value.$1 : 0.0;
    final after = _bottom ? _hidden.value.$2 : 0.0;
    if (child == null || size.isEmpty || (before == 0 && after == 0)) {
      layer = null;
      super.paint(context, offset);
      return;
    }
    // Never more than a third of a short box at each edge.
    final edge = (_extent / size.height).clamp(0.0, 1 / 3);
    Color seen(double alpha) => Colors.black.withValues(alpha: alpha);
    // Eased: a straight ramp still shows a faint line where it starts.
    final shader = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        seen(1 - before),
        seen(1 - before * .72),
        seen(1 - before * .24),
        seen(1),
        seen(1),
        seen(1 - after * .24),
        seen(1 - after * .72),
        seen(1 - after),
      ],
      stops: [
        0,
        edge * .33,
        edge * .67,
        edge,
        1 - edge,
        1 - edge * .67,
        1 - edge * .33,
        1,
      ],
    ).createShader(Offset.zero & size);
    layer = (layer ?? ShaderMaskLayer())
      ..shader = shader
      ..maskRect = offset & size
      ..blendMode = BlendMode.dstIn;
    context.pushLayer(layer!, super.paint, offset);
  }
}
