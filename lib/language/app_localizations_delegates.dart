import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_custom.dart';
import 'package:intl/date_symbol_data_local.dart' show dateTimeSymbolMap;
import 'package:intl/date_symbols.dart';
import 'package:intl/date_time_patterns.dart';
import 'package:intl/intl.dart';
import 'package:intl/number_symbols_data.dart';

import 'generated/app_localizations.dart';

/// The app's localization delegates.
///
/// The app is translated into languages Flutter has no Material texts for
/// (Hausa, Hawaiian, Kurdish, Maltese...). Without any, every dialog and
/// sheet crashed there in release builds ("Null check operator used on a
/// null value" in showDialog). Those languages now get Flutter's own texts
/// ("Dismiss", "Copy"...) in English; the app's texts stay translated.
const List<LocalizationsDelegate<dynamic>> appLocalizationsDelegates = [
  ...AppLocalizations.localizationsDelegates,
  // After the real ones: Flutter takes the first that supports the language.
  _EnglishMaterialDelegate(),
  _EnglishCupertinoDelegate(),
];

const _english = Locale('en');

class _EnglishMaterialDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const _EnglishMaterialDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<MaterialLocalizations> load(Locale locale) {
    // Loads the date data too.
    final texts = GlobalMaterialLocalizations.delegate.load(_english);
    _useEnglishFormats(locale.languageCode);
    return texts;
  }

  @override
  bool shouldReload(_EnglishMaterialDelegate old) => false;
}

class _EnglishCupertinoDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const _EnglishCupertinoDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      GlobalCupertinoLocalizations.delegate.load(_english);

  @override
  bool shouldReload(_EnglishCupertinoDelegate old) => false;
}

/// intl has no dates or numbers for these languages either, and DateFormat
/// throws ("Invalid locale"): they are written as in English.
void _useEnglishFormats(String language) {
  if (!DateFormat.localeExists(language)) {
    final english = dateTimeSymbolMap()['en'] as DateSymbols;
    initializeDateFormattingCustom(
      locale: language,
      symbols: DateSymbols.deserializeFromMap({
        ...english.serializeToMap(),
        'NAME': language,
      }),
      patterns: dateTimePatternMap()['en']!,
    );
  }
  numberFormatSymbols[language] ??= numberFormatSymbols['en']!;
}
