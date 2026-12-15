import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/app_icon.dart';
import '../../core/widgets/art_card.dart';
import '../../core/widgets/base_app_bar.dart';
import '../../core/widgets/points_celebration.dart' show rubElHizbPath;
import '../../language/generated/app_localizations.dart';
import '../holy_message/holy_message_card.dart' show HolyMessageButton;
import 'discover_scene.dart';
import 'discover_service.dart';
import '../../core/widgets/scroll_fade.dart';

/// Shown on Home as the app opens: one feature that fits the moment, with a
/// button that opens it. A tap beside it or back closes it.
class DiscoverDialog extends StatelessWidget {
  const DiscoverDialog({super.key, required this.pick, this.sky});

  final DiscoverPick pick;

  /// The light over the mosque; by the clock when null.
  final SceneSky? sky;

  /// True when the user wants to open the feature.
  static Future<bool> show(BuildContext context, DiscoverPick pick) async =>
      await showDialog<bool>(
        context: context,
        barrierColor: Colors.black.withValues(alpha: .65),
        builder: (_) => DiscoverDialog(pick: pick),
      ) ??
      false;

  static const double _radius = 28;
  static const double _medal = 84;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final base = OnArt.base;
    // Less sky on short screens, so the words keep their room.
    final height = math.min(190.0, MediaQuery.sizeOf(context).height * .26);
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.all(28),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(_radius),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: .5),
                blurRadius: 32,
                offset: const Offset(0, 16),
              ),
            ],
          ),
          child: Container(
            clipBehavior: Clip.antiAlias,
            foregroundDecoration: BoxDecoration(
              borderRadius: BorderRadius.circular(_radius),
              border: Border.all(color: OnArt.gold.withValues(alpha: .45)),
            ),
            decoration: BoxDecoration(
              color: base,
              borderRadius: BorderRadius.circular(_radius),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: ScrollFade(
                    top: false,
                    bottom: true,
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(
                            height: height + _medal * .4,
                            width: double.infinity,
                            child: Stack(
                              alignment: Alignment.bottomCenter,
                              children: [
                                Positioned(
                                  top: 0,
                                  left: 0,
                                  right: 0,
                                  height: height,
                                  child: DiscoverScene(
                                    sky: sky ?? SceneSky.at(DateTime.now()),
                                    base: base,
                                  ),
                                ),
                                _Medal(pick: pick, base: base, size: _medal),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(24, 10, 24, 4),
                            child: Column(
                              children: [
                                Text(
                                  pick.toolName(l10n),
                                  textAlign: TextAlign.center,
                                  style: AppBarTextStyles.title(
                                    context,
                                    color: OnArt.gold,
                                    size: 24,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  pick.message(l10n),
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: OnArt.title,
                                    fontSize: 16,
                                    height: 1.45,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      HolyMessageButton(
                        label: l10n.exploreMore,
                        onPressed: () => Navigator.pop(context, true),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(context, false),
                        style: TextButton.styleFrom(
                          foregroundColor: OnArt.caption,
                          minimumSize: const Size.fromHeight(44),
                        ),
                        child: Text(l10n.discoverLater),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The feature's own icon on an eight-pointed gold star.
class _Medal extends StatelessWidget {
  const _Medal({required this.pick, required this.base, required this.size});

  final DiscoverPick pick;
  final Color base;
  final double size;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: CustomPaint(
      painter: _MedalPainter(base),
      child: Center(
        child: GlyphIcon(
          pick.topic.glyph,
          size: size * .4,
          color: AppColors.darkBackground,
        ),
      ),
    ),
  );
}

class _MedalPainter extends CustomPainter {
  const _MedalPainter(this.base);

  final Color base;

  @override
  void paint(Canvas canvas, Size size) {
    final centre = size.center(Offset.zero);
    final r = size.shortestSide / 2;
    Path star(double radius) => rubElHizbPath(centre, radius, math.pi / 8);
    canvas
      ..drawPath(
        star(r).shift(const Offset(0, 4)),
        Paint()
          ..color = Colors.black.withValues(alpha: .4)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
      )
      ..drawPath(star(r), Paint()..color = base)
      ..drawPath(
        star(r * .9),
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFFEDBE), Color(0xFFE5BD62), Color(0xFFB98A35)],
          ).createShader(Offset.zero & size),
      )
      ..drawCircle(
        centre,
        r * .6,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..color = const Color(0xFF8A6420).withValues(alpha: .55),
      );
  }

  @override
  bool shouldRepaint(_MedalPainter old) => old.base != base;
}
