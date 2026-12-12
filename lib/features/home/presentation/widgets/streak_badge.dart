import 'package:flutter/material.dart';

import '../../../../core/widgets/art_card.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../../core/widgets/app_glyphs.dart';
import '../../../../core/widgets/app_icon.dart';

/// The prayer streak (days in a row with all five prayers marked), on the
/// "prayed today" card: a lit flame once there is one, a quiet one before.
class StreakBadge extends StatelessWidget {
  const StreakBadge(this.days, {super.key});

  final int days;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lit = days > 0;
    final color = lit ? const Color(0xFF3A1D00) : OnArt.caption;
    return Semantics(
      label: l10n.streakDays(days),
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: lit
              ? const LinearGradient(
                  colors: [Color(0xFFFFD98A), Color(0xFFF5A73B)],
                )
              : null,
          color: lit ? null : const Color(0x73000000),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(7, 3.5, 10, 3.5),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              GlyphIcon(
                lit ? AppGlyph.flameOn : AppGlyph.flame,
                color: lit ? const Color(0xFFC2410C) : color,
                size: 16,
              ),
              const SizedBox(width: 4),
              Text(
                l10n.daysCount(days),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: color,
                  // Not the card's own: the plate is enough.
                  shadows: const [],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
