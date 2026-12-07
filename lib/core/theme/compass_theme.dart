import 'package:flutter/material.dart';

import 'app_skin.dart';

/// Metal used for the needle, hub and cardinal badges.
class CompassMetal {
  const CompassMetal(this.light, this.mid, this.dark);

  final Color light;
  final Color mid;
  final Color dark;

  static const gold = CompassMetal(
    Color(0xFFFFF6D8),
    Color(0xFFE4C063),
    Color(0xFF6B4E0C),
  );
  static const copper = CompassMetal(
    Color(0xFFFFE2C8),
    Color(0xFFE09A62),
    Color(0xFF5C2A12),
  );
  static const roseGold = CompassMetal(
    Color(0xFFFFEDE2),
    Color(0xFFE8B094),
    Color(0xFF6E3B2A),
  );
  static const platinum = CompassMetal(
    Color(0xFFFFFFFF),
    Color(0xFFD4CCE2),
    Color(0xFF4E4560),
  );
}

/// Live effects painted over a compass by code (only the standalone
/// compasses in [CompassSkins] use them).
enum CompassEffect {
  /// A band of light sweeping round the bezel.
  sweep,

  /// A pulsing halo round the compass while it points at the Qibla.
  alignGlow,

  /// A thin engraved ring turning slowly the other way, like an astrolabe.
  astrolabe,

  /// Stars twinkling on the dial.
  stars,
}

/// Look of the Qibla compass for one app skin, or of one standalone
/// compass (see [CompassSkins]).
///
/// The bezel and the dial are artwork (assets/images/qibla, made with Figma
/// AI): `<art>_ring.webp` stays still, `<art>_dial.webp` turns with the
/// heading. The needle, hub and cardinal letters are painted on top in the
/// skin's metal.
class CompassTheme {
  const CompassTheme({
    required this.id,
    required this.dialScale,
    required this.metal,
    required this.north,
    required this.hubCore,
    this.darkDial = false,
    this.art,
    this.effects = const {},
    this.glow = const Color(0xFFFFE08A),
  });

  final String id;

  /// Dial diameter as a share of the bezel's, so it just covers the
  /// bezel's opening.
  final double dialScale;
  final CompassMetal metal;

  /// Badge color of the "N" letter.
  final Color north;
  final Color hubCore;

  /// A dark face needs a softer glass sheen.
  final bool darkDial;

  /// Artwork path without the `_ring.webp` / `_dial.webp` suffix; defaults
  /// to `assets/images/qibla/<id>`.
  final String? art;

  final Set<CompassEffect> effects;

  /// Color of the light effects (sweep, halo, stars).
  final Color glow;

  String get _art => art ?? 'assets/images/qibla/$id';
  String get ringAsset => '${_art}_ring.webp';
  String get dialAsset => '${_art}_dial.webp';

  static CompassTheme of(AppSkin skin) => switch (skin.id) {
    'desert' => desert,
    'medina' => medina,
    'andalus' => andalus,
    'isfahan' => isfahan,
    'amethyst' => amethyst,
    'onyx_gold' => onyxGold,
    'ramadan' => ramadan,
    _ => emerald,
  };

  static const all = [
    emerald,
    desert,
    medina,
    andalus,
    isfahan,
    amethyst,
    onyxGold,
    ramadan,
  ];

  static const emerald = CompassTheme(
    id: 'emerald',
    dialScale: .676,
    metal: CompassMetal.gold,
    north: Color(0xFF0F8A6E),
    hubCore: Color(0xFF064E3B),
  );
  static const desert = CompassTheme(
    id: 'desert',
    dialScale: .62,
    metal: CompassMetal.copper,
    north: Color(0xFFB0602C),
    hubCore: Color(0xFF6E3A1B),
  );
  static const medina = CompassTheme(
    id: 'medina',
    dialScale: .659,
    metal: CompassMetal.gold,
    north: Color(0xFF2E3F8F),
    hubCore: Color(0xFF1F2C68),
    darkDial: true,
  );
  static const andalus = CompassTheme(
    id: 'andalus',
    dialScale: .643,
    metal: CompassMetal.roseGold,
    north: Color(0xFF8E2338),
    hubCore: Color(0xFF661828),
  );
  static const isfahan = CompassTheme(
    id: 'isfahan',
    dialScale: .626,
    metal: CompassMetal.gold,
    north: Color(0xFF1C5FA8),
    hubCore: Color(0xFF0D2F66),
  );
  static const amethyst = CompassTheme(
    id: 'amethyst',
    dialScale: .601,
    metal: CompassMetal.platinum,
    north: Color(0xFF6B3FA8),
    hubCore: Color(0xFF4D2C7C),
  );
  static const onyxGold = CompassTheme(
    id: 'onyx_gold',
    dialScale: .743,
    metal: CompassMetal.gold,
    north: Color(0xFF1C1810),
    hubCore: Color(0xFF070605),
    darkDial: true,
  );
  static const ramadan = CompassTheme(
    id: 'ramadan',
    dialScale: .659,
    metal: CompassMetal.gold,
    north: Color(0xFF1E3A8A),
    hubCore: Color(0xFF162B66),
    darkDial: true,
  );
}

