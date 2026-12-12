import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../theme/app_typography.dart';
import 'feature_scaffold.dart';
import 'app_icon.dart';

/// The illustrated card backgrounds, assets/images/card_art/[name].webp, painted
/// for each card from scripts/card_art/card_art.py. Every card has a scene of its
/// own: none is used twice.
enum CardArt {
  // Azkar categories (the first two fill a tall tile).
  morning,
  evening,
  afterPrayer,
  sleep,
  waking,
  adhan,
  wudu,
  mosque,
  home,
  food,
  travel,
  distress,
  forgiveness,
  praise,
  iftar,
  quranForgiveness,
  quranRepentance,
  quranMercy,
  quranReverence,
  quranFamily,
  quranParents,
  quranPatience,
  quranJustice,
  quranRizq,
  quranKnowledge,
  quranDaily,
  azkarReminder,

  // Daily toolkit.
  toolQibla,
  toolNames,
  toolQuran,
  toolCalendar,
  toolTasbih,
  toolMessage,
  toolGallery,
  toolAzkar,
  toolKhatm,
  toolZakat,
  toolGuide,
  toolQada,
  toolRamadan,
  toolFasting,

  // Islamic calendar.
  calendarToday,
  eventNewYear,
  eventAshura,
  eventMawlid,
  eventIsraMiraj,
  eventMidShaban,
  eventRamadan,
  eventLaylatAlQadr,
  eventEidAlFitr,
  eventArafah,
  eventEidAlAdha,

  // Fasting.
  fastRamadan,
  fastArafah,
  fastAshura,
  fastTasua,
  fastDhulHijjah,
  fastWhiteDays,
  fastMonday,
  fastThursday,
  fastShawwal,

  // Ramadan.
  ramadanStatus,
  ramadanSuhoor,
  ramadanDua,

  // Missed prayers.
  qadaTotal,
  qadaEntry,

  // Home's "prayed today" card: five lamps, one for each prayer.
  prayersToday,

  // "Reminder of the day", one for each message, and the sheet announcing it.
  hadithManners,
  hadithHearts,
  hadithSmallDeeds,
  hadithKindness,
  hadithGoodWord,
  sacredMessage;

  String get asset => 'assets/images/card_art/$name.webp';
}

/// Text and icon colors on an [ArtCard]: the same in the light and dark
/// themes, as the artwork does not change.
abstract final class OnArt {
  static const Color title = Colors.white;
  static const Color caption = Color(0xEBFFFFFF);
  static const Color gold = Color(0xFFEBC873);
  static const List<Shadow> shadow = [
    // A tight edge round the letters, then a soft pool of shade.
    Shadow(color: Color(0xCC000000), blurRadius: 2, offset: Offset(0, .5)),
    Shadow(color: Color(0xB3000000), blurRadius: 10),
  ];

  /// The card color under the artwork, from the current skin.
  static Color get base =>
      Color.lerp(AppColors.emerald, AppColors.darkBackground, .45)!;
}

/// A card on its own illustration: the scene sits at the end and fades into
/// the skin's color under the text. Mirrored for right-to-left languages.
class ArtCard extends StatelessWidget {
  const ArtCard({
    super.key,
    required this.art,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.radius = 20,
    this.minHeight = 78,
    this.onTap,
    this.highlight = false,
    this.compact = false,
    this.fullScene = false,
  });

  /// Null leaves the plain card color.
  final CardArt? art;
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final double minHeight;
  final VoidCallback? onTap;
  final bool highlight;

  /// Half-width cards: the text reaches further over the scene, so it is
  /// shaded further too.
  final bool compact;

  /// The scene fills the card and carries its own shading (the tall tiles).
  final bool fullScene;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(radius);
    final base = OnArt.base;
    return Material(
      color: base,
      borderRadius: borderRadius,
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          if (art case final art?)
            Positioned.fill(
              child: Image.asset(
                art.asset,
                fit: BoxFit.cover,
                // Picks the part of the picture before it is mirrored, so it is
                // the right side in both directions.
                alignment: Alignment.centerRight,
                matchTextDirection: true,
                excludeFromSemantics: true,
                errorBuilder: (_, _, _) => const SizedBox.shrink(),
              ),
            ),
          // Keeps long or enlarged text clear of the scene.
          if (!fullScene)
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: AlignmentDirectional.centerStart,
                    end: AlignmentDirectional.centerEnd,
                    // Solid to where most names end, and never quite clear: a
                    // long name runs on over the picture.
                    stops: compact ? const [.3, .68, 1] : const [.4, .72, 1],
                    colors: [
                      base.withValues(alpha: .94),
                      base.withValues(alpha: compact ? .62 : .55),
                      base.withValues(alpha: compact ? .08 : .05),
                    ],
                  ),
                ),
              ),
            ),
          // Over the picture, so the ripple shows.
          Material(
            type: MaterialType.transparency,
            child: InkWell(
              onTap: onTap,
              child: Container(
                constraints: BoxConstraints(minHeight: minHeight),
                alignment: fullScene ? null : AlignmentDirectional.centerStart,
                padding: padding,
                decoration: BoxDecoration(
                  borderRadius: borderRadius,
                  border: Border.all(
                    color: OnArt.gold.withValues(alpha: highlight ? .7 : .35),
                  ),
                ),
                child: DefaultTextStyle.merge(
                  style: const TextStyle(shadows: OnArt.shadow),
                  child: child,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// [FeatureIcon] with a solid badge, readable on any artwork.
class ArtIcon extends StatelessWidget {
  const ArtIcon(this.icon, {super.key, this.size = 38});

  final IconData icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.darkBackground.withValues(alpha: .7),
        shape: BoxShape.circle,
      ),
      child: FeatureIcon(icon, color: OnArt.gold, size: size),
    );
  }
}

/// A short note at the end of an [ArtCard] ("in 5 days"), on its own plate so
/// it reads over any scene.
class ArtBadge extends StatelessWidget {
  const ArtBadge(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.darkBackground.withValues(alpha: .72),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
        child: Text(
          text,
          style: AppTypography.caption(context, size: 12, color: OnArt.gold),
        ),
      ),
    );
  }
}

/// A switch on an [ArtCard], with a dark track so it stands out.
class ArtSwitch extends StatelessWidget {
  const ArtSwitch({super.key, required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final track = AppColors.darkBackground.withValues(alpha: .82);
    return Switch.adaptive(
      value: value,
      activeThumbColor: OnArt.gold,
      activeTrackColor: track,
      inactiveThumbColor: OnArt.caption,
      inactiveTrackColor: track,
      trackOutlineColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? OnArt.gold
            : OnArt.caption.withValues(alpha: .5),
      ),
      onChanged: onChanged,
    );
  }
}

/// The "open" arrow at the end of an [ArtCard].
class ArtChevron extends StatelessWidget {
  const ArtChevron({super.key});

  @override
  Widget build(BuildContext context) => const AppIcon(
    Icons.chevron_right_rounded,
    color: OnArt.title,
    shadows: OnArt.shadow,
  );
}
