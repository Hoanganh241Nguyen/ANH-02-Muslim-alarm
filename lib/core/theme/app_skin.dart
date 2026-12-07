import 'package:flutter/material.dart';

/// What is painted behind the pages of a skin.
enum SkinBackdrop {
  /// The original artwork (assets/images/bg_darkmode.webp).
  image,
  dunes,
  stars,
  arches,
  girih,
  arabesque,
  lattice,
  ramadan,
}

/// One app skin. Every skin is a dark skin: the app is dark only.
///
/// The colors replace the dark-mode members of AppColors (darkBackground,
/// darkSurface, darkCard, softGold, emerald...), so screens that read those
/// follow the skin without further changes.
class AppSkin {
  const AppSkin({
    required this.id,
    required this.tier,
    required this.background,
    required this.gradientTop,
    required this.surface,
    required this.card,
    required this.accent,
    required this.text,
    required this.secondaryText,
    required this.ink,
    required this.primary,
    required this.primaryDeep,
    required this.backdrop,
    this.hasanatRequired = 0,
    this.adUnlockable = false,
    this.premiumOnly = false,
    this.pointsCost = 0,
    this.followsPrayerTimes = false,
  });

  final String id;

  /// 1 = default, higher = more elaborate.
  final int tier;
  final Color background;
  final Color gradientTop;
  final Color surface;
  final Color card;

  /// Highlight color (gold in the default skin).
  final Color accent;
  final Color text;
  final Color secondaryText;

  /// Warm text tone used for headings and the Tasbih counter.
  final Color ink;

  /// Saturated brand color (emerald in the default skin), used for buttons,
  /// toggles and the Material color scheme.
  final Color primary;
  final Color primaryDeep;
  final SkinBackdrop backdrop;

  /// Non-zero marks a locked skin (it used to be the Hasanat goal; skins
  /// now open only with a rewarded-ad trial or Premium).
  final int hasanatRequired;

  /// Whether one rewarded ad unlocks it.
  final bool adUnlockable;

  /// Only Premium unlocks it.
  final bool premiumOnly;

  /// Points (earned with daily tasks) that open it for good; 0 = it cannot
  /// be bought with points.
  final int pointsCost;

  /// A skin that changes with the five prayers of the day (dawn, day,
  /// afternoon, dusk, night), like Athan Pro's prayer-time wallpapers. Its
  /// own colors only show in its preview; SkinController paints the skin of
  /// the current prayer period.
  final bool followsPrayerTimes;

  bool get isFree => hasanatRequired == 0 && !premiumOnly && !adUnlockable;

  bool get isDefault => backdrop == SkinBackdrop.image;

  /// Art behind the next-prayer card on Home.
  String get homeCardAsset => isDefault
      ? 'assets/images/img_home_widget.webp'
      : 'assets/images/skins/card_home_$id.webp';

  /// Full-screen art on the splash screen. The splash reads the skin saved
  /// last time, so a changed skin shows from the next launch on.
  String get splashAsset => isDefault
      ? 'assets/images/img_splash_background.webp'
      : 'assets/images/skins/splash_$id.webp';

  /// Art behind the continue-reading card on the Quran screen.
  String get quranCardAsset => isDefault
      ? 'assets/images/img_quran_widget.webp'
      : 'assets/images/skins/card_quran_$id.webp';
}

class AppSkins {
  AppSkins._();

  static const String defaultId = 'emerald';

  static const AppSkin emerald = AppSkin(
    id: defaultId,
    tier: 1,
    background: Color(0xFF031F1C),
    gradientTop: Color(0xFF0E4A40),
    surface: Color(0xFF0B332E),
    card: Color(0xFF0F3F38),
    accent: Color(0xFFECC96B),
    text: Color(0xFFF6FBF8),
    secondaryText: Color(0xFFC9D9D3),
    ink: Color(0xFFF5F2DC),
    primary: Color(0xFF0F6B5A),
    primaryDeep: Color(0xFF0B5146),
    backdrop: SkinBackdrop.image,
  );

