import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

/// Keeps an item of a lazy list (the ayah being recited) in the middle of
/// the visible area while the items around it change height: an inline ad
/// loading or giving up its slot, the translation coming in, estimated sizes
/// being laid out.
///
/// The destination is worked out again on every frame, so a scroll under way
/// bends toward the item instead of ending where it used to be.
class ListItemFollower {
  ListItemFollower({
    required this.controller,
    required this.contextOf,
    required this.highestBuilt,
    required this.insets,
  });

  final ScrollController controller;

  /// The context of item [index], null while it is not built.
  final BuildContext? Function(int index) contextOf;

  /// The highest index built now, -1 when none is.
  final int Function() highestBuilt;

  /// What covers the top and the bottom of the list (app bar, player).
  final ({double top, double bottom}) Function() insets;

  /// Frames spent looking for an unbuilt item, then settling on it.
  static const _maxSteps = 120;

  int _token = 0;
  int? _index;
  double _from = 0;
  Duration? _startedAt;

  /// The user takes over: nothing moves until the next [bring].
  void cancel() {
    _token++;
    _index = null;
  }

  /// Brings item [index] to the middle of the visible area, or its top just
  /// under the app bar when it is taller than that.
  void bring(int index, {Duration duration = Duration.zero}) {
    final token = ++_token;
    _index = index;
    _startedAt = null;
    var steps = 0;
    var settling = 0;
    var still = 0;

    void next(FrameCallback callback) {
      WidgetsBinding.instance.addPostFrameCallback(callback);
      WidgetsBinding.instance.scheduleFrame();
    }

    void frame(Duration now) {
      if (token != _token || !controller.hasClients) return;
      final pos = controller.position;
      final target = _targetOf(index);
      if (target == null) {
        // Not built yet (far away, or behind an ad and a long ayah): go
        // toward it a screen at a time until it is.
        if (++steps > _maxSteps) return;
        final step = pos.viewportDimension * .9;
        final to = highestBuilt() < index
            ? pos.pixels + step
            : pos.pixels - step;
        controller.jumpTo(
          to.clamp(pos.minScrollExtent, pos.maxScrollExtent).toDouble(),
        );
        next(frame);
        return;
      }
      if (_startedAt == null) {
        _startedAt = now;
        _from = pos.pixels;
      }
      final elapsed = now - _startedAt!;
      if (elapsed < duration) {
        final t = Curves.easeInOutCubic.transform(
          elapsed.inMicroseconds / duration.inMicroseconds,
        );
        controller.jumpTo(_from + (target - _from) * t);
        next(frame);
        return;
      }
      if ((target - pos.pixels).abs() > 1) {
        controller.jumpTo(target);
        still = 0;
      } else {
        still++;
      }
      // Holds for a few frames, or gives up after about two seconds.
      if (still < 4 && ++settling < _maxSteps) next(frame);
    }

    next(frame);
  }

  /// Call while the slot at [slot] is still laid out, as it gives up its
  /// height (an ad that did not load). A slot out of sight above takes its
  /// height off the scroll position in the same frame, so nothing on screen
  /// moves; one in sight lets the followed item settle again.
  void onSlotCollapsing(BuildContext slot) {
    if (!slot.mounted || !controller.hasClients) return;
    final box = slot.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return;
    final viewport = RenderAbstractViewport.maybeOf(box);
    if (viewport == null) return;
    final pos = controller.position;
    final height = box.size.height;
    final end = viewport.getOffsetToReveal(box, 0).offset + height;
    if (height > 0 && end <= pos.pixels + insets().top) {
      pos.correctBy(-height);
      _from -= height;
      return;
    }
    final index = _index;
    if (index != null) {
      bring(index, duration: const Duration(milliseconds: 300));
    }
  }

  double? _targetOf(int index) {
    final context = contextOf(index);
    if (context == null || !context.mounted) return null;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return null;
    final viewport = RenderAbstractViewport.maybeOf(box);
    if (viewport == null) return null;
    final pos = controller.position;
    final covered = insets();
    final visible = pos.viewportDimension - covered.top - covered.bottom;
    final top = viewport.getOffsetToReveal(box, 0).offset - covered.top;
    final height = box.size.height;
    final target = height < visible ? top - (visible - height) / 2 : top - 8;
    return target.clamp(pos.minScrollExtent, pos.maxScrollExtent).toDouble();
  }
}
