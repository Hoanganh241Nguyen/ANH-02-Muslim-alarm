import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/art_card.dart';
import '../../core/widgets/points_celebration.dart' show rubElHizbPath;
import '../../core/widgets/app_icon.dart';
import '../../core/widgets/scroll_fade.dart';

/// The picture for each of the daily messages, in their order.
const List<CardArt> holyMessageArt = [
  CardArt.hadithManners,
  CardArt.hadithHearts,
  CardArt.hadithSmallDeeds,
  CardArt.hadithKindness,
  CardArt.hadithGoodWord,
];

/// Splits "Speak a good word… (Bukhari)" into the words and the collection
/// they come from. Without brackets at the end there is no source.
({String words, String? source}) splitHadith(String message) {
  final match = RegExp(
    r'^(.*\S)\s*[(（]([^()（）]+)[)）]\s*[.。।]?$',
    dotAll: true,
  ).firstMatch(message.trim());
  return match == null
      ? (words: message.trim(), source: null)
      : (words: match[1]!, source: match[2]!.trim());
}

/// A message under a large picture that melts into the card, with a fine gold
/// edge: the exit reminder, the "message received" sheet and today's message.
///
/// [body] scrolls when the text is long or the font large; [actions] stay put.
class HolyMessageCard extends StatelessWidget {
  const HolyMessageCard({
    super.key,
    required this.art,
    required this.body,
    this.actions,
  });

  final CardArt art;
  final Widget body;
  final Widget? actions;

  static const double _radius = 30;

  @override
  Widget build(BuildContext context) {
    final base = OnArt.base;
    return Container(
      padding: const EdgeInsets.all(1.6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(_radius),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFEDBE), Color(0xFF9C7A35), OnArt.gold],
          stops: [0, .55, 1],
        ),
        boxShadow: [
          BoxShadow(
            color: OnArt.gold.withValues(alpha: .16),
            blurRadius: 44,
            spreadRadius: 2,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: .45),
            blurRadius: 30,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(_radius - 1.6),
        child: ColoredBox(
          color: base,
          child: LayoutBuilder(
            builder: (context, box) {
              // Leaves room for the words on short screens.
              final height = math.min(
                box.maxWidth * .75,
                box.maxHeight.isFinite ? box.maxHeight * .46 : double.infinity,
              );
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: height,
                    width: double.infinity,
                    child: _Picture(art: art, base: base),
                  ),
                  Flexible(
                    child: ScrollFade(
                      bottom: true,
                      child: SingleChildScrollView(
                        padding: EdgeInsets.fromLTRB(
                          24,
                          2,
                          24,
                          actions == null ? 28 : 4,
                        ),
                        child: SizedBox(width: double.infinity, child: body),
                      ),
                    ),
                  ),
                  if (actions != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
                      child: actions,
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

/// The scene, settling gently into place and fading into the card below.
class _Picture extends StatelessWidget {
  const _Picture({required this.art, required this.base});

  final CardArt art;
  final Color base;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    return ClipRect(
      child: Stack(
        fit: StackFit.expand,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: still ? 1 : 1.1, end: 1),
            duration: Duration(milliseconds: still ? 0 : 1100),
            curve: Curves.easeOutCubic,
            builder: (_, scale, child) =>
                Transform.scale(scale: scale, child: child),
            child: Image.asset(
              art.asset,
              fit: BoxFit.cover,
              excludeFromSemantics: true,
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [base.withValues(alpha: 0), base],
                stops: const [.62, 1],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The name of the card between two gold lines that fade outwards.
class HolyMessageHeading extends StatelessWidget {
  const HolyMessageHeading(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    Widget line(AlignmentGeometry from, AlignmentGeometry to) => SizedBox(
      width: 34,
      child: Container(
        height: 1,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: from,
            end: to,
            colors: [OnArt.gold.withValues(alpha: 0), OnArt.gold],
          ),
        ),
      ),
    );
    const star = Padding(
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: SizedBox.square(
        dimension: 9,
        child: CustomPaint(painter: _StarPainter()),
      ),
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        line(AlignmentDirectional.centerStart, AlignmentDirectional.centerEnd),
        star,
        Flexible(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: OnArt.gold,
              fontSize: 14,
              height: 1.3,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        star,
        line(AlignmentDirectional.centerEnd, AlignmentDirectional.centerStart),
      ],
    );
  }
}

/// A hadith: the words large, its collection on a gold plate below.
class HadithText extends StatelessWidget {
  const HadithText(this.message, {super.key, this.size = 19});

  final String message;
  final double size;

  @override
  Widget build(BuildContext context) {
    final (:words, :source) = splitHadith(message);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          words,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: OnArt.title,
            fontSize: size,
            height: 1.45,
            fontWeight: FontWeight.w700,
          ),
        ),
        if (source != null) ...[
          const SizedBox(height: 14),
          DecoratedBox(
            decoration: BoxDecoration(
              color: OnArt.gold.withValues(alpha: .13),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: OnArt.gold.withValues(alpha: .4)),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 5),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const AppIcon(
                    Icons.menu_book_rounded,
                    size: 14,
                    color: OnArt.gold,
                  ),
                  const SizedBox(width: 7),
                  Flexible(
                    child: Text(
                      source,
                      style: const TextStyle(
                        color: OnArt.gold,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// The gold button of a [HolyMessageCard], or a quiet outlined one.
class HolyMessageButton extends StatelessWidget {
  const HolyMessageButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.gold = true,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool gold;

  @override
  Widget build(BuildContext context) {
    final ink = gold ? AppColors.darkBackground : OnArt.title;
    final radius = BorderRadius.circular(26);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: gold
            ? const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFF8DF9B), Color(0xFFDDB155)],
              )
            : null,
        color: gold ? null : Colors.white.withValues(alpha: .09),
        border: Border.all(
          color: gold
              ? const Color(0xFFFFF0C7)
              : Colors.white.withValues(alpha: .28),
        ),
        boxShadow: gold
            ? [
                BoxShadow(
                  color: OnArt.gold.withValues(alpha: .28),
                  blurRadius: 16,
                  offset: const Offset(0, 5),
                ),
              ]
            : null,
      ),
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          foregroundColor: ink,
          minimumSize: const Size.fromHeight(50),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          shape: RoundedRectangleBorder(borderRadius: radius),
          textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
            fontSize: 15.5,
            fontWeight: FontWeight.w800,
          ),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                AppIcon(icon, size: 20, color: ink),
                const SizedBox(width: 7),
              ],
              Text(label),
            ],
          ),
        ),
      ),
    );
  }
}

class _StarPainter extends CustomPainter {
  const _StarPainter();

  @override
  void paint(Canvas canvas, Size size) => canvas.drawPath(
    rubElHizbPath(size.center(Offset.zero), size.width / 2, math.pi / 8),
    Paint()..color = OnArt.gold,
  );

  @override
  bool shouldRepaint(_StarPainter oldDelegate) => false;
}
