import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/ads/ad_preloader.dart';
import 'package:h01_muslim_alarm/core/theme/app_skin.dart';

double _contrast(Color a, Color b) {
  final la = a.computeLuminance(), lb = b.computeLuminance();
  final hi = la > lb ? la : lb, lo = la > lb ? lb : la;
  return (hi + .05) / (lo + .05);
}

void main() {
  test('default skin: emerald button, gold button on the dark templates', () {
    final colors = nativeCtaColors(AppSkins.emerald);
    expect(colors['ctaPrimary'], AppSkins.emerald.primary.toARGB32());
    expect(colors['ctaAccent'], AppSkins.emerald.accent.toARGB32());
    // White on emerald, dark text on gold.
    expect(colors['ctaOnPrimary'], Colors.white.toARGB32());
    expect(colors['ctaOnAccent'], AppSkins.emerald.background.toARGB32());
  });

  test('every skin keeps CTA text readable (contrast >= 3:1)', () {
    for (final skin in AppSkins.all) {
      final c = nativeCtaColors(skin);
      for (final (fill, text) in [
        ('ctaPrimary', 'ctaOnPrimary'),
        ('ctaAccent', 'ctaOnAccent'),
      ]) {
        final ratio = _contrast(
          Color(c[fill]! as int),
          Color(c[text]! as int),
        );
        expect(ratio, greaterThanOrEqualTo(3), reason: '${skin.id} $fill');
      }
    }
  });
}
