import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/widgets/art_card.dart';
import '../../../language/generated/app_localizations.dart';

/// One remembrance from Hisn al-Muslim: Arabic text, how many times to say
/// it, its hadith source and translations (Muslim Data, Apache 2.0).
class Zikr {
  const Zikr({
    required this.text,
    required this.count,
    required this.source,
    this.translations = const {},
    this.transliteration = '',
  });

  final String text;
  final int count;
  final String source;

  /// Latin reading of [text] (the Quranic duas have one).
  final String transliteration;

  /// Language code ("en", "fa", "ru") to translation.
  final Map<String, String> translations;

  /// The translation in [languageCode], else English, else empty.
  String translationFor(String languageCode) {
    final own = translations[languageCode.split(RegExp('[-_]')).first];
    if (own != null && own.isNotEmpty) return own;
    return translations['en'] ?? '';
  }

  factory Zikr.fromJson(Map<String, dynamic> json) => Zikr(
    text: json['text'] as String,
    count: (json['count'] as num?)?.toInt().clamp(1, 1000) ?? 1,
    source: json['source'] as String? ?? '',
    transliteration: json['translit'] as String? ?? '',
    translations: {
      for (final e in ((json['tr'] as Map?) ?? const {}).entries)
        e.key as String: e.value as String,
    },
  );
}

class AzkarCategory {
  const AzkarCategory({required this.key, required this.items});

  final String key;
  final List<Zikr> items;

  /// Duas from the Quran by theme (keys starting with "q"), listed in their
  /// own section after Hisn al-Muslim.
  bool get isQuranDua =>
      key.length > 1 && key.startsWith('q') && key[1] == key[1].toUpperCase();

  /// Its illustration; null for a category without one.
  CardArt? get art => isQuranDua
      ? CardArt.values.asNameMap()['quran${key.substring(1)}']
      : CardArt.values.asNameMap()[key];

  String title(AppLocalizations l10n) {
    switch (key) {
      case 'morning':
        return l10n.azkarCatMorning;
      case 'evening':
        return l10n.azkarCatEvening;
      case 'afterPrayer':
        return l10n.azkarCatAfterPrayer;
      case 'sleep':
        return l10n.azkarCatSleep;
      case 'waking':
        return l10n.azkarCatWaking;
      case 'adhan':
        return l10n.azkarCatAdhan;
      case 'wudu':
        return l10n.azkarCatWudu;
      case 'mosque':
        return l10n.azkarCatMosque;
      case 'home':
        return l10n.azkarCatHome;
      case 'food':
        return l10n.azkarCatFood;
      case 'travel':
        return l10n.azkarCatTravel;
      case 'distress':
        return l10n.azkarCatDistress;
      case 'forgiveness':
        return l10n.azkarCatForgiveness;
      case 'praise':
        return l10n.azkarCatPraise;
      case 'iftar':
        return l10n.azkarCatIftar;
      case 'qForgiveness':
        return l10n.azkarCatQForgiveness;
      case 'qRepentance':
        return l10n.azkarCatQRepentance;
      case 'qMercy':
        return l10n.azkarCatQMercy;
      case 'qReverence':
        return l10n.azkarCatQReverence;
      case 'qFamily':
        return l10n.azkarCatQFamily;
      case 'qParents':
        return l10n.azkarCatQParents;
      case 'qPatience':
        return l10n.azkarCatQPatience;
      case 'qJustice':
        return l10n.azkarCatQJustice;
      case 'qRizq':
        return l10n.azkarCatQRizq;
      case 'qKnowledge':
        return l10n.azkarCatQKnowledge;
      case 'qDaily':
        return l10n.azkarCatQDaily;
    }
    return key;
  }

  IconData get icon {
    switch (key) {
      case 'morning':
        return Icons.wb_sunny_rounded;
      case 'evening':
        return Icons.nights_stay_rounded;
      case 'afterPrayer':
        return Icons.mosque_rounded;
      case 'sleep':
        return Icons.bedtime_rounded;
      case 'waking':
        return Icons.alarm_on_rounded;
      case 'adhan':
        return Icons.campaign_rounded;
      case 'wudu':
        return Icons.water_drop_rounded;
      case 'mosque':
        return Icons.account_balance_rounded;
      case 'home':
        return Icons.home_rounded;
      case 'food':
        return Icons.restaurant_rounded;
      case 'travel':
        return Icons.flight_takeoff_rounded;
      case 'distress':
        return Icons.healing_rounded;
      case 'forgiveness':
        return Icons.favorite_rounded;
      case 'praise':
        return Icons.auto_awesome_rounded;
      case 'iftar':
        return Icons.restaurant_menu_rounded;
      case 'qForgiveness':
        return Icons.volunteer_activism_rounded;
      case 'qRepentance':
        return Icons.replay_rounded;
      case 'qMercy':
        return Icons.favorite_border_rounded;
      case 'qReverence':
        return Icons.light_mode_rounded;
      case 'qFamily':
        return Icons.family_restroom_rounded;
      case 'qParents':
        return Icons.elderly_rounded;
      case 'qPatience':
        return Icons.spa_rounded;
      case 'qJustice':
        return Icons.balance_rounded;
      case 'qRizq':
        return Icons.eco_rounded;
      case 'qKnowledge':
        return Icons.school_rounded;
      case 'qDaily':
        return Icons.today_rounded;
    }
    return Icons.menu_book_rounded;
  }
}

class AzkarRepository {
  AzkarRepository._();

  static final AzkarRepository instance = AzkarRepository._();

  static const assetPath = 'assets/json/azkar.json';

  Future<List<AzkarCategory>>? _loading;

  Future<List<AzkarCategory>> load() => _loading ??= _read();

  Future<List<AzkarCategory>> _read() async {
    final raw = await rootBundle.loadString(assetPath);
    return parse(raw);
  }

  @visibleForTesting
  static List<AzkarCategory> parse(String raw) {
    final list = jsonDecode(raw) as List<dynamic>;
    return [
      for (final c in list.cast<Map<String, dynamic>>())
        AzkarCategory(
          key: c['key'] as String,
          items: [
            for (final z in (c['items'] as List).cast<Map<String, dynamic>>())
              Zikr.fromJson(z),
          ],
        ),
    ];
  }
}
