import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_skin.dart';
import '../../../../core/theme/skin_backdrop.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../../core/widgets/app_glyphs.dart';
import '../../../../core/widgets/app_icon.dart';

/// A still picture of the Home screen drawn in [skin]'s colors, so a skin
/// (locked or not) can be judged before it is applied. Drawn at a phone's
/// size (390 x 780); wrap it in a FittedBox to show it smaller.
///
/// It reads only [skin], never the applied skin, and runs nothing (no ads,
/// no location, no prayer data): the times are sample values.
class SkinHomePreview extends StatelessWidget {
  const SkinHomePreview({super.key, required this.skin});

  final AppSkin skin;

  static const Size size = Size(390, 780);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SizedBox.fromSize(
      size: size,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Decoded at preview size, not the artwork's full size.
          SkinBackdropView(
            skin: skin,
            cacheWidth: (size.width * MediaQuery.devicePixelRatioOf(context))
                .round(),
          ),
          // Cut at the bottom edge like a screen that scrolls on.
          SingleChildScrollView(
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 44, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _header(),
                const SizedBox(height: 12),
                _date(l10n),
                const SizedBox(height: 14),
                _prayerCard(l10n),
                const SizedBox(height: 12),
                _prayedToday(l10n),
                const SizedBox(height: 18),
                Text(
                  l10n.dailyToolkit,
                  style: TextStyle(
                    color: skin.text,
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                _toolkit(l10n),
                const SizedBox(height: 18),
                Text(
                  l10n.shortcutsNow,
                  style: TextStyle(
                    color: skin.text,
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _shortcut(Icons.wb_twilight_rounded, l10n.azkarEvening),
                    const SizedBox(width: 10),
                    _shortcut(
                      Icons.auto_stories_rounded,
                      l10n.shortcutStartKhatm,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  BoxDecoration _cardBox({double radius = 22, double alpha = .86}) =>
      BoxDecoration(
        color: skin.card.withValues(alpha: alpha),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: skin.accent.withValues(alpha: .2)),
      );

  Widget _header() {
    Widget circle(IconData icon, {bool ring = false, bool gold = false}) =>
        Container(
          width: 46,
          height: 46,
          margin: const EdgeInsets.only(left: 8),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: gold
                ? const Color(0xFFECC96B)
                : skin.primaryDeep.withValues(alpha: .8),
            border: ring ? Border.all(color: skin.accent, width: 1.5) : null,
          ),
          child: AppIcon(
            icon,
            color: gold
                ? const Color(0xFF04140F)
                : ring
                ? skin.accent
                : skin.text,
            size: 22,
          ),
        );
    return Container(
      height: 66,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: _cardBox(radius: 24, alpha: .6),
      child: Row(
        children: [
          AppIcon(Icons.location_on_rounded, color: skin.accent, size: 24),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Makkah',
                  style: TextStyle(
                    color: skin.ink,
                    fontSize: 18,
                    height: 1.25,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  'Saudi Arabia',
                  style: TextStyle(color: skin.secondaryText, fontSize: 12.5),
                ),
              ],
            ),
          ),
          circle(Icons.settings_rounded),
          circle(Icons.palette_rounded, ring: true),
          circle(Icons.workspace_premium_rounded, gold: true),
        ],
      ),
    );
  }

  Widget _date(AppLocalizations l10n) => Row(
    children: [
      AppIcon(Icons.calendar_today_rounded, color: skin.accent, size: 16),
      const SizedBox(width: 8),
      Expanded(
        child: Text(
          toBeginningOfSentenceCase(
            DateFormat.MMMMEEEEd(l10n.localeName).format(DateTime.now()),
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: skin.text,
            fontSize: 14.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    ],
  );

  Widget _prayerCard(AppLocalizations l10n) {
    final names = [l10n.fajr, l10n.dhuhr, l10n.asr, l10n.maghrib, l10n.isha];
    const times = ['04:45', '11:47', '15:04', '17:31', '18:42'];
    const next = 3;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        image: DecorationImage(
          image: ResizeImage(AssetImage(skin.homeCardAsset), width: 900),
          fit: BoxFit.cover,
        ),
        boxShadow: [
          BoxShadow(
            color: skin.primary.withValues(alpha: .3),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: .14),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              l10n.upcomingPrayer(names[next].toUpperCase()),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                '00:54:25',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 46,
                  fontWeight: FontWeight.w500,
                  height: 1,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                l10n.left,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: .7),
                  fontSize: 15,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              for (var i = 0; i < 5; i++)
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        names[i],
                        maxLines: 1,
                        style: TextStyle(
                          color: i == next ? skin.accent : Colors.white70,
                          fontSize: 11,
                        ),
                      ),
                      Text(
                        times[i],
                        style: TextStyle(
                          color: i == next ? skin.accent : Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: i == 0
                              ? skin.accent
                              : i == next
                              ? Colors.black87
                              : Colors.transparent,
                          border: Border.all(
                            color: i <= next ? skin.accent : Colors.white54,
                            width: i == next ? 3 : 1.5,
                          ),
                        ),
                        child: i > 0 && i < next || i == 0
                            ? AppIcon(
                                Icons.check_rounded,
                                size: 13,
                                color: i == 0 ? Colors.black87 : Colors.white70,
                              )
                            : null,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _shortcut(IconData icon, String label) => Expanded(
    child: Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: _cardBox(radius: 18),
      child: Row(
        children: [
          AppIcon(icon, color: skin.accent, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: skin.text,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _prayedToday(AppLocalizations l10n) => Container(
    padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
    decoration: _cardBox(radius: 18),
    child: Row(
      children: [
        AppIcon(Icons.fact_check_rounded, color: skin.accent, size: 22),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.prayedToday(1),
                style: TextStyle(
                  color: skin.text,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 7),
              Row(
                children: [
                  for (var i = 0; i < 5; i++) ...[
                    if (i > 0) const SizedBox(width: 4),
                    Expanded(
                      child: Container(
                        height: 4,
                        decoration: BoxDecoration(
                          color: i == 0
                              ? skin.accent
                              : skin.secondaryText.withValues(alpha: .3),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
        AppIcon(Icons.chevron_right_rounded, color: skin.text),
      ],
    ),
  );

  Widget _toolkit(AppLocalizations l10n) {
    final tools = <(String, AppGlyph)>[
      (l10n.qibla, AppGlyph.qibla),
      (l10n.namesOfAllah, AppGlyph.names),
      (l10n.quran, AppGlyph.quran),
      (l10n.islamicCalendar, AppGlyph.calendar),
      (l10n.tasbih, AppGlyph.tasbih),
      (l10n.holyMessage, AppGlyph.message),
    ];
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: _cardBox(radius: 24, alpha: .6),
      child: GridView.count(
        crossAxisCount: 3,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 1.15,
        children: [
          for (final (label, glyph) in tools)
            Container(
              padding: const EdgeInsets.fromLTRB(4, 10, 4, 6),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: .06),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: skin.accent.withValues(alpha: .22)),
              ),
              child: Column(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: skin.accent.withValues(alpha: .16),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: GlyphIcon(glyph, color: skin.accent, size: 23),
                  ),
                  const Spacer(),
                  Text(
                    label,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: skin.text,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      height: 1.15,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
