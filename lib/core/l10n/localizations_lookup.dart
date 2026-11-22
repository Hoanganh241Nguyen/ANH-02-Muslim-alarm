import 'package:flutter/widgets.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../features/onboarding/presentation/pages/onboarding_gate.dart';
import '../../language/generated/app_localizations.dart';

/// Strings in [languageCode] ("vi", "pt_BR"...), falling back to the bare
/// language and then English. For code without a BuildContext.
AppLocalizations localizationsFor(String? languageCode) {
  final parts = (languageCode ?? 'en').split(RegExp('[-_]'));
  try {
    return lookupAppLocalizations(
      Locale(parts.first, parts.length > 1 ? parts[1] : null),
    );
  } on FlutterError {
    try {
      return lookupAppLocalizations(Locale(parts.first));
    } on FlutterError {
      return lookupAppLocalizations(const Locale('en'));
    }
  }
}

/// The language picked in the app, else the phone's.
String appLanguageCode() {
  try {
    if (Hive.isBoxOpen(OnboardingGate.boxName)) {
      final language = Hive.box(OnboardingGate.boxName).get('language');
      if (language is String && language.isNotEmpty) return language;
    }
  } catch (_) {}
  return WidgetsBinding.instance.platformDispatcher.locale.languageCode;
}

/// Strings in the app's language, for code without a BuildContext.
AppLocalizations appLocalizations() => localizationsFor(appLanguageCode());
