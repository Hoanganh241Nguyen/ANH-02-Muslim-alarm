import 'package:hive_flutter/hive_flutter.dart';

import '../../features/onboarding/presentation/pages/onboarding_gate.dart';

/// The picture behind the full-screen adhan alarm, chosen in Settings.
class AdhanBackground {
  AdhanBackground._();

  static const key = 'adhan_background';
  static const defaultAsset = 'assets/images/img_background_noti.webp';

  static const options = <String>[
    defaultAsset,
    'assets/images/skins/bg_medina.webp',
    'assets/images/skins/bg_andalus.webp',
    'assets/images/skins/bg_isfahan.webp',
    'assets/images/skins/bg_desert.webp',
    'assets/images/skins/bg_amethyst.webp',
    'assets/images/skins/bg_onyx_gold.webp',
    'assets/images/skins/bg_ramadan.webp',
  ];

  /// The chosen picture; the default when none was chosen or the box is
  /// not open yet (the alarm can start before the app finished loading).
  static String current() {
    try {
      if (Hive.isBoxOpen(OnboardingGate.boxName)) {
        final v = Hive.box(OnboardingGate.boxName).get(key);
        if (v is String && options.contains(v)) return v;
      }
    } catch (_) {}
    return defaultAsset;
  }

  static Future<void> select(String asset) async {
    final box = await Hive.openBox(OnboardingGate.boxName);
    await box.put(key, asset);
  }
}
