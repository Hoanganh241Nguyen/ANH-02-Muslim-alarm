import 'package:hive_flutter/hive_flutter.dart';

import '../../features/home/domain/entities/alert_time.dart';
import '../../features/onboarding/presentation/pages/onboarding_gate.dart';

/// The picture behind the full-screen adhan alarm, chosen in Settings.
class AdhanBackground {
  AdhanBackground._();

  static const key = 'adhan_background';

  /// Mosques at sunset: the alarm's own picture until another is chosen.
  static const defaultAsset = 'assets/images/img_background_noti.webp';

  static const options = <String>[
    'assets/images/img_background_noti.webp',
    // Photographs, public domain or CC0 (docs/prayer_alert.md).
    'assets/images/adhan/kaaba_night.webp',
    'assets/images/adhan/medina_dome.webp',
    'assets/images/adhan/dome_of_the_rock.webp',
    'assets/images/adhan/istanbul_sunset.webp',
    'assets/images/adhan/nukus_river.webp',
    'assets/images/adhan/merzouga_dune.webp',
    'assets/images/adhan/suleymaniye_dusk.webp',
    'assets/images/adhan/paris_minaret.webp',
    'assets/images/adhan/putra_rose.webp',
    'assets/images/adhan/brunei_night.webp',
    'assets/images/adhan/samarkand_night.webp',
    'assets/images/adhan/alhambra_court.webp',
    'assets/images/adhan/isfahan_shah.webp',
    'assets/images/adhan/sahara_camels.webp',
    'assets/images/adhan/muscat_dusk.webp',
    'assets/images/adhan/samarkand_sherdor.webp',
    'assets/images/adhan/delhi_iftar.webp',
    'assets/images/adhan/bukhara_kalan.webp',
  ];

  /// The theme pictures offered here before, and the photograph that took the
  /// place of each: a saved choice, a purchase or a trial moves over.
  static const _replaced = <String, String>{
    'assets/images/skins/bg_medina.webp':
        'assets/images/adhan/dome_of_the_rock.webp',
    'assets/images/skins/bg_andalus.webp':
        'assets/images/adhan/alhambra_court.webp',
    'assets/images/skins/bg_isfahan.webp':
        'assets/images/adhan/isfahan_shah.webp',
    'assets/images/skins/bg_desert.webp':
        'assets/images/adhan/sahara_camels.webp',
    'assets/images/skins/bg_amethyst.webp':
        'assets/images/adhan/muscat_dusk.webp',
    'assets/images/skins/bg_ramadan.webp':
        'assets/images/adhan/delhi_iftar.webp',
    'assets/images/skins/bg_onyx_gold.webp':
        'assets/images/adhan/bukhara_kalan.webp',
  };

  /// [asset] as saved by any version, under today's name.
  static String renamed(String asset) => _replaced[asset] ?? asset;

  static final _replacedTrials = {
    for (final e in _replaced.entries) trialKey(e.key): trialKey(e.value),
  };

  /// [key] as saved by any version, under today's name.
  static String renamedTrial(String key) => _replacedTrials[key] ?? key;

  /// Free pictures; the rest open with a rewarded ad (a trial), points
  /// (for good) or Premium, like the other theme items.
  static const free = <String>{
    'assets/images/img_background_noti.webp',
    'assets/images/adhan/dome_of_the_rock.webp',
    'assets/images/adhan/kaaba_night.webp',
    'assets/images/adhan/medina_dome.webp',
    'assets/images/adhan/istanbul_sunset.webp',
    'assets/images/adhan/nukus_river.webp',
  };

  /// Level shown on a locked picture and the points that open it for good.
  static const locked = <String, ({int tier, int points})>{
    'assets/images/adhan/alhambra_court.webp': (tier: 1, points: 300),
    'assets/images/adhan/isfahan_shah.webp': (tier: 1, points: 300),
    'assets/images/adhan/sahara_camels.webp': (tier: 2, points: 400),
    'assets/images/adhan/muscat_dusk.webp': (tier: 2, points: 400),
    'assets/images/adhan/delhi_iftar.webp': (tier: 3, points: 500),
    'assets/images/adhan/bukhara_kalan.webp': (tier: 3, points: 600),
    'assets/images/adhan/samarkand_sherdor.webp': (tier: 2, points: 400),
    'assets/images/adhan/merzouga_dune.webp': (tier: 1, points: 300),
    'assets/images/adhan/suleymaniye_dusk.webp': (tier: 1, points: 300),
    'assets/images/adhan/paris_minaret.webp': (tier: 2, points: 400),
    'assets/images/adhan/putra_rose.webp': (tier: 2, points: 400),
    'assets/images/adhan/brunei_night.webp': (tier: 3, points: 500),
    'assets/images/adhan/samarkand_night.webp': (tier: 3, points: 500),
  };

  /// Trial key in SkinController (shared with skins, beads, compasses).
  static String trialKey(String asset) =>
      'adhan_${asset.split('/').last.split('.').first}';

  /// Set by SkinController once loaded: whether a picture is open (free,
  /// owned, Premium or on a trial). Until then every saved choice stands.
  static bool Function(String asset)? unlockCheck;

  /// Called after a picture was picked: the chime's notification shows it too,
  /// from what the app last handed to Android.
  static void Function()? onChanged;

  static bool isUnlocked(String asset) =>
      free.contains(asset) || (unlockCheck?.call(asset) ?? true);

  /// Where [prayer]'s own picture is kept ("Fajr" and "fajr" are the same).
  static String keyFor(String prayer) => '${key}_${prayer.toLowerCase()}';

  /// The picture for [prayer]: its own, else the one for every prayer, else
  /// the default (also when the box is not open yet: the alarm can start
  /// before the app finished loading).
  static String current([String? prayer]) {
    try {
      if (Hive.isBoxOpen(OnboardingGate.boxName)) {
        final box = Hive.box(OnboardingGate.boxName);
        for (final k in [if (prayer != null) keyFor(prayer), key]) {
          final saved = box.get(k);
          if (saved is! String) continue;
          final v = renamed(saved);
          if (options.contains(v) && isUnlocked(v)) return v;
        }
      }
    } catch (_) {}
    return defaultAsset;
  }

  /// Picks [asset] for [prayer] only, or (Themes page) for every prayer,
  /// which also drops the prayers' own pictures.
  static Future<void> select(String asset, {String? prayer}) async {
    final box = await Hive.openBox(OnboardingGate.boxName);
    if (prayer != null) {
      await box.put(keyFor(prayer), asset);
    } else {
      await box.put(key, asset);
      await box.deleteAll([for (final t in AlertTime.values) keyFor(t.name)]);
    }
    onChanged?.call();
  }
}
