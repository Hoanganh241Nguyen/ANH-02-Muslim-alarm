import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/widgets/app_glyphs.dart';
import 'package:h01_muslim_alarm/core/widgets/app_icon.dart';

void main() {
  testWidgets('every glyph paints at every weight', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Wrap(
          children: [
            for (final glyph in AppGlyph.values)
              for (final size in const [16.0, 21.0, 40.0])
                GlyphIcon(
                  glyph,
                  size: size,
                  color: Colors.teal.withValues(alpha: size == 21 ? .5 : 1),
                  shadows: const [Shadow(blurRadius: 4)],
                ),
          ],
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(glyphPaths.keys.toSet(), AppGlyph.values.toSet());
  });

  testWidgets('AppIcon follows the icon theme, and falls back to the '
      'Material icon', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Center(
          child: IconTheme(
            data: IconThemeData(size: 30, color: Color(0xFFFF0000)),
            child: Row(
              children: [
                AppIcon(Icons.search_rounded, semanticLabel: 'Search'),
                AppIcon(Icons.close_rounded),
                AppIcon(Icons.lock_rounded, size: 10),
              ],
            ),
          ),
        ),
      ),
    );
    // Close has no glyph of its own; the lock is too small for one.
    final glyph = tester.widget<GlyphIcon>(find.byType(GlyphIcon));
    expect(glyph.glyph, AppGlyph.search);
    expect(glyph.size, 30);
    expect(glyph.color, const Color(0xFFFF0000));
    expect(find.byIcon(Icons.search_rounded), findsOneWidget);
    expect(find.bySemanticsLabel('Search'), findsOneWidget);
  });
}