  static const List<AppSkin> all = [
    emerald,
    AppSkin(
      id: 'desert',
      tier: 2,
      background: Color(0xFF1A100B),
      gradientTop: Color(0xFF3A2116),
      surface: Color(0xFF2A1A12),
      card: Color(0xFF352218),
      accent: Color(0xFFF2A65A),
      text: Color(0xFFFFF4EA),
      secondaryText: Color(0xFFE3CDBB),
      ink: Color(0xFFFCEBD8),
      primary: Color(0xFF9A5428),
      primaryDeep: Color(0xFF6E3A1B),
      backdrop: SkinBackdrop.dunes,
      hasanatRequired: 1000,
      adUnlockable: true,
      pointsCost: 150,
    ),
    AppSkin(
      id: 'medina',
      tier: 3,
      background: Color(0xFF070C22),
      gradientTop: Color(0xFF16204F),
      surface: Color(0xFF0F173A),
      card: Color(0xFF16204A),
      accent: Color(0xFFE6C877),
      text: Color(0xFFEEF2FF),
      secondaryText: Color(0xFFC3CAE6),
      ink: Color(0xFFF3EEDB),
      primary: Color(0xFF2E3F8F),
      primaryDeep: Color(0xFF1F2C68),
      backdrop: SkinBackdrop.stars,
      hasanatRequired: 3000,
      adUnlockable: true,
      pointsCost: 250,
    ),
    AppSkin(
      id: 'andalus',
      tier: 4,
      background: Color(0xFF1C060C),
      gradientTop: Color(0xFF44111F),
      surface: Color(0xFF2B0D16),
      card: Color(0xFF3A1420),
      accent: Color(0xFFE8B86D),
      text: Color(0xFFFFF1F1),
      secondaryText: Color(0xFFE6C6CB),
      ink: Color(0xFFFBE9DC),
      primary: Color(0xFF8E2338),
      primaryDeep: Color(0xFF661828),
      backdrop: SkinBackdrop.arches,
      hasanatRequired: 7000,
      adUnlockable: true,
      pointsCost: 350,
    ),
    AppSkin(
      id: 'isfahan',
      tier: 5,
      background: Color(0xFF03222A),
      gradientTop: Color(0xFF0A4250),
      surface: Color(0xFF08323C),
      card: Color(0xFF0C3E4A),
      accent: Color(0xFF6ED9D1),
      text: Color(0xFFE9FCFB),
      secondaryText: Color(0xFFBFE3E1),
      ink: Color(0xFFE6F8F2),
      primary: Color(0xFF0F7F86),
      primaryDeep: Color(0xFF0A5C61),
      backdrop: SkinBackdrop.girih,
      hasanatRequired: 15000,
      adUnlockable: true,
      pointsCost: 450,
    ),
    AppSkin(
      id: 'amethyst',
      tier: 6,
      background: Color(0xFF12081F),
      gradientTop: Color(0xFF3B2063),
      surface: Color(0xFF1D1033),
      card: Color(0xFF281746),
      accent: Color(0xFFD9B8FF),
      text: Color(0xFFF6EEFF),
      secondaryText: Color(0xFFD2C3E6),
      ink: Color(0xFFF4EAFF),
      primary: Color(0xFF6B3FA8),
      primaryDeep: Color(0xFF4D2C7C),
      backdrop: SkinBackdrop.arabesque,
      hasanatRequired: 30000,
      adUnlockable: true,
      pointsCost: 600,
    ),
    AppSkin(
      id: 'onyx_gold',
      tier: 7,
      background: Color(0xFF070605),
      gradientTop: Color(0xFF1A160D),
      surface: Color(0xFF14110B),
      card: Color(0xFF1C1810),
      accent: Color(0xFFD4AF37),
      text: Color(0xFFFAF3DF),
      secondaryText: Color(0xFFD8CCAA),
      ink: Color(0xFFF7EBC8),
      primary: Color(0xFF8C6D1F),
      primaryDeep: Color(0xFF5E4914),
      backdrop: SkinBackdrop.lattice,
      hasanatRequired: 60000,
      pointsCost: 800,
    ),
    AppSkin(
      id: 'ramadan',
      tier: 8,
      background: Color(0xFF050B1C),
      gradientTop: Color(0xFF0B1A3E),
      surface: Color(0xFF0C1630),
      card: Color(0xFF101C40),
      accent: Color(0xFFF4D27A),
      text: Color(0xFFFFF8E6),
      secondaryText: Color(0xFFD6D2BE),
      ink: Color(0xFFFFF1CF),
      primary: Color(0xFF1E3A8A),
      primaryDeep: Color(0xFF162B66),
      backdrop: SkinBackdrop.ramadan,
      premiumOnly: true,
    ),
    AppSkin(
      id: prayerTimeId,
      tier: 9,
      background: Color(0xFF070C22),
      gradientTop: Color(0xFF3B2063),
      surface: Color(0xFF0F173A),
      card: Color(0xFF16204A),
      accent: Color(0xFFF2A65A),
      text: Color(0xFFEEF2FF),
      secondaryText: Color(0xFFC3CAE6),
      ink: Color(0xFFF3EEDB),
      primary: Color(0xFF2E3F8F),
      primaryDeep: Color(0xFF1F2C68),
      backdrop: SkinBackdrop.stars,
      adUnlockable: true,
      pointsCost: 1200,
      followsPrayerTimes: true,
    ),
  ];

  static const String prayerTimeId = 'prayer_time';

  /// The skin painted in each prayer period by the prayer-time skin:
  /// Fajr to Dhuhr dawn, Dhuhr to Asr day, Asr to Maghrib golden afternoon,
  /// Maghrib to Isha dusk, Isha to Fajr night.
  static const Map<int, String> prayerPeriodSkins = {
    0: 'amethyst',
    1: 'isfahan',
    2: 'desert',
    3: 'andalus',
    4: 'medina',
  };

  static AppSkin byId(String? id) =>
      all.firstWhere((skin) => skin.id == id, orElse: () => emerald);
}