/// A compass bought on its own (Skins page, "Compass" tab). Once picked it
/// replaces the compass that follows the app skin; "Match theme" goes back.
class CompassSkin {
  const CompassSkin({
    required this.theme,
    required this.tier,
    required this.pointsCost,
  });

  final CompassTheme theme;

  /// Shown as "Lv n" on its card.
  final int tier;

  /// Points that open it for good; a rewarded ad opens it for
  /// SkinController.trialDuration, Premium opens all of them.
  final int pointsCost;

  String get id => theme.id;

  /// Trial key in SkinController (shared with skins and beads).
  String get trialKey => 'compass_$id';
}

/// Standalone compasses, richer than the ones that follow the app skins:
/// 1080 px artwork plus live effects.
///
/// TODO(art): the artwork is made with Figma AI after its credits reset
/// (2027-01-01). Until then each one borrows a skin's artwork through
/// `art`, and the Remote Config switch `compass_skins_on_off` keeps the tab
/// hidden in release builds. With the art in place, drop `art` (files go to
/// `assets/images/qibla/<id>_ring.webp` and `<id>_dial.webp`) and set
/// `dialScale` to the new bezel opening.
abstract final class CompassSkins {
  static const crystalEmerald = CompassSkin(
    tier: 1,
    pointsCost: 500,
    theme: CompassTheme(
      id: 'crystal_emerald',
      art: 'assets/images/qibla/emerald',
      dialScale: .676,
      metal: CompassMetal.platinum,
      north: Color(0xFF0F8A6E),
      hubCore: Color(0xFF064E3B),
      effects: {CompassEffect.sweep, CompassEffect.alignGlow},
      glow: Color(0xFFB8FFE4),
    ),
  );
  static const brassFiligree = CompassSkin(
    tier: 2,
    pointsCost: 700,
    theme: CompassTheme(
      id: 'brass_filigree',
      art: 'assets/images/qibla/desert',
      dialScale: .62,
      metal: CompassMetal.gold,
      north: Color(0xFF8A5A1C),
      hubCore: Color(0xFF4E3410),
      effects: {CompassEffect.sweep, CompassEffect.astrolabe},
      glow: Color(0xFFFFD98A),
    ),
  );
  static const malachite = CompassSkin(
    tier: 3,
    pointsCost: 900,
    theme: CompassTheme(
      id: 'malachite',
      art: 'assets/images/qibla/isfahan',
      dialScale: .626,
      metal: CompassMetal.gold,
      north: Color(0xFF0B6B4A),
      hubCore: Color(0xFF053A28),
      effects: {CompassEffect.sweep, CompassEffect.alignGlow},
      glow: Color(0xFFFFE6A0),
    ),
  );
  static const ivoryEbony = CompassSkin(
    tier: 4,
    pointsCost: 1000,
    theme: CompassTheme(
      id: 'ivory_ebony',
      art: 'assets/images/qibla/onyx_gold',
      dialScale: .743,
      metal: CompassMetal.platinum,
      north: Color(0xFF1C1810),
      hubCore: Color(0xFF070605),
      darkDial: true,
      effects: {CompassEffect.sweep, CompassEffect.astrolabe},
      glow: Color(0xFFF4F1EA),
    ),
  );
  static const stainedGlass = CompassSkin(
    tier: 5,
    pointsCost: 1200,
    theme: CompassTheme(
      id: 'stained_glass',
      art: 'assets/images/qibla/andalus',
      dialScale: .643,
      metal: CompassMetal.roseGold,
      north: Color(0xFF8E2338),
      hubCore: Color(0xFF661828),
      effects: {CompassEffect.sweep, CompassEffect.alignGlow},
      glow: Color(0xFFFFC2D6),
    ),
  );
  static const astrolabe = CompassSkin(
    tier: 6,
    pointsCost: 1500,
    theme: CompassTheme(
      id: 'astrolabe',
      art: 'assets/images/qibla/medina',
      dialScale: .659,
      metal: CompassMetal.gold,
      north: Color(0xFF2E3F8F),
      hubCore: Color(0xFF1F2C68),
      darkDial: true,
      effects: {
        CompassEffect.sweep,
        CompassEffect.alignGlow,
        CompassEffect.astrolabe,
        CompassEffect.stars,
      },
      glow: Color(0xFFFFE08A),
    ),
  );

  static const all = [
    crystalEmerald,
    brassFiligree,
    malachite,
    ivoryEbony,
    stainedGlass,
    astrolabe,
  ];

  static CompassSkin? byId(String? id) {
    for (final skin in all) {
      if (skin.id == id) return skin;
    }
    return null;
  }
}
