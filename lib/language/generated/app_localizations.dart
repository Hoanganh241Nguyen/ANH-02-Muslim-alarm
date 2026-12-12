import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_af.dart';
import 'app_localizations_am.dart';
import 'app_localizations_ar.dart';
import 'app_localizations_az.dart';
import 'app_localizations_be.dart';
import 'app_localizations_bg.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_bs.dart';
import 'app_localizations_ca.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_eo.dart';
import 'app_localizations_es.dart';
import 'app_localizations_et.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_fy.dart';
import 'app_localizations_ga.dart';
import 'app_localizations_gl.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_ha.dart';
import 'app_localizations_haw.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hmn.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_ht.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_hy.dart';
import 'app_localizations_id.dart';
import 'app_localizations_is.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ka.dart';
import 'app_localizations_kk.dart';
import 'app_localizations_km.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ku.dart';
import 'app_localizations_ky.dart';
import 'app_localizations_lo.dart';
import 'app_localizations_lt.dart';
import 'app_localizations_lv.dart';
import 'app_localizations_mg.dart';
import 'app_localizations_mi.dart';
import 'app_localizations_mk.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_mn.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_mt.dart';
import 'app_localizations_my.dart';
import 'app_localizations_ne.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_no.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_si.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sl.dart';
import 'app_localizations_sq.dart';
import 'app_localizations_sr.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_sw.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('af'),
    Locale('am'),
    Locale('ar'),
    Locale('az'),
    Locale('be'),
    Locale('bg'),
    Locale('bn'),
    Locale('bs'),
    Locale('ca'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('eo'),
    Locale('es'),
    Locale('et'),
    Locale('fa'),
    Locale('fi'),
    Locale('fr'),
    Locale('fy'),
    Locale('ga'),
    Locale('gl'),
    Locale('gu'),
    Locale('ha'),
    Locale('haw'),
    Locale('he'),
    Locale('hi'),
    Locale('hmn'),
    Locale('hr'),
    Locale('ht'),
    Locale('hu'),
    Locale('hy'),
    Locale('id'),
    Locale('is'),
    Locale('it'),
    Locale('ja'),
    Locale('ka'),
    Locale('kk'),
    Locale('km'),
    Locale('kn'),
    Locale('ko'),
    Locale('ku'),
    Locale('ky'),
    Locale('lo'),
    Locale('lt'),
    Locale('lv'),
    Locale('mg'),
    Locale('mi'),
    Locale('mk'),
    Locale('ml'),
    Locale('mn'),
    Locale('mr'),
    Locale('ms'),
    Locale('mt'),
    Locale('my'),
    Locale('ne'),
    Locale('nl'),
    Locale('no'),
    Locale('pa'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('si'),
    Locale('sk'),
    Locale('sl'),
    Locale('sq'),
    Locale('sr'),
    Locale('sv'),
    Locale('sw'),
    Locale('ta'),
    Locale('tr'),
    Locale('vi'),
    Locale('zh'),
  ];

  /// Tasbih statistics period label.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get week;

  /// Tasbih statistics period label.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// Tasbih statistics period label.
  ///
  /// In en, this message translates to:
  /// **'Lifetime'**
  String get lifetime;

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Quran Pro: Al Quran Majeed'**
  String get appTitle;

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Take a pause from your work and make time for Allah.'**
  String get prayerAlarmDefaultQuote;

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Prayer'**
  String get prayerAlarmDefaultName;

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Product {id} not available for purchase.'**
  String productUnavailable(Object id);

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Purchase of {productId} successful!'**
  String purchaseSuccessful(Object productId);

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Purchase of {productId} restored!'**
  String purchaseRestored(Object productId);

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'{count} Days'**
  String daysCount(Object count);

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'UPCOMING: {prayerName}'**
  String upcomingPrayer(Object prayerName);

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Distance to Mecca: {distance} Km'**
  String distanceToMecca(Object distance);

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Remind me after {minutes} minutes'**
  String snoozeMinutes(Object minutes);

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'It is time for {prayerName} prayer'**
  String prayerTimeArrived(Object prayerName);

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Round: {round}'**
  String roundValue(Object round);

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'{language} selected'**
  String selectedLanguage(Object language);

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Juz {juz}'**
  String juzNumber(Object juz);

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Page {page}'**
  String pageNumber(Object page);

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Hizb {hizb}'**
  String hizbNumber(Object hizb);

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'{surahName}: Verse {verse}'**
  String surahVerse(Object surahName, Object verse);

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'{count} ayahs'**
  String surahAyahCount(Object count);

  /// Continue reading card ayah number label.
  ///
  /// In en, this message translates to:
  /// **'Ayah No: {ayah}'**
  String ayahNo(Object ayah);

  /// Continue reading card progress count.
  ///
  /// In en, this message translates to:
  /// **'{current} of {total} Ayahs'**
  String readingProgressAyahCount(Object current, Object total);

  /// Surah picker title.
  ///
  /// In en, this message translates to:
  /// **'Select Surah'**
  String get selectSurah;

  /// Surah revelation type label.
  ///
  /// In en, this message translates to:
  /// **'MECCAN'**
  String get meccan;

  /// Surah revelation type label.
  ///
  /// In en, this message translates to:
  /// **'MEDINAN'**
  String get medinan;

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'LEVEL {level}'**
  String levelNumber(Object level);

  /// Extracted visible text from lib/core/prayer_alarm/prayer_alarm_screen.dart.
  ///
  /// In en, this message translates to:
  /// **'(Surah Al-Baqarah 2:238)'**
  String get surahAlBaqarah2238;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'1 Juz'**
  String get text1juz;

  /// Extracted visible text from lib/features/shop/presentation/pages/shop_page.dart.
  ///
  /// In en, this message translates to:
  /// **'1.99 USD'**
  String get text199usd;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'10 pages'**
  String get text10pages;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/history_preview.dart.
  ///
  /// In en, this message translates to:
  /// **'100 Dhikr'**
  String get text100dhikr;

  /// Extracted visible text from lib/features/shop/presentation/pages/shop_page.dart.
  ///
  /// In en, this message translates to:
  /// **'2.99 USD'**
  String get text299usd;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'20 pages'**
  String get text20pages;

  /// Extracted visible text from lib/features/home/presentation/pages/home_page.dart.
  ///
  /// In en, this message translates to:
  /// **'28°C - Clear Sky'**
  String get text28cclearsky;

  /// Extracted visible text from lib/features/shop/presentation/pages/shop_page.dart.
  ///
  /// In en, this message translates to:
  /// **'4.99 USD'**
  String get text499usd;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'5 pages'**
  String get text5pages;

  /// Extracted visible text from lib/features/shop/presentation/pages/shop_page.dart.
  ///
  /// In en, this message translates to:
  /// **'7.99 USD'**
  String get text799usd;

  /// Extracted visible text from lib/core/widgets/app_settings_button.dart.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// Extracted visible text from lib/core/widgets/app_settings_button.dart.
  ///
  /// In en, this message translates to:
  /// **'About Quran Pro'**
  String get aboutQuranPro;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/tasbih_settings_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get activity;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/tasbih_beads_dialog.dart.
  ///
  /// In en, this message translates to:
  /// **'Ad is loading. Please try again soon.'**
  String get adIsLoadingPleaseTryAgainSoon;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/dhikr_selector.dart.
  ///
  /// In en, this message translates to:
  /// **'Add custom dhikr'**
  String get addCustomDhikr;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/tasbih_page_state.dart.
  ///
  /// In en, this message translates to:
  /// **'Add Custom Dhikr'**
  String get addCustomDhikr2;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/tasbih_page_state.dart.
  ///
  /// In en, this message translates to:
  /// **'Add Dhikr'**
  String get addDhikr;

  /// Extracted visible text from lib/features/qibla/presentation/pages/qibla_page.dart.
  ///
  /// In en, this message translates to:
  /// **'ADJUST POSITION'**
  String get adjustPosition;

  /// Extracted visible text from lib/features/home/domain/entities/prayer_time.dart.
  ///
  /// In en, this message translates to:
  /// **'AFTERNOON'**
  String get afternoon;

  /// Extracted visible text from lib/features/qibla/presentation/pages/qibla_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Al-Masjid al-Haram'**
  String get alMasjidAlHaram;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Alhamdulillahi Rabbil Alamin'**
  String get alhamdulillahiRabbilAlamin;

  /// Extracted visible text from lib/features/qibla/presentation/pages/qibla_page.dart.
  ///
  /// In en, this message translates to:
  /// **'ALIGNED TO QIBLA'**
  String get alignedToQibla;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'All praise is due to Allah'**
  String get allPraiseIsDueToAllah;

  /// Extracted visible text from lib/features/shop/presentation/pages/shop_page.dart.
  ///
  /// In en, this message translates to:
  /// **'All premium features at a discounted price'**
  String get allPremiumFeaturesAtADiscountedPrice;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'All-in-one Quran App'**
  String get allInOneQuranApp;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Allah is sufficient for me; there is no deity except Him'**
  String get allahIsSufficientForMeThereIsNo;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Allah is the Greatest'**
  String get allahIsTheGreatest;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Allahu Akbar'**
  String get allahuAkbar;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Allahumma salli ala Muhammad'**
  String get allahummaSalliAlaMuhammad;

  /// Extracted visible text from lib/features/home/presentation/pages/home_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Allow location permission or tap retry to use the fallback schedule.'**
  String get allowLocationPermissionOrTapRetryToUse;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications to receive prayer times and daily reminders.'**
  String get allowNotificationsToReceivePrayerTimesAndDaily;

  /// Extracted visible text from lib/features/home/presentation/pages/home_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Allow the app to run in the background'**
  String get allowTheAppToRunInTheBackground;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/tasbih_settings_page.dart.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get app;

  /// Extracted visible text from lib/core/widgets/app_settings_button.dart.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// Extracted visible text from lib/features/home/domain/entities/prayer_time.dart.
  ///
  /// In en, this message translates to:
  /// **'Asr'**
  String get asr;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Auzu billahi min ash-shaytanir rajim'**
  String get auzuBillahiMinAshShaytanirRajim;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/history_preview.dart.
  ///
  /// In en, this message translates to:
  /// **'Avg'**
  String get avg;

  /// Extracted visible text from lib/features/quran/presentation/services/audio_handler.dart.
  ///
  /// In en, this message translates to:
  /// **'Ayah'**
  String get ayah;

  /// Extracted visible text from lib/core/widgets/app_settings_button.dart.
  ///
  /// In en, this message translates to:
  /// **'Battery Optimization'**
  String get batteryOptimization;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Beautiful Widgets'**
  String get beautifulWidgets;

  /// Extracted visible text from lib/features/shop/presentation/pages/shop_page.dart.
  ///
  /// In en, this message translates to:
  /// **'BEST VALUE'**
  String get bestValue;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Black Onyx'**
  String get blackOnyx;

  /// Extracted visible text from lib/features/quran/presentation/pages/quran_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get bookmarks;

  /// Extracted visible text from lib/core/widgets/app_settings_button.dart.
  ///
  /// In en, this message translates to:
  /// **'Bright ivory interface'**
  String get brightIvoryInterface;

  /// Extracted visible text from lib/features/qibla/presentation/pages/qibla_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Calculating distance...'**
  String get calculatingDistance;

  /// Extracted visible text from lib/features/gamification/presentation/pages/gamification_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Calibrate your direction'**
  String get calibrateYourDirection;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/tasbih_page_state.dart.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/tasbih_page_state.dart.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/tasbih_page_state.dart.
  ///
  /// In en, this message translates to:
  /// **'Change Tasbih mode?'**
  String get changeTasbihMode;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/dhikr_selector.dart.
  ///
  /// In en, this message translates to:
  /// **'Choose Dhikr'**
  String get chooseDhikr;

  /// Extracted visible text from lib/core/widgets/app_settings_button.dart.
  ///
  /// In en, this message translates to:
  /// **'Choose display language'**
  String get chooseDisplayLanguage;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Choose Theme'**
  String get chooseTheme;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Choose your preferred language'**
  String get chooseYourPreferredLanguage;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/counter_text.dart.
  ///
  /// In en, this message translates to:
  /// **'Click or swipe to count'**
  String get clickOrSwipeToCount;

  /// Extracted visible text from lib/core/widgets/app_settings_button.dart.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/tasbih_page_state.dart.
  ///
  /// In en, this message translates to:
  /// **'Close custom goal'**
  String get closeCustomGoal;

  /// Extracted visible text from lib/features/gamification/presentation/pages/gamification_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Complete at least 33 dhikr'**
  String get completeAtLeast33Dhikr;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Connect your heart with the Holy Quran.'**
  String get connectYourHeartWithTheHolyQuran;

  /// Extracted visible text from lib/features/quran/presentation/pages/quran_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Continue Reading'**
  String get continueReading;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/custom_goal_popup_card.dart.
  ///
  /// In en, this message translates to:
  /// **'Counts per round'**
  String get countsPerRound;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/tasbih_beads_dialog.dart.
  ///
  /// In en, this message translates to:
  /// **'Curate your collection with master-crafted spiritual gems.'**
  String get curateYourCollectionWithMasterCraftedSpiritualGems;

  /// Extracted visible text from lib/features/home/presentation/widgets/prayer_card.dart.
  ///
  /// In en, this message translates to:
  /// **'CURRENT'**
  String get current;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/progress_card.dart.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get current2;

  /// Extracted visible text from lib/features/qibla/presentation/pages/qibla_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Current Location to Mecca'**
  String get currentLocationToMecca;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/tasbih_page_state.dart.
  ///
  /// In en, this message translates to:
  /// **'Current progress will reset for the new mode.'**
  String get currentProgressWillResetForTheNewMode;

  /// Extracted visible text from lib/features/gamification/presentation/pages/gamification_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Current Streak'**
  String get currentStreak;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get custom;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Custom dhikr'**
  String get customDhikr;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/custom_goal_popup_card.dart.
  ///
  /// In en, this message translates to:
  /// **'Custom Goal'**
  String get customGoal;

  /// Extracted visible text from lib/features/shop/presentation/pages/shop_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Custom Prayer Sounds'**
  String get customPrayerSounds;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Daily Goal'**
  String get dailyGoal;

  /// Extracted visible text from lib/features/gamification/presentation/pages/gamification_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Daily Quests'**
  String get dailyQuests;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Daily Quran reminder'**
  String get dailyQuranReminder;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Daily Reminders'**
  String get dailyReminders;

  /// Extracted visible text from lib/features/gamification/presentation/pages/gamification_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Daily Tasbih'**
  String get dailyTasbih;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// Extracted visible text from lib/features/home/domain/entities/prayer_time.dart.
  ///
  /// In en, this message translates to:
  /// **'DAWN'**
  String get dawn;

  /// Extracted visible text from lib/features/home/presentation/pages/prayer_alarm_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Debug'**
  String get debug;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/tasbih_page_state.dart.
  ///
  /// In en, this message translates to:
  /// **'Dhikr'**
  String get dhikr;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/history_preview.dart.
  ///
  /// In en, this message translates to:
  /// **'Dhikr activity'**
  String get dhikrActivity;

  /// Extracted visible text from lib/core/prayer_alarm/prayer_alarm_screen.dart.
  ///
  /// In en, this message translates to:
  /// **'Dhu Al-Hijjah'**
  String get dhuAlHijjah;

  /// Extracted visible text from lib/core/prayer_alarm/prayer_alarm_screen.dart.
  ///
  /// In en, this message translates to:
  /// **'Dhu Al-Qadah'**
  String get dhuAlQadah;

  /// Extracted visible text from lib/features/home/domain/entities/prayer_time.dart.
  ///
  /// In en, this message translates to:
  /// **'Dhuhr'**
  String get dhuhr;

  /// Extracted visible text from lib/features/qibla/presentation/pages/qibla_page.dart.
  ///
  /// In en, this message translates to:
  /// **'DIRECTION'**
  String get direction;

  /// Extracted visible text from lib/features/home/presentation/pages/home_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Disable Battery Optimization'**
  String get disableBatteryOptimization;

  /// Extracted visible text from lib/features/home/presentation/pages/home_page.dart.
  ///
  /// In en, this message translates to:
  /// **'DISABLE OPTIMIZATION'**
  String get disableOptimization;

  /// Extracted visible text from lib/features/qibla/presentation/pages/qibla_page.dart.
  ///
  /// In en, this message translates to:
  /// **'DISTANCE'**
  String get distance;

  /// Extracted visible text from lib/features/qibla/presentation/pages/qibla_page.dart.
  ///
  /// In en, this message translates to:
  /// **'E'**
  String get e;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/tasbih_page_state.dart.
  ///
  /// In en, this message translates to:
  /// **'e.g. HasbunAllah'**
  String get eGHasbunallah;

  /// Extracted visible text from lib/features/qibla/presentation/pages/qibla_page.dart.
  ///
  /// In en, this message translates to:
  /// **'East'**
  String get east;

  /// Extracted visible text from lib/features/home/presentation/pages/home_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Enable Auto-start'**
  String get enableAutoStart;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Enable Notifications'**
  String get enableNotifications;

  /// Onboarding button label once notification permission is granted.
  ///
  /// In en, this message translates to:
  /// **'Notifications enabled'**
  String get notificationsEnabled;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Enable Reminders'**
  String get enableReminders;

  /// Extracted visible text from lib/core/widgets/app_settings_button.dart.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get enterYourName;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/tasbih_beads_dialog.dart.
  ///
  /// In en, this message translates to:
  /// **'EQUIPPED'**
  String get equipped;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Everything you need for a better Quran experience.'**
  String get everythingYouNeedForABetterQuranExperience;

  /// Extracted visible text from lib/features/home/domain/entities/prayer_time.dart.
  ///
  /// In en, this message translates to:
  /// **'Fajr'**
  String get fajr;

  /// Extracted visible text from lib/core/widgets/app_settings_button.dart.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get feedback;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/history_preview.dart.
  ///
  /// In en, this message translates to:
  /// **'First'**
  String get first;

  /// Extracted visible text from lib/features/qibla/presentation/pages/qibla_page.dart.
  ///
  /// In en, this message translates to:
  /// **'For the most accurate results, keep your phone flat and away from magnetic objects.'**
  String get forTheMostAccurateResultsKeepYourPhone;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/progress_card.dart.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get free;

  /// Extracted visible text from lib/features/shop/presentation/pages/shop_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Full Bundle'**
  String get fullBundle;

  /// Extracted visible text from lib/features/shop/presentation/pages/shop_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Get an ad-free experience forever'**
  String get getAnAdFreeExperienceForever;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Get reminded to read and stay consistent.'**
  String get getRemindedToReadAndStayConsistent;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Glory and praise be to Allah'**
  String get gloryAndPraiseBeToAllah;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Glory be to Allah'**
  String get gloryBeToAllah;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Glory be to Allah, the Magnificent'**
  String get gloryBeToAllahTheMagnificent;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Go to Home'**
  String get goToHome;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Golden Engraved'**
  String get goldenEngraved;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Green Jade'**
  String get greenJade;

  /// Extracted visible text from lib/core/prayer_alarm/prayer_alarm_screen.dart.
  ///
  /// In en, this message translates to:
  /// **'H:mm'**
  String get hMm;

  /// Extracted visible text from lib/features/home/presentation/providers/prayer_time_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Hanoi, Vietnam'**
  String get hanoiVietnam;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/quick_actions.dart.
  ///
  /// In en, this message translates to:
  /// **'Haptic'**
  String get haptic;

  /// Extracted visible text from lib/features/gamification/presentation/pages/gamification_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Hasanat Hub'**
  String get hasanatHub;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Hasbiyallahu la ilaha illa Huwa'**
  String get hasbiyallahuLaIlahaIllaHuwa;

  /// Extracted visible text from lib/core/prayer_alarm/prayer_alarm_screen.dart.
  ///
  /// In en, this message translates to:
  /// **'HH:mm'**
  String get hhMm;

  /// Extracted visible text from lib/features/home/presentation/widgets/prayer_card.dart.
  ///
  /// In en, this message translates to:
  /// **'hh:mm a'**
  String get hhMmA;

  /// Extracted visible text from lib/features/main/presentation/pages/main_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// Extracted visible text from lib/core/widgets/app_settings_button.dart.
  ///
  /// In en, this message translates to:
  /// **'How your data is handled'**
  String get howYourDataIsHandled;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'I seek forgiveness from Allah'**
  String get iSeekForgivenessFromAllah;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'I seek refuge in Allah from the accursed Satan'**
  String get iSeekRefugeInAllahFromTheAccursed;

  /// Extracted visible text from lib/core/services/notification_service.dart.
  ///
  /// In en, this message translates to:
  /// **'Immediate alerts'**
  String get immediateAlerts;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'In the name of Allah'**
  String get inTheNameOfAllah;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Indeed we belong to Allah and to Him we return'**
  String get indeedWeBelongToAllahAndToHim;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Inna lillahi wa inna ilayhi rajiun'**
  String get innaLillahiWaInnaIlayhiRajiun;

  /// Extracted visible text from lib/features/home/domain/entities/prayer_time.dart.
  ///
  /// In en, this message translates to:
  /// **'Isha'**
  String get isha;

  /// Extracted visible text from lib/core/prayer_alarm/prayer_alarm_screen.dart.
  ///
  /// In en, this message translates to:
  /// **'Jumada Al-Awwal'**
  String get jumadaAlAwwal;

  /// Extracted visible text from lib/core/prayer_alarm/prayer_alarm_screen.dart.
  ///
  /// In en, this message translates to:
  /// **'Jumada Al-Thani'**
  String get jumadaAlThani;

  /// Extracted visible text from lib/features/quran/presentation/pages/quran_page.dart.
  ///
  /// In en, this message translates to:
  /// **'JUZ'**
  String get juz;

  /// Extracted visible text from lib/features/quran/presentation/pages/quran_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Juz'**
  String get juz2;

  /// Extracted visible text from lib/core/widgets/app_settings_button.dart.
  ///
  /// In en, this message translates to:
  /// **'Keep adhan alarms reliable'**
  String get keepAdhanAlarmsReliable;

  /// Extracted visible text from lib/features/gamification/presentation/pages/gamification_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Keep it up! You\'re doing great.'**
  String get keepItUpYouReDoingGreat;

  /// Extracted visible text from lib/features/home/presentation/pages/home_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Keep prayer calls reliable even when the app is closed.'**
  String get keepPrayerCallsReliableEvenWhenTheApp;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'La hawla wa la quwwata illa billah'**
  String get laHawlaWaLaQuwwataIllaBillah;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'La ilaha illallah'**
  String get laIlahaIllallah;

  /// Extracted visible text from lib/core/widgets/app_settings_button.dart.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Lapis Lazuli'**
  String get lapisLazuli;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/history_preview.dart.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get last7Days;

  /// Extracted visible text from lib/features/home/presentation/pages/home_page.dart.
  ///
  /// In en, this message translates to:
  /// **'LATER'**
  String get later;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Let\'s begin your beautiful journey with the Quran.'**
  String get letSBeginYourBeautifulJourneyWithThe;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Let\'s personalize\nyour experience'**
  String get letSPersonalizeYourExperience;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// Extracted visible text from lib/core/widgets/app_settings_button.dart.
  ///
  /// In en, this message translates to:
  /// **'Light Mode'**
  String get lightMode;

  /// Extracted visible text from lib/features/gamification/presentation/pages/gamification_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Listen to or read any Ayah today'**
  String get listenToOrReadAnyAyahToday;

  /// Extracted visible text from lib/features/home/presentation/providers/prayer_time_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Locating...'**
  String get locating;

  /// Extracted visible text from lib/features/home/presentation/pages/home_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// Extracted visible text from lib/features/home/presentation/providers/prayer_time_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Location permissions are denied'**
  String get locationPermissionsAreDenied;

  /// Extracted visible text from lib/features/qibla/presentation/providers/qibla_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Location permissions are permanently denied.'**
  String get locationPermissionsArePermanentlyDenied;

  /// Extracted visible text from lib/features/home/presentation/providers/prayer_time_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Location services are disabled.'**
  String get locationServicesAreDisabled;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/stats_grid.dart.
  ///
  /// In en, this message translates to:
  /// **'Longest Streak'**
  String get longestStreak;

  /// Extracted visible text from lib/features/home/domain/entities/prayer_time.dart.
  ///
  /// In en, this message translates to:
  /// **'Maghrib'**
  String get maghrib;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Maybe later'**
  String get maybeLater;

  /// Extracted visible text from lib/features/qibla/presentation/pages/qibla_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Mecca, Saudi Arabia'**
  String get meccaSaudiArabia;

  /// Extracted visible text from lib/features/quran/presentation/provider/quran_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Mishary Rashid Alafasy'**
  String get misharyRashidAlafasy;

  /// Extracted visible text from lib/features/home/presentation/pages/home_page.dart.
  ///
  /// In en, this message translates to:
  /// **'MMM dd, yyyy'**
  String get mmmDdYyyy;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'My Lord, forgive and have mercy'**
  String get myLordForgiveAndHaveMercy;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'My Lord, I am in need of whatever good You send down'**
  String get myLordIAmInNeedOfWhatever;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'My Lord, increase me in knowledge'**
  String get myLordIncreaseMeInKnowledge;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'My Lord, make it easy and do not make it difficult'**
  String get myLordMakeItEasyAndDoNot;

  /// Extracted visible text from lib/features/qibla/presentation/pages/qibla_page.dart.
  ///
  /// In en, this message translates to:
  /// **'N'**
  String get n;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Name (Optional)'**
  String get nameOptional;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/dhikr_selector.dart.
  ///
  /// In en, this message translates to:
  /// **'Next dhikr'**
  String get nextDhikr;

  /// Extracted visible text from lib/features/home/presentation/pages/home_page.dart.
  ///
  /// In en, this message translates to:
  /// **'NEXT PRAYER'**
  String get nextPrayer;

  /// Extracted visible text from lib/features/home/domain/entities/prayer_time.dart.
  ///
  /// In en, this message translates to:
  /// **'NIGHT'**
  String get night;

  /// Extracted visible text from lib/core/widgets/app_settings_button.dart.
  ///
  /// In en, this message translates to:
  /// **'Night emerald interface'**
  String get nightEmeraldInterface;

  /// Extracted visible text from lib/features/quran/presentation/pages/quran_page.dart.
  ///
  /// In en, this message translates to:
  /// **'No bookmarks yet'**
  String get noBookmarksYet;

  /// Extracted visible text from lib/features/home/domain/entities/prayer_time.dart.
  ///
  /// In en, this message translates to:
  /// **'NOON'**
  String get noon;

  /// Extracted visible text from lib/features/qibla/presentation/pages/qibla_page.dart.
  ///
  /// In en, this message translates to:
  /// **'North'**
  String get north;

  /// Extracted visible text from lib/features/qibla/presentation/pages/qibla_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Northeast'**
  String get northeast;

  /// Extracted visible text from lib/features/qibla/presentation/pages/qibla_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Northwest'**
  String get northwest;

  /// Extracted visible text from lib/core/widgets/app_settings_button.dart.
  ///
  /// In en, this message translates to:
  /// **'Notifications & Alarm'**
  String get notificationsAlarm;

  /// Extracted visible text from lib/core/services/notification_service.dart.
  ///
  /// In en, this message translates to:
  /// **'Notifications for prayer times'**
  String get notificationsForPrayerTimes;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'O Allah, send blessings upon Muhammad'**
  String get oAllahSendBlessingsUponMuhammad;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'O Ever-Living, O Sustainer'**
  String get oEverLivingOSustainer;

  /// Extracted visible text from lib/features/home/presentation/pages/home_page.dart.
  ///
  /// In en, this message translates to:
  /// **'OPEN AUTO-START'**
  String get openAutoStart;

  /// Extracted visible text from lib/features/home/presentation/pages/home_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Optimize Adhan Performance'**
  String get optimizeAdhanPerformance;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Our Lord, grant us good in this world'**
  String get ourLordGrantUsGoodInThisWorld;

  /// Extracted visible text from lib/features/quran/presentation/pages/quran_page.dart.
  ///
  /// In en, this message translates to:
  /// **'PAGE'**
  String get page;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Pearl'**
  String get pearl;

  /// Extracted visible text from lib/features/shop/presentation/pages/shop_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Personalize your Adhan notifications'**
  String get personalizeYourAdhanNotifications;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Praise be to Allah, Lord of the worlds'**
  String get praiseBeToAllahLordOfTheWorlds;

  /// Extracted visible text from lib/core/services/notification_service.dart.
  ///
  /// In en, this message translates to:
  /// **'Prayer Alarms'**
  String get prayerAlarms;

  /// Extracted visible text from lib/features/home/presentation/pages/home_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Prayer Schedule'**
  String get prayerSchedule;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Prayer time notifications'**
  String get prayerTimeNotifications;

  /// Extracted visible text from lib/features/home/presentation/pages/home_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Prayer times are loading'**
  String get prayerTimesAreLoading;

  /// Extracted visible text from lib/core/widgets/app_settings_button.dart.
  ///
  /// In en, this message translates to:
  /// **'Prayer Times, Qibla, Quran reading, and Tasbih in one daily companion.'**
  String get prayerTimesQiblaQuranReadingAndTasbihIn;

  /// Extracted visible text from lib/features/splash/presentation/pages/splash_page.dart.
  ///
  /// In en, this message translates to:
  /// **'PRAYER • QURAN • QIBLA'**
  String get prayerQuranQibla;

  /// Extracted visible text from lib/features/shop/presentation/pages/shop_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Premium Themes'**
  String get premiumThemes;

  /// Extracted visible text from lib/features/splash/presentation/pages/splash_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Preparing your spiritual journey...'**
  String get preparingYourSpiritualJourney;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/dhikr_selector.dart.
  ///
  /// In en, this message translates to:
  /// **'Previous dhikr'**
  String get previousDhikr;

  /// Settings row that reopens the GDPR ad consent form (EEA/UK only).
  ///
  /// In en, this message translates to:
  /// **'Privacy choices'**
  String get privacyChoices;

  /// Extracted visible text from lib/core/widgets/app_settings_button.dart.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// Extracted visible text from lib/features/main/presentation/pages/main_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Qibla'**
  String get qibla;

  /// Extracted visible text from lib/features/gamification/presentation/pages/gamification_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Qibla Finder'**
  String get qiblaFinder;

  /// Qibla map button tooltip.
  ///
  /// In en, this message translates to:
  /// **'Qibla Map'**
  String get qiblaMap;

  /// Extracted visible text from lib/features/main/presentation/pages/main_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Quran'**
  String get quran;

  /// Extracted visible text from lib/main.dart.
  ///
  /// In en, this message translates to:
  /// **'Quran Playback'**
  String get quranPlayback;

  /// Extracted visible text from lib/features/home/presentation/pages/home_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Quran Pro'**
  String get quranPro;

  /// Extracted visible text from lib/features/splash/presentation/pages/splash_page.dart.
  ///
  /// In en, this message translates to:
  /// **'QURAN PRO'**
  String get quranPro2;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/tasbih_settings_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Quran Pro brings Prayer Times, Qibla, Quran reading, and Tasbih into one simple daily companion.'**
  String get quranProBringsPrayerTimesQiblaQuranReading;

  /// Extracted visible text from lib/core/widgets/app_settings_button.dart.
  ///
  /// In en, this message translates to:
  /// **'Quran Pro preferences'**
  String get quranProPreferences;

  /// Extracted visible text from lib/core/widgets/app_settings_button.dart.
  ///
  /// In en, this message translates to:
  /// **'Quran Pro stores onboarding and progress preferences locally on this device. Analytics may be used to improve stability and quality.'**
  String get quranProStoresOnboardingAndProgressPreferencesLocally;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/tasbih_settings_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Quran Pro stores your Tasbih progress locally on this device. Analytics may be used to improve app stability and product quality.'**
  String get quranProStoresYourTasbihProgressLocallyOn;

  /// Extracted visible text from lib/features/gamification/presentation/pages/gamification_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Quran Recitation'**
  String get quranRecitation;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Rabbana atina fid-dunya hasanah'**
  String get rabbanaAtinaFidDunyaHasanah;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Rabbi inni lima anzalta ilayya min khayrin faqir'**
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Rabbi yassir wa la tuassir'**
  String get rabbiYassirWaLaTuassir;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Rabbi zidni ilma'**
  String get rabbiZidniIlma;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Rabbighfir warham wa anta khayrur rahimin'**
  String get rabbighfirWarhamWaAntaKhayrurRahimin;

  /// Extracted visible text from lib/core/prayer_alarm/prayer_alarm_screen.dart.
  ///
  /// In en, this message translates to:
  /// **'Rabi Al-Awwal'**
  String get rabiAlAwwal;

  /// Extracted visible text from lib/core/prayer_alarm/prayer_alarm_screen.dart.
  ///
  /// In en, this message translates to:
  /// **'Rabi Al-Thani'**
  String get rabiAlThani;

  /// Extracted visible text from lib/core/widgets/app_settings_button.dart.
  ///
  /// In en, this message translates to:
  /// **'Rate app'**
  String get rateApp;

  /// Extracted visible text from lib/core/widgets/app_settings_button.dart.
  ///
  /// In en, this message translates to:
  /// **'Rate Quran Pro'**
  String get rateQuranPro;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Read & Listen'**
  String get readListen;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Read the Quran with beautiful recitations.'**
  String get readTheQuranWithBeautifulRecitations;

  /// Extracted visible text from lib/features/quran/presentation/pages/quran_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get recent;

  /// Extracted visible text from lib/features/home/presentation/pages/home_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Recommended for Xiaomi, Oppo, Vivo and Huawei'**
  String get recommendedForXiaomiOppoVivoAndHuawei;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Red Carnelian'**
  String get redCarnelian;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Remind Me At'**
  String get remindMeAt;

  /// Extracted visible text from lib/features/shop/presentation/pages/shop_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Remove Ads'**
  String get removeAds;

  /// Extracted visible text from lib/features/qibla/presentation/pages/qibla_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Requesting location permission...'**
  String get requestingLocationPermission;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/quick_actions.dart.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// Extracted visible text from lib/features/home/presentation/pages/home_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// Extracted visible text from lib/features/qibla/presentation/pages/qibla_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Return to Compass'**
  String get returnToCompass;

  /// Extracted visible text from lib/features/qibla/presentation/pages/qibla_page.dart.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get s;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/quick_actions.dart.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/custom_goal_popup_card.dart.
  ///
  /// In en, this message translates to:
  /// **'Save Goal'**
  String get saveGoal;

  /// Extracted visible text from lib/features/quran/presentation/pages/quran_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Search surah, number, Arabic...'**
  String get searchSurahNumberArabic;

  /// Extracted visible text from lib/features/quran/presentation/pages/quran_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Search Surah...'**
  String get searchSurah;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Select the theme you like'**
  String get selectTheThemeYouLike;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/tasbih_beads_dialog.dart.
  ///
  /// In en, this message translates to:
  /// **'Select Your Bead'**
  String get selectYourBead;

  /// Extracted visible text from lib/features/main/presentation/pages/main_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Shop'**
  String get shop;

  /// Extracted visible text from lib/features/shop/presentation/pages/shop_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Shop & Customization'**
  String get shopCustomization;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/quick_actions.dart.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get sound;

  /// Extracted visible text from lib/features/qibla/presentation/pages/qibla_page.dart.
  ///
  /// In en, this message translates to:
  /// **'South'**
  String get south;

  /// Extracted visible text from lib/features/qibla/presentation/pages/qibla_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Southeast'**
  String get southeast;

  /// Extracted visible text from lib/features/qibla/presentation/pages/qibla_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Southwest'**
  String get southwest;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Special occasions and more'**
  String get specialOccasionsAndMore;

  /// Extracted visible text from lib/core/widgets/app_settings_button.dart.
  ///
  /// In en, this message translates to:
  /// **'Store rating will be connected when the production listing is ready.'**
  String get storeRatingWillBeConnectedWhenTheProduction;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'SubhanAllahi wa bihamdihi'**
  String get subhanallahiWaBihamdihi;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'SubhanAllahil Azim'**
  String get subhanallahilAzim;

  /// Extracted visible text from lib/features/home/domain/entities/prayer_time.dart.
  ///
  /// In en, this message translates to:
  /// **'SUNSET'**
  String get sunset;

  /// Extracted visible text from lib/core/widgets/app_settings_button.dart.
  ///
  /// In en, this message translates to:
  /// **'Support Quran Pro on the store'**
  String get supportQuranProOnTheStore;

  /// Extracted visible text from lib/features/quran/presentation/pages/quran_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Surah'**
  String get surah;

  /// Extracted visible text from lib/features/main/presentation/pages/main_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Tasbih'**
  String get tasbih;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/tasbih_settings_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Tasbih Settings'**
  String get tasbihSettings;

  /// Extracted visible text from lib/core/widgets/app_settings_button.dart.
  ///
  /// In en, this message translates to:
  /// **'Tell us what to improve'**
  String get tellUsWhatToImprove;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/tasbih_settings_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get termsOfUse;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/tasbih_settings_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Thanks for using Quran Pro. Store rating will be connected when the production store listing is ready.'**
  String get thanksForUsingQuranProStoreRatingWill;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'There is no deity except Allah'**
  String get thereIsNoDeityExceptAllah;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'There is no power nor strength except through Allah'**
  String get thereIsNoPowerNorStrengthExceptThrough;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'This helps us customize reminders and track your progress.'**
  String get thisHelpsUsCustomizeRemindersAndTrackYour;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Tiger\'s Eye'**
  String get tigerSEye;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/history_preview.dart.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/history_preview.dart.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// Extracted visible text from lib/features/gamification/presentation/pages/gamification_page.dart.
  ///
  /// In en, this message translates to:
  /// **'TOTAL HASANAT'**
  String get totalHasanat;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Track Progress'**
  String get trackProgress;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Track your reading and achievements.'**
  String get trackYourReadingAndAchievements;

  /// Extracted visible text from lib/features/qibla/presentation/pages/qibla_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/quick_actions.dart.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// Extracted visible text from lib/features/shop/presentation/pages/shop_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Unlock all app themes and customizations'**
  String get unlockAllAppThemesAndCustomizations;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/tasbih_settings_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Usage guidelines'**
  String get usageGuidelines;

  /// Extracted visible text from lib/features/tasbih/presentation/pages/tasbih_page_parts/tasbih_settings_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Use Quran Pro respectfully for personal worship, learning, and daily Islamic routines.'**
  String get useQuranProRespectfullyForPersonalWorshipLearning;

  /// Extracted visible text from lib/features/gamification/presentation/pages/gamification_page.dart.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// Extracted visible text from lib/features/qibla/presentation/pages/qibla_page.dart.
  ///
  /// In en, this message translates to:
  /// **'W'**
  String get w;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// Extracted visible text from lib/features/qibla/presentation/pages/qibla_page.dart.
  ///
  /// In en, this message translates to:
  /// **'West'**
  String get west;

  /// Extracted visible text from lib/features/tasbih/presentation/providers/tasbih_provider.dart.
  ///
  /// In en, this message translates to:
  /// **'Ya Hayyu Ya Qayyum'**
  String get yaHayyuYaQayyum;

  /// Extracted visible text from lib/features/onboarding/presentation/pages/onboarding_page.dart.
  ///
  /// In en, this message translates to:
  /// **'You\'re All Set!'**
  String get youReAllSet;

  /// Extracted visible text from lib/features/quran/presentation/pages/quran_page.dart.
  ///
  /// In en, this message translates to:
  /// **'Your Progress'**
  String get yourProgress;

  /// English UI text.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// English UI text.
  ///
  /// In en, this message translates to:
  /// **'Amethyst'**
  String get amethyst;

  /// English UI text.
  ///
  /// In en, this message translates to:
  /// **'Indonesian'**
  String get indonesian;

  /// English UI text.
  ///
  /// In en, this message translates to:
  /// **'Turkish'**
  String get turkish;

  /// English UI text.
  ///
  /// In en, this message translates to:
  /// **'Vietnamese'**
  String get vietnamese;

  /// English UI text.
  ///
  /// In en, this message translates to:
  /// **'Turquoise'**
  String get turquoise;

  /// English UI text.
  ///
  /// In en, this message translates to:
  /// **'Wood'**
  String get wood;

  /// Text displayed after time remaining (e.g., 5 mins left).
  ///
  /// In en, this message translates to:
  /// **'left'**
  String get left;

  /// Onboarding feature subtitle for home screen widgets.
  ///
  /// In en, this message translates to:
  /// **'Stay inspired on your home screen.'**
  String get stayInspiredOnYourHomeScreen;

  /// Settings screen title.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// Tasbih custom goal rounds label.
  ///
  /// In en, this message translates to:
  /// **'Rounds'**
  String get rounds;

  /// Notification settings subtitle.
  ///
  /// In en, this message translates to:
  /// **'Prayer reminders and full-screen alarm'**
  String get prayerRemindersFullScreenAlarm;

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Daily Reminder'**
  String get holyMessage;

  /// No description provided for @holyMessageTeaserTitle.
  ///
  /// In en, this message translates to:
  /// **'You received a sacred message today!'**
  String get holyMessageTeaserTitle;

  /// No description provided for @holyMessageTeaserSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap below to open today\'s secret message'**
  String get holyMessageTeaserSubtitle;

  /// No description provided for @holyMessageOpen.
  ///
  /// In en, this message translates to:
  /// **'Open now'**
  String get holyMessageOpen;

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'All app settings in one place'**
  String get allSettingsInOnePlace;

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Prayer times, Qibla, Quran reading and Tasbih in one daily companion.'**
  String get aboutQuranProDescription;

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Send feedback to support@quranpro.app. Your suggestions help improve Prayer, Quran, Qibla and Tasbih.'**
  String get feedbackDescription;

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Stop audio'**
  String get stopAudio;

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Previous ayah'**
  String get previousAyah;

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Next ayah'**
  String get nextAyah;

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Sound on'**
  String get reminderRing;

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Vibrate only'**
  String get reminderVibrate;

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get reminderSilent;

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get darkMode;

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Unlimited'**
  String get unlimited;

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'This item is not available right now. Please try again later.'**
  String get productUnavailableFriendly;

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get restorePurchases;

  /// App UI text.
  ///
  /// In en, this message translates to:
  /// **'Calibrating… move your phone in a figure 8'**
  String get calibratingCompass;

  /// Home label when the location is guessed from the time zone because location permission is not granted.
  ///
  /// In en, this message translates to:
  /// **'Estimated location'**
  String get estimatedLocation;

  /// No description provided for @exploreMore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get exploreMore;

  /// Home section title for the grid of everyday tools (Qibla, Quran, Tasbih...).
  ///
  /// In en, this message translates to:
  /// **'Daily Islamic Toolkit'**
  String get dailyToolkit;

  /// No description provided for @toolkitMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get toolkitMore;

  /// No description provided for @toolDescQibla.
  ///
  /// In en, this message translates to:
  /// **'Find the exact Qibla direction anywhere'**
  String get toolDescQibla;

  /// No description provided for @toolDescNames.
  ///
  /// In en, this message translates to:
  /// **'Learn the 99 beautiful names and their meanings'**
  String get toolDescNames;

  /// No description provided for @toolDescQuran.
  ///
  /// In en, this message translates to:
  /// **'Read, listen and reflect on the Quran every day'**
  String get toolDescQuran;

  /// No description provided for @toolDescCalendar.
  ///
  /// In en, this message translates to:
  /// **'Hijri dates and Islamic events at a glance'**
  String get toolDescCalendar;

  /// No description provided for @toolDescTasbih.
  ///
  /// In en, this message translates to:
  /// **'Count your daily dhikr with ease'**
  String get toolDescTasbih;

  /// No description provided for @toolDescMessage.
  ///
  /// In en, this message translates to:
  /// **'Open today\'s sacred message and reminder'**
  String get toolDescMessage;

  /// No description provided for @toolDescGallery.
  ///
  /// In en, this message translates to:
  /// **'Beautiful Islamic cards to save and share'**
  String get toolDescGallery;

  /// No description provided for @toolDescAzkar.
  ///
  /// In en, this message translates to:
  /// **'Morning and evening remembrance'**
  String get toolDescAzkar;

  /// No description provided for @toolDescKhatm.
  ///
  /// In en, this message translates to:
  /// **'Plan and finish a complete Quran reading'**
  String get toolDescKhatm;

  /// No description provided for @toolDescZakat.
  ///
  /// In en, this message translates to:
  /// **'Calculate the zakat you owe in seconds'**
  String get toolDescZakat;

  /// No description provided for @toolDescGuide.
  ///
  /// In en, this message translates to:
  /// **'Step-by-step wudu and prayer guide'**
  String get toolDescGuide;

  /// No description provided for @toolDescQada.
  ///
  /// In en, this message translates to:
  /// **'Track and make up missed prayers'**
  String get toolDescQada;

  /// No description provided for @toolDescRamadan.
  ///
  /// In en, this message translates to:
  /// **'Suhoor, iftar and your Ramadan days'**
  String get toolDescRamadan;

  /// No description provided for @toolDescFasting.
  ///
  /// In en, this message translates to:
  /// **'Track voluntary and obligatory fasts'**
  String get toolDescFasting;

  /// No description provided for @toolGroupPrayer.
  ///
  /// In en, this message translates to:
  /// **'Prayer'**
  String get toolGroupPrayer;

  /// No description provided for @toolGroupQuran.
  ///
  /// In en, this message translates to:
  /// **'Quran'**
  String get toolGroupQuran;

  /// No description provided for @toolGroupDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get toolGroupDaily;

  /// No description provided for @toolGroupUtilities.
  ///
  /// In en, this message translates to:
  /// **'Utilities'**
  String get toolGroupUtilities;

  /// No description provided for @namesOfAllah.
  ///
  /// In en, this message translates to:
  /// **'99 Names of Allah'**
  String get namesOfAllah;

  /// No description provided for @asmaUlHusna.
  ///
  /// In en, this message translates to:
  /// **'Asma ul-Husna'**
  String get asmaUlHusna;

  /// No description provided for @searchNames.
  ///
  /// In en, this message translates to:
  /// **'Search names or meanings'**
  String get searchNames;

  /// No description provided for @noNamesFound.
  ///
  /// In en, this message translates to:
  /// **'No names found'**
  String get noNamesFound;

  /// No description provided for @islamicCalendar.
  ///
  /// In en, this message translates to:
  /// **'Islamic Calendar'**
  String get islamicCalendar;

  /// No description provided for @hijriCalendarSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Hijri dates & Islamic events'**
  String get hijriCalendarSubtitle;

  /// No description provided for @upcomingIslamicEvents.
  ///
  /// In en, this message translates to:
  /// **'Upcoming events'**
  String get upcomingIslamicEvents;

  /// No description provided for @inDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Today} =1{Tomorrow} other{In {count} days}}'**
  String inDays(int count);

  /// No description provided for @eventIslamicNewYear.
  ///
  /// In en, this message translates to:
  /// **'Islamic New Year'**
  String get eventIslamicNewYear;

  /// No description provided for @eventAshura.
  ///
  /// In en, this message translates to:
  /// **'Day of Ashura'**
  String get eventAshura;

  /// No description provided for @eventMawlid.
  ///
  /// In en, this message translates to:
  /// **'Mawlid an-Nabi'**
  String get eventMawlid;

  /// No description provided for @eventIsraMiraj.
  ///
  /// In en, this message translates to:
  /// **'Isra and Mi\'raj'**
  String get eventIsraMiraj;

  /// No description provided for @eventMidShaban.
  ///
  /// In en, this message translates to:
  /// **'Mid-Sha\'ban'**
  String get eventMidShaban;

  /// No description provided for @eventRamadanStart.
  ///
  /// In en, this message translates to:
  /// **'Start of Ramadan'**
  String get eventRamadanStart;

  /// No description provided for @eventLaylatAlQadr.
  ///
  /// In en, this message translates to:
  /// **'Laylat al-Qadr'**
  String get eventLaylatAlQadr;

  /// No description provided for @eventEidAlFitr.
  ///
  /// In en, this message translates to:
  /// **'Eid al-Fitr'**
  String get eventEidAlFitr;

  /// No description provided for @eventArafah.
  ///
  /// In en, this message translates to:
  /// **'Day of Arafah'**
  String get eventArafah;

  /// No description provided for @eventEidAlAdha.
  ///
  /// In en, this message translates to:
  /// **'Eid al-Adha'**
  String get eventEidAlAdha;

  /// No description provided for @hijriDateNote.
  ///
  /// In en, this message translates to:
  /// **'Hijri dates are calculated (Umm al-Qura) and may differ by a day from your local moon sighting.'**
  String get hijriDateNote;

  /// No description provided for @calendarHijri.
  ///
  /// In en, this message translates to:
  /// **'Hijri'**
  String get calendarHijri;

  /// No description provided for @calendarGregorian.
  ///
  /// In en, this message translates to:
  /// **'Gregorian'**
  String get calendarGregorian;

  /// Daily reminder hadith shown in the Daily Reminder dialog.
  ///
  /// In en, this message translates to:
  /// **'The best among you are those who have the best manners and character. (Sahih Bukhari)'**
  String get holyMessageText1;

  /// Daily reminder hadith shown in the Daily Reminder dialog.
  ///
  /// In en, this message translates to:
  /// **'Allah does not look at your forms and possessions, but He looks at your hearts and your deeds. (Muslim)'**
  String get holyMessageText2;

  /// Daily reminder hadith shown in the Daily Reminder dialog.
  ///
  /// In en, this message translates to:
  /// **'The most beloved of deeds to Allah are those that are most consistent, even if they are small. (Bukhari)'**
  String get holyMessageText3;

  /// Daily reminder hadith shown in the Daily Reminder dialog.
  ///
  /// In en, this message translates to:
  /// **'Kindness is a mark of faith, and whoever is not kind has no faith. (Muslim)'**
  String get holyMessageText4;

  /// Daily reminder hadith shown in the Daily Reminder dialog.
  ///
  /// In en, this message translates to:
  /// **'Speak a good word or remain silent. (Bukhari)'**
  String get holyMessageText5;

  /// About dialog text.
  ///
  /// In en, this message translates to:
  /// **'Your daily companion for prayer, the Quran and remembrance of Allah.'**
  String get aboutTagline;

  /// About dialog text.
  ///
  /// In en, this message translates to:
  /// **'What\'s inside'**
  String get aboutFeaturesTitle;

  /// About dialog text.
  ///
  /// In en, this message translates to:
  /// **'Prayer times & Adhan'**
  String get aboutFeaturePrayerTitle;

  /// About dialog text.
  ///
  /// In en, this message translates to:
  /// **'Accurate times for your location, with full-screen Adhan alarms.'**
  String get aboutFeaturePrayerBody;

  /// About dialog text.
  ///
  /// In en, this message translates to:
  /// **'Qibla direction'**
  String get aboutFeatureQiblaTitle;

  /// About dialog text.
  ///
  /// In en, this message translates to:
  /// **'A compass pointing to the Kaaba wherever you are.'**
  String get aboutFeatureQiblaBody;

  /// About dialog text.
  ///
  /// In en, this message translates to:
  /// **'Read the Quran'**
  String get aboutFeatureQuranTitle;

  /// About dialog text.
  ///
  /// In en, this message translates to:
  /// **'All 114 surahs, with bookmarks to pick up where you left off.'**
  String get aboutFeatureQuranBody;

  /// About dialog text.
  ///
  /// In en, this message translates to:
  /// **'Digital Tasbih'**
  String get aboutFeatureTasbihTitle;

  /// About dialog text.
  ///
  /// In en, this message translates to:
  /// **'Count your dhikr with a single tap.'**
  String get aboutFeatureTasbihBody;

  /// About dialog text.
  ///
  /// In en, this message translates to:
  /// **'99 Names & Islamic calendar'**
  String get aboutFeatureNamesTitle;

  /// About dialog text.
  ///
  /// In en, this message translates to:
  /// **'Asma ul-Husna, Hijri dates and Islamic holidays.'**
  String get aboutFeatureNamesBody;

  /// About dialog text.
  ///
  /// In en, this message translates to:
  /// **'Daily reminders & streaks'**
  String get aboutFeatureReminderTitle;

  /// About dialog text.
  ///
  /// In en, this message translates to:
  /// **'A hadith every day and streaks that help you stay consistent.'**
  String get aboutFeatureReminderBody;

  /// No description provided for @prayerTracker.
  ///
  /// In en, this message translates to:
  /// **'Prayer Tracker'**
  String get prayerTracker;

  /// No description provided for @prayerTrackerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Mark prayers once prayed'**
  String get prayerTrackerSubtitle;

  /// No description provided for @prayedToday.
  ///
  /// In en, this message translates to:
  /// **'{count}/5 prayed today'**
  String prayedToday(int count);

  /// No description provided for @markAsPrayed.
  ///
  /// In en, this message translates to:
  /// **'Mark {prayer} as prayed'**
  String markAsPrayed(String prayer);

  /// No description provided for @prayerNotYetTime.
  ///
  /// In en, this message translates to:
  /// **'{prayer} has not started yet'**
  String prayerNotYetTime(String prayer);

  /// Home hint under today's prayer progress: tapping a prayer dot on the banner timeline marks it as prayed.
  ///
  /// In en, this message translates to:
  /// **'Tap a prayer time above to mark it'**
  String get tapTimelineToMark;

  /// No description provided for @prayedHasanat.
  ///
  /// In en, this message translates to:
  /// **'{prayer} marked as prayed (+10 hasanat)'**
  String prayedHasanat(String prayer);

  /// No description provided for @streakDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No streak yet} =1{1-day streak} other{{count}-day streak}}'**
  String streakDays(int count);

  /// No description provided for @completionRate.
  ///
  /// In en, this message translates to:
  /// **'Completion'**
  String get completionRate;

  /// No description provided for @totalPrayersLogged.
  ///
  /// In en, this message translates to:
  /// **'Prayers logged'**
  String get totalPrayersLogged;

  /// No description provided for @todayPrayers.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get todayPrayers;

  /// No description provided for @fullDayStreakHint.
  ///
  /// In en, this message translates to:
  /// **'A streak counts days with all five prayers marked.'**
  String get fullDayStreakHint;

  /// Paywall text.
  ///
  /// In en, this message translates to:
  /// **'Quran Pro Premium'**
  String get paywallTitle;

  /// Paywall text.
  ///
  /// In en, this message translates to:
  /// **'Focus fully on your worship, with no ads in the way.'**
  String get paywallSubtitle;

  /// Paywall text.
  ///
  /// In en, this message translates to:
  /// **'Choose your plan'**
  String get paywallChoosePlan;

  /// Paywall purchase button.
  ///
  /// In en, this message translates to:
  /// **'Continue · {price}'**
  String paywallContinue(String price);

  /// Paywall text.
  ///
  /// In en, this message translates to:
  /// **'One-time payment. Not a subscription.'**
  String get paywallOneTimeNote;

  /// Paywall text.
  ///
  /// In en, this message translates to:
  /// **'No ads on any screen'**
  String get paywallBenefitNoAds;

  /// Paywall text.
  ///
  /// In en, this message translates to:
  /// **'Read the Quran and pray without interruptions'**
  String get paywallBenefitFocus;

  /// Paywall text.
  ///
  /// In en, this message translates to:
  /// **'Pay once, keep it forever'**
  String get paywallBenefitLifetime;

  /// Paywall text.
  ///
  /// In en, this message translates to:
  /// **'Support future updates of Quran Pro'**
  String get paywallBenefitSupport;

  /// Paywall text.
  ///
  /// In en, this message translates to:
  /// **'Lifetime'**
  String get paywallLifetime;

  /// No description provided for @periodModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Period mode'**
  String get periodModeTitle;

  /// No description provided for @periodModeOff.
  ///
  /// In en, this message translates to:
  /// **'Pause tracking on days you do not pray. Your streak is kept.'**
  String get periodModeOff;

  /// No description provided for @periodModeOn.
  ///
  /// In en, this message translates to:
  /// **'On since {date}. These days do not break your streak.'**
  String periodModeOn(String date);

  /// No description provided for @periodExcusedDay.
  ///
  /// In en, this message translates to:
  /// **'Excused'**
  String get periodExcusedDay;

  /// No description provided for @periodLongPressHint.
  ///
  /// In en, this message translates to:
  /// **'Long-press a date to mark it as an excused day.'**
  String get periodLongPressHint;

  /// No description provided for @fridayReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Jumu\'ah Mubarak'**
  String get fridayReminderTitle;

  /// No description provided for @fridayReminderBody.
  ///
  /// In en, this message translates to:
  /// **'It\'s Friday: get ready for Jumu\'ah and read Surah Al-Kahf.'**
  String get fridayReminderBody;

  /// No description provided for @fridayReminderSetting.
  ///
  /// In en, this message translates to:
  /// **'Friday reminder'**
  String get fridayReminderSetting;

  /// No description provided for @fridayReminderSettingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Jumu\'ah and Surah Al-Kahf, Friday 10:00'**
  String get fridayReminderSettingSubtitle;

  /// No description provided for @azkarMorning.
  ///
  /// In en, this message translates to:
  /// **'Morning azkar'**
  String get azkarMorning;

  /// No description provided for @azkarEvening.
  ///
  /// In en, this message translates to:
  /// **'Evening azkar'**
  String get azkarEvening;

  /// No description provided for @azkarMorningReminderBody.
  ///
  /// In en, this message translates to:
  /// **'Start your day with the morning remembrance.'**
  String get azkarMorningReminderBody;

  /// No description provided for @azkarEveningReminderBody.
  ///
  /// In en, this message translates to:
  /// **'Time for the evening remembrance.'**
  String get azkarEveningReminderBody;

  /// No description provided for @azkarReminderSetting.
  ///
  /// In en, this message translates to:
  /// **'Azkar reminders'**
  String get azkarReminderSetting;

  /// No description provided for @azkarReminderSettingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Morning 7:00 and evening 17:00'**
  String get azkarReminderSettingSubtitle;

  /// No description provided for @islamicRemindersChannel.
  ///
  /// In en, this message translates to:
  /// **'Islamic reminders'**
  String get islamicRemindersChannel;

  /// No description provided for @addHomeWidget.
  ///
  /// In en, this message translates to:
  /// **'Add home screen widget'**
  String get addHomeWidget;

  /// No description provided for @addHomeWidgetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Next prayer and countdown at a glance'**
  String get addHomeWidgetSubtitle;

  /// No description provided for @addHomeWidgetUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Your launcher can\'t add widgets from the app. Long-press the home screen, open Widgets and pick Quran Pro.'**
  String get addHomeWidgetUnsupported;

  /// No description provided for @countdownNotification.
  ///
  /// In en, this message translates to:
  /// **'Countdown in notifications'**
  String get countdownNotification;

  /// No description provided for @countdownNotificationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep the next prayer and time left in the notification bar'**
  String get countdownNotificationSubtitle;

  /// No description provided for @azkarTitle.
  ///
  /// In en, this message translates to:
  /// **'Duas & Azkar'**
  String get azkarTitle;

  /// No description provided for @azkarSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Daily remembrance from Hisn al-Muslim'**
  String get azkarSubtitle;

  /// No description provided for @azkarCount.
  ///
  /// In en, this message translates to:
  /// **'{count} azkar'**
  String azkarCount(int count);

  /// No description provided for @azkarRepeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat {count}×'**
  String azkarRepeat(int count);

  /// No description provided for @azkarTapToCount.
  ///
  /// In en, this message translates to:
  /// **'Tap the card to count'**
  String get azkarTapToCount;

  /// No description provided for @azkarDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get azkarDone;

  /// No description provided for @azkarAllDone.
  ///
  /// In en, this message translates to:
  /// **'All done. May Allah accept it from you.'**
  String get azkarAllDone;

  /// No description provided for @azkarReset.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get azkarReset;

  /// No description provided for @azkarSource.
  ///
  /// In en, this message translates to:
  /// **'Source: {source}'**
  String azkarSource(String source);

  /// No description provided for @azkarCatMorning.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get azkarCatMorning;

  /// No description provided for @azkarCatEvening.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get azkarCatEvening;

  /// No description provided for @azkarCatAfterPrayer.
  ///
  /// In en, this message translates to:
  /// **'After prayer'**
  String get azkarCatAfterPrayer;

  /// No description provided for @azkarCatSleep.
  ///
  /// In en, this message translates to:
  /// **'Before sleep'**
  String get azkarCatSleep;

  /// No description provided for @azkarCatWaking.
  ///
  /// In en, this message translates to:
  /// **'On waking up'**
  String get azkarCatWaking;

  /// No description provided for @azkarCatAdhan.
  ///
  /// In en, this message translates to:
  /// **'Adhan'**
  String get azkarCatAdhan;

  /// No description provided for @azkarCatWudu.
  ///
  /// In en, this message translates to:
  /// **'Wudu'**
  String get azkarCatWudu;

  /// No description provided for @azkarCatMosque.
  ///
  /// In en, this message translates to:
  /// **'Mosque'**
  String get azkarCatMosque;

  /// No description provided for @azkarCatHome.
  ///
  /// In en, this message translates to:
  /// **'Leaving & entering home'**
  String get azkarCatHome;

  /// No description provided for @azkarCatFood.
  ///
  /// In en, this message translates to:
  /// **'Eating'**
  String get azkarCatFood;

  /// No description provided for @azkarCatTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get azkarCatTravel;

  /// No description provided for @azkarCatDistress.
  ///
  /// In en, this message translates to:
  /// **'Anxiety & distress'**
  String get azkarCatDistress;

  /// No description provided for @azkarCatForgiveness.
  ///
  /// In en, this message translates to:
  /// **'Seeking forgiveness'**
  String get azkarCatForgiveness;

  /// No description provided for @azkarCatPraise.
  ///
  /// In en, this message translates to:
  /// **'Glorifying Allah'**
  String get azkarCatPraise;

  /// No description provided for @widgetPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Prayer times on your home screen'**
  String get widgetPromptTitle;

  /// No description provided for @widgetPromptBody.
  ///
  /// In en, this message translates to:
  /// **'See the next prayer and a live countdown without opening the app.'**
  String get widgetPromptBody;

  /// No description provided for @widgetPromptAdd.
  ///
  /// In en, this message translates to:
  /// **'Add widget'**
  String get widgetPromptAdd;

  /// No description provided for @widgetPromptLater.
  ///
  /// In en, this message translates to:
  /// **'Maybe later'**
  String get widgetPromptLater;

  /// No description provided for @khatmTitle.
  ///
  /// In en, this message translates to:
  /// **'Khatm planner'**
  String get khatmTitle;

  /// No description provided for @khatmSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Finish the whole Quran on schedule'**
  String get khatmSubtitle;

  /// No description provided for @khatmChoosePlan.
  ///
  /// In en, this message translates to:
  /// **'Finish the Quran in'**
  String get khatmChoosePlan;

  /// No description provided for @khatmDays.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String khatmDays(int days);

  /// No description provided for @khatmStart.
  ///
  /// In en, this message translates to:
  /// **'Start plan'**
  String get khatmStart;

  /// No description provided for @khatmToday.
  ///
  /// In en, this message translates to:
  /// **'Today\'s reading'**
  String get khatmToday;

  /// No description provided for @khatmPages.
  ///
  /// In en, this message translates to:
  /// **'Pages {from} – {to}'**
  String khatmPages(int from, int to);

  /// No description provided for @khatmMarkDone.
  ///
  /// In en, this message translates to:
  /// **'I read today\'s portion'**
  String get khatmMarkDone;

  /// No description provided for @khatmTodayDone.
  ///
  /// In en, this message translates to:
  /// **'Today\'s portion is done'**
  String get khatmTodayDone;

  /// No description provided for @khatmProgress.
  ///
  /// In en, this message translates to:
  /// **'{page} / 604 pages'**
  String khatmProgress(int page);

  /// No description provided for @khatmDaysLeft.
  ///
  /// In en, this message translates to:
  /// **'{days} days left'**
  String khatmDaysLeft(int days);

  /// No description provided for @khatmCurrentPage.
  ///
  /// In en, this message translates to:
  /// **'Pages read'**
  String get khatmCurrentPage;

  /// No description provided for @khatmFinished.
  ///
  /// In en, this message translates to:
  /// **'You finished the Quran! May Allah accept it.'**
  String get khatmFinished;

  /// No description provided for @khatmStartAgain.
  ///
  /// In en, this message translates to:
  /// **'Start a new khatm'**
  String get khatmStartAgain;

  /// No description provided for @khatmCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed khatms: {count}'**
  String khatmCompleted(int count);

  /// No description provided for @khatmChangePlan.
  ///
  /// In en, this message translates to:
  /// **'Change plan'**
  String get khatmChangePlan;

  /// No description provided for @qadaTitle.
  ///
  /// In en, this message translates to:
  /// **'Qada prayers'**
  String get qadaTitle;

  /// No description provided for @qadaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track missed prayers to make up'**
  String get qadaSubtitle;

  /// No description provided for @qadaOwedTotal.
  ///
  /// In en, this message translates to:
  /// **'{count} prayers to make up'**
  String qadaOwedTotal(int count);

  /// No description provided for @qadaMadeUp.
  ///
  /// In en, this message translates to:
  /// **'{count} made up'**
  String qadaMadeUp(int count);

  /// No description provided for @qadaMakeUp.
  ///
  /// In en, this message translates to:
  /// **'Made up one'**
  String get qadaMakeUp;

  /// No description provided for @qadaEstimate.
  ///
  /// In en, this message translates to:
  /// **'Add missed days'**
  String get qadaEstimate;

  /// No description provided for @qadaEstimateHint.
  ///
  /// In en, this message translates to:
  /// **'Adds one of each prayer per day'**
  String get qadaEstimateHint;

  /// No description provided for @qadaDaysField.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get qadaDaysField;

  /// No description provided for @qadaAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get qadaAdd;

  /// No description provided for @khatmPerDay.
  ///
  /// In en, this message translates to:
  /// **'About {pages} pages a day'**
  String khatmPerDay(int pages);

  /// No description provided for @zakatTitle.
  ///
  /// In en, this message translates to:
  /// **'Zakat calculator'**
  String get zakatTitle;

  /// No description provided for @zakatSubtitle.
  ///
  /// In en, this message translates to:
  /// **'2.5% of savings above the nisab'**
  String get zakatSubtitle;

  /// No description provided for @zakatAssets.
  ///
  /// In en, this message translates to:
  /// **'What you own'**
  String get zakatAssets;

  /// No description provided for @zakatCash.
  ///
  /// In en, this message translates to:
  /// **'Cash & bank balances'**
  String get zakatCash;

  /// No description provided for @zakatGoldGrams.
  ///
  /// In en, this message translates to:
  /// **'Gold (grams)'**
  String get zakatGoldGrams;

  /// No description provided for @zakatSilverGrams.
  ///
  /// In en, this message translates to:
  /// **'Silver (grams)'**
  String get zakatSilverGrams;

  /// No description provided for @zakatInvestments.
  ///
  /// In en, this message translates to:
  /// **'Investments & trade goods'**
  String get zakatInvestments;

  /// No description provided for @zakatReceivables.
  ///
  /// In en, this message translates to:
  /// **'Money owed to you'**
  String get zakatReceivables;

  /// No description provided for @zakatDebts.
  ///
  /// In en, this message translates to:
  /// **'Debts due now'**
  String get zakatDebts;

  /// No description provided for @zakatPrices.
  ///
  /// In en, this message translates to:
  /// **'Today\'s prices (per gram)'**
  String get zakatPrices;

  /// No description provided for @zakatGoldPrice.
  ///
  /// In en, this message translates to:
  /// **'Gold price'**
  String get zakatGoldPrice;

  /// No description provided for @zakatSilverPrice.
  ///
  /// In en, this message translates to:
  /// **'Silver price'**
  String get zakatSilverPrice;

  /// No description provided for @zakatNisabBasis.
  ///
  /// In en, this message translates to:
  /// **'Nisab based on'**
  String get zakatNisabBasis;

  /// No description provided for @zakatGoldNisab.
  ///
  /// In en, this message translates to:
  /// **'Gold (85 g)'**
  String get zakatGoldNisab;

  /// No description provided for @zakatSilverNisab.
  ///
  /// In en, this message translates to:
  /// **'Silver (595 g)'**
  String get zakatSilverNisab;

  /// No description provided for @zakatNetWealth.
  ///
  /// In en, this message translates to:
  /// **'Zakatable wealth'**
  String get zakatNetWealth;

  /// No description provided for @zakatNisab.
  ///
  /// In en, this message translates to:
  /// **'Nisab'**
  String get zakatNisab;

  /// No description provided for @zakatDue.
  ///
  /// In en, this message translates to:
  /// **'Zakat due'**
  String get zakatDue;

  /// No description provided for @zakatBelowNisab.
  ///
  /// In en, this message translates to:
  /// **'Below the nisab: no zakat is due.'**
  String get zakatBelowNisab;

  /// No description provided for @zakatNeedPrice.
  ///
  /// In en, this message translates to:
  /// **'Enter the price of gold or silver to work out the nisab.'**
  String get zakatNeedPrice;

  /// No description provided for @zakatDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Zakat is due on wealth held for a full lunar year. For special cases, ask a scholar.'**
  String get zakatDisclaimer;

  /// No description provided for @ramadanTitle.
  ///
  /// In en, this message translates to:
  /// **'Ramadan'**
  String get ramadanTitle;

  /// No description provided for @ramadanSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Suhoor, iftar and your fasts'**
  String get ramadanSubtitle;

  /// No description provided for @ramadanDaysUntil.
  ///
  /// In en, this message translates to:
  /// **'{days} days until Ramadan'**
  String ramadanDaysUntil(int days);

  /// No description provided for @ramadanDayOf.
  ///
  /// In en, this message translates to:
  /// **'Day {day} of Ramadan'**
  String ramadanDayOf(int day);

  /// No description provided for @ramadanSuhoorEnds.
  ///
  /// In en, this message translates to:
  /// **'Suhoor ends'**
  String get ramadanSuhoorEnds;

  /// No description provided for @ramadanIftar.
  ///
  /// In en, this message translates to:
  /// **'Iftar'**
  String get ramadanIftar;

  /// No description provided for @ramadanUntilIftar.
  ///
  /// In en, this message translates to:
  /// **'Until iftar'**
  String get ramadanUntilIftar;

  /// No description provided for @ramadanUntilSuhoor.
  ///
  /// In en, this message translates to:
  /// **'Until suhoor ends'**
  String get ramadanUntilSuhoor;

  /// No description provided for @ramadanFastLog.
  ///
  /// In en, this message translates to:
  /// **'My fasts'**
  String get ramadanFastLog;

  /// No description provided for @ramadanFastCount.
  ///
  /// In en, this message translates to:
  /// **'{count} / {total} days fasted'**
  String ramadanFastCount(int count, int total);

  /// No description provided for @ramadanFastHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a day to mark it fasted.'**
  String get ramadanFastHint;

  /// No description provided for @ramadanSuhoorReminder.
  ///
  /// In en, this message translates to:
  /// **'Suhoor reminder'**
  String get ramadanSuhoorReminder;

  /// No description provided for @ramadanSuhoorReminderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'45 minutes before Fajr, during Ramadan'**
  String get ramadanSuhoorReminderSubtitle;

  /// No description provided for @ramadanSuhoorNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Time for suhoor'**
  String get ramadanSuhoorNotificationTitle;

  /// No description provided for @ramadanSuhoorNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Fajr is at {time}. Eat and drink before then.'**
  String ramadanSuhoorNotificationBody(String time);

  /// No description provided for @ramadanNeedLocation.
  ///
  /// In en, this message translates to:
  /// **'Prayer times are needed for suhoor and iftar.'**
  String get ramadanNeedLocation;

  /// No description provided for @ramadanDuaIftar.
  ///
  /// In en, this message translates to:
  /// **'Dua at iftar'**
  String get ramadanDuaIftar;

  /// No description provided for @azkarCatIftar.
  ///
  /// In en, this message translates to:
  /// **'Breaking the fast'**
  String get azkarCatIftar;

  /// No description provided for @azkarCatQForgiveness.
  ///
  /// In en, this message translates to:
  /// **'Forgiveness'**
  String get azkarCatQForgiveness;

  /// No description provided for @azkarCatQRepentance.
  ///
  /// In en, this message translates to:
  /// **'Repentance'**
  String get azkarCatQRepentance;

  /// No description provided for @azkarCatQMercy.
  ///
  /// In en, this message translates to:
  /// **'Mercy'**
  String get azkarCatQMercy;

  /// No description provided for @azkarCatQReverence.
  ///
  /// In en, this message translates to:
  /// **'Steadfast faith'**
  String get azkarCatQReverence;

  /// No description provided for @azkarCatQFamily.
  ///
  /// In en, this message translates to:
  /// **'Spouse & children'**
  String get azkarCatQFamily;

  /// No description provided for @azkarCatQParents.
  ///
  /// In en, this message translates to:
  /// **'Parents'**
  String get azkarCatQParents;

  /// No description provided for @azkarCatQPatience.
  ///
  /// In en, this message translates to:
  /// **'Patience & hardship'**
  String get azkarCatQPatience;

  /// No description provided for @azkarCatQJustice.
  ///
  /// In en, this message translates to:
  /// **'Justice & protection'**
  String get azkarCatQJustice;

  /// No description provided for @azkarCatQRizq.
  ///
  /// In en, this message translates to:
  /// **'Provision (rizq)'**
  String get azkarCatQRizq;

  /// No description provided for @azkarCatQKnowledge.
  ///
  /// In en, this message translates to:
  /// **'Knowledge'**
  String get azkarCatQKnowledge;

  /// No description provided for @azkarCatQDaily.
  ///
  /// In en, this message translates to:
  /// **'Everyday duas'**
  String get azkarCatQDaily;

  /// No description provided for @azkarQuranDuas.
  ///
  /// In en, this message translates to:
  /// **'Duas from the Quran'**
  String get azkarQuranDuas;

  /// No description provided for @azkarQuranDuasNote.
  ///
  /// In en, this message translates to:
  /// **'Supplications of the prophets and believers, word for word from the Quran.'**
  String get azkarQuranDuasNote;

  /// No description provided for @verseOfTheDay.
  ///
  /// In en, this message translates to:
  /// **'Ayah of the day'**
  String get verseOfTheDay;

  /// No description provided for @shortcutsNow.
  ///
  /// In en, this message translates to:
  /// **'For now'**
  String get shortcutsNow;

  /// No description provided for @shortcutKhatmToday.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Quran reading'**
  String get shortcutKhatmToday;

  /// No description provided for @shortcutStartKhatm.
  ///
  /// In en, this message translates to:
  /// **'Plan a khatm'**
  String get shortcutStartKhatm;

  /// No description provided for @hifzTitle.
  ///
  /// In en, this message translates to:
  /// **'Memorize'**
  String get hifzTitle;

  /// No description provided for @hifzSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Repeat ayahs until they stay with you'**
  String get hifzSubtitle;

  /// No description provided for @hifzRange.
  ///
  /// In en, this message translates to:
  /// **'Ayahs {from} – {to}'**
  String hifzRange(int from, int to);

  /// No description provided for @hifzRepeatEach.
  ///
  /// In en, this message translates to:
  /// **'Repeat each ayah'**
  String get hifzRepeatEach;

  /// No description provided for @hifzRounds.
  ///
  /// In en, this message translates to:
  /// **'Repeat the whole range'**
  String get hifzRounds;

  /// No description provided for @hifzEndless.
  ///
  /// In en, this message translates to:
  /// **'Until I stop'**
  String get hifzEndless;

  /// No description provided for @hifzHideText.
  ///
  /// In en, this message translates to:
  /// **'Hide the Arabic text'**
  String get hifzHideText;

  /// No description provided for @hifzHideTextHint.
  ///
  /// In en, this message translates to:
  /// **'Tap an ayah to check yourself'**
  String get hifzHideTextHint;

  /// No description provided for @hifzStart.
  ///
  /// In en, this message translates to:
  /// **'Start memorizing'**
  String get hifzStart;

  /// No description provided for @hifzStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get hifzStop;

  /// No description provided for @hifzStatus.
  ///
  /// In en, this message translates to:
  /// **'Ayah {ayah} · {rep}/{reps} · round {round}'**
  String hifzStatus(int ayah, int rep, int reps, int round);

  /// No description provided for @hifzTimes.
  ///
  /// In en, this message translates to:
  /// **'{count}×'**
  String hifzTimes(int count);

  /// No description provided for @guideTitle.
  ///
  /// In en, this message translates to:
  /// **'Wudu & Salah guide'**
  String get guideTitle;

  /// No description provided for @guideSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Step by step'**
  String get guideSubtitle;

  /// No description provided for @guideWudu.
  ///
  /// In en, this message translates to:
  /// **'Wudu'**
  String get guideWudu;

  /// No description provided for @guideSalah.
  ///
  /// In en, this message translates to:
  /// **'Salah'**
  String get guideSalah;

  /// No description provided for @guideNote.
  ///
  /// In en, this message translates to:
  /// **'Follows common Sunni practice. Some details differ between schools; follow what you were taught.'**
  String get guideNote;

  /// No description provided for @guideStep.
  ///
  /// In en, this message translates to:
  /// **'Step {n}'**
  String guideStep(int n);

  /// No description provided for @wudu1T.
  ///
  /// In en, this message translates to:
  /// **'Intention and Bismillah'**
  String get wudu1T;

  /// No description provided for @wudu1B.
  ///
  /// In en, this message translates to:
  /// **'Make the intention in your heart to perform wudu, then say Bismillah.'**
  String get wudu1B;

  /// No description provided for @wudu2T.
  ///
  /// In en, this message translates to:
  /// **'Wash the hands'**
  String get wudu2T;

  /// No description provided for @wudu2B.
  ///
  /// In en, this message translates to:
  /// **'Wash both hands up to the wrists three times, between the fingers too.'**
  String get wudu2B;

  /// No description provided for @wudu3T.
  ///
  /// In en, this message translates to:
  /// **'Rinse the mouth'**
  String get wudu3T;

  /// No description provided for @wudu3B.
  ///
  /// In en, this message translates to:
  /// **'Take water into the mouth, swirl it and spit it out, three times.'**
  String get wudu3B;

  /// No description provided for @wudu4T.
  ///
  /// In en, this message translates to:
  /// **'Rinse the nose'**
  String get wudu4T;

  /// No description provided for @wudu4B.
  ///
  /// In en, this message translates to:
  /// **'Sniff water into the nose with the right hand and blow it out with the left, three times.'**
  String get wudu4B;

  /// No description provided for @wudu5T.
  ///
  /// In en, this message translates to:
  /// **'Wash the face'**
  String get wudu5T;

  /// No description provided for @wudu5B.
  ///
  /// In en, this message translates to:
  /// **'Wash the whole face, from the hairline to the chin and from ear to ear, three times.'**
  String get wudu5B;

  /// No description provided for @wudu6T.
  ///
  /// In en, this message translates to:
  /// **'Wash the arms'**
  String get wudu6T;

  /// No description provided for @wudu6B.
  ///
  /// In en, this message translates to:
  /// **'Wash the right arm from the fingertips up to and including the elbow three times, then the left.'**
  String get wudu6B;

  /// No description provided for @wudu7T.
  ///
  /// In en, this message translates to:
  /// **'Wipe the head'**
  String get wudu7T;

  /// No description provided for @wudu7B.
  ///
  /// In en, this message translates to:
  /// **'With wet hands, wipe the head from the front to the back and back again, once.'**
  String get wudu7B;

  /// No description provided for @wudu8T.
  ///
  /// In en, this message translates to:
  /// **'Wipe the ears'**
  String get wudu8T;

  /// No description provided for @wudu8B.
  ///
  /// In en, this message translates to:
  /// **'Wipe the inside of the ears with the index fingers and the back with the thumbs, once.'**
  String get wudu8B;

  /// No description provided for @wudu9T.
  ///
  /// In en, this message translates to:
  /// **'Wash the feet'**
  String get wudu9T;

  /// No description provided for @wudu9B.
  ///
  /// In en, this message translates to:
  /// **'Wash the right foot up to and including the ankle three times, between the toes too, then the left.'**
  String get wudu9B;

  /// No description provided for @wudu10T.
  ///
  /// In en, this message translates to:
  /// **'Dua after wudu'**
  String get wudu10T;

  /// No description provided for @wudu10B.
  ///
  /// In en, this message translates to:
  /// **'Bear witness and ask Allah to purify you.'**
  String get wudu10B;

  /// No description provided for @salah1T.
  ///
  /// In en, this message translates to:
  /// **'Face the Qibla'**
  String get salah1T;

  /// No description provided for @salah1B.
  ///
  /// In en, this message translates to:
  /// **'Stand facing the Qibla with wudu and make the intention for the prayer in your heart.'**
  String get salah1B;

  /// No description provided for @salah2T.
  ///
  /// In en, this message translates to:
  /// **'Opening takbir'**
  String get salah2T;

  /// No description provided for @salah2B.
  ///
  /// In en, this message translates to:
  /// **'Raise your hands and say Allahu Akbar to begin.'**
  String get salah2B;

  /// No description provided for @salah3T.
  ///
  /// In en, this message translates to:
  /// **'Standing and recitation'**
  String get salah3T;

  /// No description provided for @salah3B.
  ///
  /// In en, this message translates to:
  /// **'Place the right hand over the left. Recite Surah Al-Fatiha, then another surah or some ayahs.'**
  String get salah3B;

  /// No description provided for @salah4T.
  ///
  /// In en, this message translates to:
  /// **'Bowing (rukoo)'**
  String get salah4T;

  /// No description provided for @salah4B.
  ///
  /// In en, this message translates to:
  /// **'Say Allahu Akbar and bow with the back straight and hands on the knees.'**
  String get salah4B;

  /// No description provided for @salah5T.
  ///
  /// In en, this message translates to:
  /// **'Rising from rukoo'**
  String get salah5T;

  /// No description provided for @salah5B.
  ///
  /// In en, this message translates to:
  /// **'Rise to standing while saying the first phrase, then the second once upright.'**
  String get salah5B;

  /// No description provided for @salah6T.
  ///
  /// In en, this message translates to:
  /// **'Prostration (sujood)'**
  String get salah6T;

  /// No description provided for @salah6B.
  ///
  /// In en, this message translates to:
  /// **'Say Allahu Akbar and prostrate on forehead and nose, both palms, both knees and the toes.'**
  String get salah6B;

  /// No description provided for @salah7T.
  ///
  /// In en, this message translates to:
  /// **'Sitting between the prostrations'**
  String get salah7T;

  /// No description provided for @salah7B.
  ///
  /// In en, this message translates to:
  /// **'Say Allahu Akbar, sit up briefly, then make a second sujood the same way. That completes one rak\'ah.'**
  String get salah7B;

  /// No description provided for @salah8T.
  ///
  /// In en, this message translates to:
  /// **'Tashahhud'**
  String get salah8T;

  /// No description provided for @salah8B.
  ///
  /// In en, this message translates to:
  /// **'After every second rak\'ah, sit and recite the tashahhud.'**
  String get salah8B;

  /// No description provided for @salah9T.
  ///
  /// In en, this message translates to:
  /// **'Blessings on the Prophet'**
  String get salah9T;

  /// No description provided for @salah9B.
  ///
  /// In en, this message translates to:
  /// **'In the final sitting, after the tashahhud, send blessings on the Prophet ﷺ.'**
  String get salah9B;

  /// No description provided for @salah10T.
  ///
  /// In en, this message translates to:
  /// **'Closing salam'**
  String get salah10T;

  /// No description provided for @salah10B.
  ///
  /// In en, this message translates to:
  /// **'Turn your face to the right and then to the left, saying As-salamu alaykum wa rahmatullah each time.'**
  String get salah10B;

  /// No description provided for @salahRakahs.
  ///
  /// In en, this message translates to:
  /// **'Obligatory rak\'ahs: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4'**
  String get salahRakahs;

  /// No description provided for @prayerDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'{prayer} done'**
  String prayerDoneTitle(String prayer);

  /// No description provided for @prayerDoneAccept.
  ///
  /// In en, this message translates to:
  /// **'May Allah accept your prayer'**
  String get prayerDoneAccept;

  /// No description provided for @prayerDoneToday.
  ///
  /// In en, this message translates to:
  /// **'Today: {count}/5 prayers'**
  String prayerDoneToday(int count);

  /// No description provided for @prayerDoneAllFive.
  ///
  /// In en, this message translates to:
  /// **'All five prayers done today!'**
  String get prayerDoneAllFive;

  /// No description provided for @prayerDoneHasanat.
  ///
  /// In en, this message translates to:
  /// **'+{count} hasanat'**
  String prayerDoneHasanat(int count);

  /// No description provided for @prayerDoneContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get prayerDoneContinue;

  /// No description provided for @prayerDoneDouble.
  ///
  /// In en, this message translates to:
  /// **'x2 · Watch an ad'**
  String get prayerDoneDouble;

  /// No description provided for @prayerDoneDoubled.
  ///
  /// In en, this message translates to:
  /// **'Doubled!'**
  String get prayerDoneDoubled;

  /// No description provided for @alarmStop.
  ///
  /// In en, this message translates to:
  /// **'STOP'**
  String get alarmStop;

  /// No description provided for @alarmSwipeHint.
  ///
  /// In en, this message translates to:
  /// **'Swipe up or down to stop'**
  String get alarmSwipeHint;

  /// No description provided for @alarmOpenApp.
  ///
  /// In en, this message translates to:
  /// **'Open app'**
  String get alarmOpenApp;

  /// No description provided for @alarmPrayNow.
  ///
  /// In en, this message translates to:
  /// **'Pray now'**
  String get alarmPrayNow;

  /// No description provided for @alarmReadQuran.
  ///
  /// In en, this message translates to:
  /// **'Quran'**
  String get alarmReadQuran;

  /// No description provided for @alarmQiblaDirection.
  ///
  /// In en, this message translates to:
  /// **'Qibla direction'**
  String get alarmQiblaDirection;

  /// No description provided for @alarmMute.
  ///
  /// In en, this message translates to:
  /// **'Mute athan'**
  String get alarmMute;

  /// No description provided for @alarmUnmute.
  ///
  /// In en, this message translates to:
  /// **'Unmute athan'**
  String get alarmUnmute;

  /// No description provided for @splashAdsNotice.
  ///
  /// In en, this message translates to:
  /// **'This action may contain ads'**
  String get splashAdsNotice;

  /// No description provided for @azkarReminderAfterPrayers.
  ///
  /// In en, this message translates to:
  /// **'After {fajr} and after {asr}'**
  String azkarReminderAfterPrayers(String fajr, String asr);

  /// No description provided for @azkarDoneToday.
  ///
  /// In en, this message translates to:
  /// **'Done today'**
  String get azkarDoneToday;

  /// No description provided for @skinsTitle.
  ///
  /// In en, this message translates to:
  /// **'Skins'**
  String get skinsTitle;

  /// No description provided for @skinsSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'App skins and tasbih beads'**
  String get skinsSettingsSubtitle;

  /// No description provided for @skinsTabApp.
  ///
  /// In en, this message translates to:
  /// **'App skin'**
  String get skinsTabApp;

  /// No description provided for @skinsTabBeads.
  ///
  /// In en, this message translates to:
  /// **'Tasbih beads'**
  String get skinsTabBeads;

  /// No description provided for @skinEmerald.
  ///
  /// In en, this message translates to:
  /// **'Emerald'**
  String get skinEmerald;

  /// No description provided for @skinEmeraldDesc.
  ///
  /// In en, this message translates to:
  /// **'Deep emerald with soft gold'**
  String get skinEmeraldDesc;

  /// No description provided for @skinDesert.
  ///
  /// In en, this message translates to:
  /// **'Desert Dusk'**
  String get skinDesert;

  /// No description provided for @skinDesertDesc.
  ///
  /// In en, this message translates to:
  /// **'Warm sand, amber light, dunes'**
  String get skinDesertDesc;

  /// No description provided for @skinMedina.
  ///
  /// In en, this message translates to:
  /// **'Medina Night'**
  String get skinMedina;

  /// No description provided for @skinMedinaDesc.
  ///
  /// In en, this message translates to:
  /// **'Midnight indigo, crescent and stars'**
  String get skinMedinaDesc;

  /// No description provided for @skinAndalus.
  ///
  /// In en, this message translates to:
  /// **'Andalus Ruby'**
  String get skinAndalus;

  /// No description provided for @skinAndalusDesc.
  ///
  /// In en, this message translates to:
  /// **'Burgundy and rose gold under horseshoe arches'**
  String get skinAndalusDesc;

  /// No description provided for @skinIsfahan.
  ///
  /// In en, this message translates to:
  /// **'Isfahan Tiles'**
  String get skinIsfahan;

  /// No description provided for @skinIsfahanDesc.
  ///
  /// In en, this message translates to:
  /// **'Turquoise tilework with eight-pointed stars'**
  String get skinIsfahanDesc;

  /// No description provided for @skinAmethyst.
  ///
  /// In en, this message translates to:
  /// **'Amethyst'**
  String get skinAmethyst;

  /// No description provided for @skinAmethystDesc.
  ///
  /// In en, this message translates to:
  /// **'Violet night with interlaced circles'**
  String get skinAmethystDesc;

  /// No description provided for @skinOnyxGold.
  ///
  /// In en, this message translates to:
  /// **'Onyx & Gold'**
  String get skinOnyxGold;

  /// No description provided for @skinOnyxGoldDesc.
  ///
  /// In en, this message translates to:
  /// **'Jet black, pure gold lattice and frame'**
  String get skinOnyxGoldDesc;

  /// No description provided for @skinRamadan.
  ///
  /// In en, this message translates to:
  /// **'Ramadan Night'**
  String get skinRamadan;

  /// No description provided for @skinRamadanDesc.
  ///
  /// In en, this message translates to:
  /// **'Royal blue, golden lanterns, domes and crescent'**
  String get skinRamadanDesc;

  /// No description provided for @beadWood.
  ///
  /// In en, this message translates to:
  /// **'Agarwood'**
  String get beadWood;

  /// No description provided for @beadJade.
  ///
  /// In en, this message translates to:
  /// **'Green Jade'**
  String get beadJade;

  /// No description provided for @beadOnyx.
  ///
  /// In en, this message translates to:
  /// **'Black Onyx'**
  String get beadOnyx;

  /// No description provided for @beadLapis.
  ///
  /// In en, this message translates to:
  /// **'Lapis Lazuli'**
  String get beadLapis;

  /// No description provided for @beadCarnelian.
  ///
  /// In en, this message translates to:
  /// **'Red Carnelian'**
  String get beadCarnelian;

  /// No description provided for @beadPearl.
  ///
  /// In en, this message translates to:
  /// **'Pearl'**
  String get beadPearl;

  /// No description provided for @beadAmethyst.
  ///
  /// In en, this message translates to:
  /// **'Amethyst'**
  String get beadAmethyst;

  /// No description provided for @beadTurquoise.
  ///
  /// In en, this message translates to:
  /// **'Turquoise'**
  String get beadTurquoise;

  /// No description provided for @beadTigersEye.
  ///
  /// In en, this message translates to:
  /// **'Tiger\'s Eye'**
  String get beadTigersEye;

  /// No description provided for @beadGolden.
  ///
  /// In en, this message translates to:
  /// **'Golden Filigree'**
  String get beadGolden;

  /// No description provided for @skinInUse.
  ///
  /// In en, this message translates to:
  /// **'In use'**
  String get skinInUse;

  /// No description provided for @skinApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get skinApply;

  /// No description provided for @skinFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get skinFree;

  /// No description provided for @skinLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get skinLocked;

  /// No description provided for @skinUnlockHasanat.
  ///
  /// In en, this message translates to:
  /// **'Reach {count} Hasanat'**
  String skinUnlockHasanat(String count);

  /// No description provided for @beadUnlockDhikr.
  ///
  /// In en, this message translates to:
  /// **'Reach {count} dhikr'**
  String beadUnlockDhikr(String count);

  /// No description provided for @skinWatchAd.
  ///
  /// In en, this message translates to:
  /// **'Watch an ad: try it for 3 days'**
  String get skinWatchAd;

  /// No description provided for @skinPremiumOnly.
  ///
  /// In en, this message translates to:
  /// **'Premium only'**
  String get skinPremiumOnly;

  /// No description provided for @skinGetPremium.
  ///
  /// In en, this message translates to:
  /// **'Unlock forever with Premium'**
  String get skinGetPremium;

  /// No description provided for @skinAdNotReady.
  ///
  /// In en, this message translates to:
  /// **'The ad isn\'t ready yet. Please try again in a moment.'**
  String get skinAdNotReady;

  /// No description provided for @skinUnlockedToast.
  ///
  /// In en, this message translates to:
  /// **'{name} unlocked!'**
  String skinUnlockedToast(String name);

  /// No description provided for @skinYourHasanat.
  ///
  /// In en, this message translates to:
  /// **'Your Hasanat: {count}'**
  String skinYourHasanat(String count);

  /// No description provided for @beadYourDhikr.
  ///
  /// In en, this message translates to:
  /// **'Your dhikr: {count}'**
  String beadYourDhikr(String count);

  /// No description provided for @skinChooseBeads.
  ///
  /// In en, this message translates to:
  /// **'Choose beads'**
  String get skinChooseBeads;

  /// No description provided for @skinTrialLeft.
  ///
  /// In en, this message translates to:
  /// **'Trial · {time} left'**
  String skinTrialLeft(String time);

  /// No description provided for @skinTrialToast.
  ///
  /// In en, this message translates to:
  /// **'{name} unlocked for 3 days'**
  String skinTrialToast(String name);

  /// No description provided for @skinRamadanFreeHint.
  ///
  /// In en, this message translates to:
  /// **'Free every Ramadan'**
  String get skinRamadanFreeHint;

  /// No description provided for @skinsTabFrames.
  ///
  /// In en, this message translates to:
  /// **'Frames'**
  String get skinsTabFrames;

  /// No description provided for @frameHint.
  ///
  /// In en, this message translates to:
  /// **'Frame around the surah title. All free.'**
  String get frameHint;

  /// No description provided for @skinsTabCompass.
  ///
  /// In en, this message translates to:
  /// **'Compass'**
  String get skinsTabCompass;

  /// No description provided for @compassFollowTheme.
  ///
  /// In en, this message translates to:
  /// **'Match theme'**
  String get compassFollowTheme;

  /// No description provided for @compassHint.
  ///
  /// In en, this message translates to:
  /// **'Premium compasses with live effects'**
  String get compassHint;

  /// No description provided for @compassChange.
  ///
  /// In en, this message translates to:
  /// **'Change compass'**
  String get compassChange;

  /// No description provided for @compassCrystalEmerald.
  ///
  /// In en, this message translates to:
  /// **'Crystal Emerald'**
  String get compassCrystalEmerald;

  /// No description provided for @compassBrassFiligree.
  ///
  /// In en, this message translates to:
  /// **'Brass Filigree'**
  String get compassBrassFiligree;

  /// No description provided for @compassMalachite.
  ///
  /// In en, this message translates to:
  /// **'Golden Malachite'**
  String get compassMalachite;

  /// No description provided for @compassIvoryEbony.
  ///
  /// In en, this message translates to:
  /// **'Ivory & Ebony'**
  String get compassIvoryEbony;

  /// No description provided for @compassStainedGlass.
  ///
  /// In en, this message translates to:
  /// **'Stained Glass'**
  String get compassStainedGlass;

  /// No description provided for @compassAstrolabe.
  ///
  /// In en, this message translates to:
  /// **'Astrolabe'**
  String get compassAstrolabe;

  /// No description provided for @frameNone.
  ///
  /// In en, this message translates to:
  /// **'No frame'**
  String get frameNone;

  /// No description provided for @frameCartouche.
  ///
  /// In en, this message translates to:
  /// **'Cartouche'**
  String get frameCartouche;

  /// No description provided for @frameClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic gold'**
  String get frameClassic;

  /// No description provided for @frameMihrab.
  ///
  /// In en, this message translates to:
  /// **'Mihrab arch'**
  String get frameMihrab;

  /// No description provided for @frameOttoman.
  ///
  /// In en, this message translates to:
  /// **'Ottoman'**
  String get frameOttoman;

  /// No description provided for @frameStar.
  ///
  /// In en, this message translates to:
  /// **'Star ends'**
  String get frameStar;

  /// No description provided for @frameVine.
  ///
  /// In en, this message translates to:
  /// **'Vine scroll'**
  String get frameVine;

  /// No description provided for @frameBeads.
  ///
  /// In en, this message translates to:
  /// **'Pearl border'**
  String get frameBeads;

  /// No description provided for @frameRoyal.
  ///
  /// In en, this message translates to:
  /// **'Royal crown'**
  String get frameRoyal;

  /// No description provided for @notificationPermissionNeeded.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications in Settings to get this reminder.'**
  String get notificationPermissionNeeded;

  /// No description provided for @skinLaunchTrialBanner.
  ///
  /// In en, this message translates to:
  /// **'New themes & beads: try them all free for 7 days. {time} left'**
  String skinLaunchTrialBanner(String time);

  /// No description provided for @newBadge.
  ///
  /// In en, this message translates to:
  /// **'NEW'**
  String get newBadge;

  /// No description provided for @iapSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Purchase complete'**
  String get iapSuccessTitle;

  /// No description provided for @iapSuccessBody.
  ///
  /// In en, this message translates to:
  /// **'{product} is now yours. Thank you for supporting the app!'**
  String iapSuccessBody(String product);

  /// No description provided for @iapRestoredTitle.
  ///
  /// In en, this message translates to:
  /// **'Purchase restored'**
  String get iapRestoredTitle;

  /// No description provided for @iapRestoredBody.
  ///
  /// In en, this message translates to:
  /// **'{product} is active again on this device.'**
  String iapRestoredBody(String product);

  /// No description provided for @iapFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Purchase didn\'t go through'**
  String get iapFailedTitle;

  /// No description provided for @iapFailedBody.
  ///
  /// In en, this message translates to:
  /// **'You have not been charged. Check your connection and payment method, then try again.'**
  String get iapFailedBody;

  /// No description provided for @iapUnlockSkins.
  ///
  /// In en, this message translates to:
  /// **'Every theme and tasbih bead unlocked'**
  String get iapUnlockSkins;

  /// No description provided for @iapChooseTheme.
  ///
  /// In en, this message translates to:
  /// **'Choose a theme'**
  String get iapChooseTheme;

  /// No description provided for @hifzGuide.
  ///
  /// In en, this message translates to:
  /// **'Tap here to memorize: repeat ayahs and hide the text to test yourself'**
  String get hifzGuide;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get gotIt;

  /// No description provided for @skinWatchAdDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Watch an ad: try it for 1 day} other{Watch an ad: try it for {days} days}}'**
  String skinWatchAdDays(int days);

  /// No description provided for @skinWatchAdHours.
  ///
  /// In en, this message translates to:
  /// **'{hours, plural, =1{Watch an ad: try it for 1 hour} other{Watch an ad: try it for {hours} hours}}'**
  String skinWatchAdHours(int hours);

  /// No description provided for @skinTrialToastDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{{name} unlocked for 1 day} other{{name} unlocked for {days} days}}'**
  String skinTrialToastDays(String name, int days);

  /// No description provided for @skinTrialToastHours.
  ///
  /// In en, this message translates to:
  /// **'{hours, plural, =1{{name} unlocked for 1 hour} other{{name} unlocked for {hours} hours}}'**
  String skinTrialToastHours(String name, int hours);

  /// No description provided for @skinUnlockButton.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get skinUnlockButton;

  /// No description provided for @offlineDownloads.
  ///
  /// In en, this message translates to:
  /// **'Offline downloads'**
  String get offlineDownloads;

  /// No description provided for @offlineDownloadsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Read and listen to the Quran without internet'**
  String get offlineDownloadsSubtitle;

  /// No description provided for @offlineTranslationTitle.
  ///
  /// In en, this message translates to:
  /// **'Quran translation'**
  String get offlineTranslationTitle;

  /// No description provided for @offlineTranslationSaved.
  ///
  /// In en, this message translates to:
  /// **'{saved} of 114 surahs saved'**
  String offlineTranslationSaved(int saved);

  /// No description provided for @offlineTranslationBuiltIn.
  ///
  /// In en, this message translates to:
  /// **'The Arabic text and English translation are built in and always work offline.'**
  String get offlineTranslationBuiltIn;

  /// No description provided for @offlineDownloadAll.
  ///
  /// In en, this message translates to:
  /// **'Download all'**
  String get offlineDownloadAll;

  /// No description provided for @offlineAudioTitle.
  ///
  /// In en, this message translates to:
  /// **'Recitation audio'**
  String get offlineAudioTitle;

  /// No description provided for @offlineAudioUsed.
  ///
  /// In en, this message translates to:
  /// **'{reciter} · {size} on this device'**
  String offlineAudioUsed(String reciter, String size);

  /// No description provided for @offlineAudioFreeLimit.
  ///
  /// In en, this message translates to:
  /// **'Free: keep up to {count} surahs offline. Premium: unlimited, and download the whole Quran in one tap.'**
  String offlineAudioFreeLimit(int count);

  /// No description provided for @offlineAudioDownloadQuran.
  ///
  /// In en, this message translates to:
  /// **'Download the whole Quran'**
  String get offlineAudioDownloadQuran;

  /// No description provided for @offlineDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Download stopped. Check your connection and try again.'**
  String get offlineDownloadFailed;

  /// No description provided for @offlineRemoveDownload.
  ///
  /// In en, this message translates to:
  /// **'Remove download'**
  String get offlineRemoveDownload;

  /// No description provided for @offlineLimitTitle.
  ///
  /// In en, this message translates to:
  /// **'Free download limit reached'**
  String get offlineLimitTitle;

  /// No description provided for @offlineLimitBody.
  ///
  /// In en, this message translates to:
  /// **'You can keep {count} surahs offline for free. Remove one, or go Premium for unlimited offline audio.'**
  String offlineLimitBody(int count);

  /// No description provided for @offlineGoPremium.
  ///
  /// In en, this message translates to:
  /// **'Go Premium'**
  String get offlineGoPremium;

  /// No description provided for @offlineDownloadAudio.
  ///
  /// In en, this message translates to:
  /// **'Download audio'**
  String get offlineDownloadAudio;

  /// No description provided for @offlineAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available offline'**
  String get offlineAvailable;

  /// No description provided for @premiumYearlyTitle.
  ///
  /// In en, this message translates to:
  /// **'Premium · Yearly'**
  String get premiumYearlyTitle;

  /// No description provided for @premiumYearlyDesc.
  ///
  /// In en, this message translates to:
  /// **'No ads, all themes, unlimited offline Quran audio'**
  String get premiumYearlyDesc;

  /// No description provided for @premiumLifetimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Premium · Lifetime'**
  String get premiumLifetimeTitle;

  /// No description provided for @premiumLifetimeDesc.
  ///
  /// In en, this message translates to:
  /// **'Everything in Premium, pay once'**
  String get premiumLifetimeDesc;

  /// No description provided for @paywallBenefitOfflineAudio.
  ///
  /// In en, this message translates to:
  /// **'Listen to the whole Quran offline'**
  String get paywallBenefitOfflineAudio;

  /// No description provided for @paywallSubscriptionNote.
  ///
  /// In en, this message translates to:
  /// **'Renews every year. Cancel anytime in Google Play.'**
  String get paywallSubscriptionNote;

  /// No description provided for @premiumMonthlyTitle.
  ///
  /// In en, this message translates to:
  /// **'Premium · Monthly'**
  String get premiumMonthlyTitle;

  /// No description provided for @premiumMonthlyDesc.
  ///
  /// In en, this message translates to:
  /// **'Everything in Premium, billed monthly'**
  String get premiumMonthlyDesc;

  /// No description provided for @paywallFreeTrialDays.
  ///
  /// In en, this message translates to:
  /// **'{days}-day free trial'**
  String paywallFreeTrialDays(int days);

  /// No description provided for @paywallStartTrial.
  ///
  /// In en, this message translates to:
  /// **'Start {days}-day free trial'**
  String paywallStartTrial(int days);

  /// No description provided for @paywallTrialNote.
  ///
  /// In en, this message translates to:
  /// **'Free for {days} days, then {price}/year. Cancel anytime in Google Play.'**
  String paywallTrialNote(int days, String price);

  /// No description provided for @paywallTrialNoteMonthly.
  ///
  /// In en, this message translates to:
  /// **'Free for {days} days, then {price}/month. Cancel anytime in Google Play.'**
  String paywallTrialNoteMonthly(int days, String price);

  /// No description provided for @paywallMonthlyNote.
  ///
  /// In en, this message translates to:
  /// **'Renews every month. Cancel anytime in Google Play.'**
  String get paywallMonthlyNote;

  /// No description provided for @skinPrayerTime.
  ///
  /// In en, this message translates to:
  /// **'Prayer Times'**
  String get skinPrayerTime;

  /// No description provided for @skinPrayerTimeDesc.
  ///
  /// In en, this message translates to:
  /// **'Changes with each prayer: Fajr, Dhuhr, Asr, Maghrib, Isha'**
  String get skinPrayerTimeDesc;

  /// No description provided for @skinRamadanPremiumNote.
  ///
  /// In en, this message translates to:
  /// **'Premium · Free during Ramadan'**
  String get skinRamadanPremiumNote;

  /// No description provided for @skinRamadanFreeBadge.
  ///
  /// In en, this message translates to:
  /// **'Free in Ramadan'**
  String get skinRamadanFreeBadge;

  /// No description provided for @skinPrayerTimeBadge.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get skinPrayerTimeBadge;

  /// No description provided for @pointsBalance.
  ///
  /// In en, this message translates to:
  /// **'{points} pts'**
  String pointsBalance(int points);

  /// No description provided for @pointsTasksTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s tasks'**
  String get pointsTasksTitle;

  /// No description provided for @pointsTasksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Earn points to unlock skins and beads forever'**
  String get pointsTasksSubtitle;

  /// No description provided for @pointsTaskPrayers.
  ///
  /// In en, this message translates to:
  /// **'Mark all 5 prayers'**
  String get pointsTaskPrayers;

  /// No description provided for @pointsTaskQuran.
  ///
  /// In en, this message translates to:
  /// **'Read the Quran for 2 minutes'**
  String get pointsTaskQuran;

  /// No description provided for @pointsTaskTasbih.
  ///
  /// In en, this message translates to:
  /// **'Tasbih 100 times'**
  String get pointsTaskTasbih;

  /// No description provided for @pointsTaskAzkar.
  ///
  /// In en, this message translates to:
  /// **'Finish one azkar'**
  String get pointsTaskAzkar;

  /// No description provided for @pointsTaskWatchAd.
  ///
  /// In en, this message translates to:
  /// **'Watch a short ad ({done}/{total})'**
  String pointsTaskWatchAd(int done, int total);

  /// No description provided for @pointsRedeem.
  ///
  /// In en, this message translates to:
  /// **'Use {points} points · unlock forever'**
  String pointsRedeem(int points);

  /// No description provided for @pointsNeedMore.
  ///
  /// In en, this message translates to:
  /// **'{points} more points needed'**
  String pointsNeedMore(int points);

  /// No description provided for @pointsUnlockedToast.
  ///
  /// In en, this message translates to:
  /// **'{name} unlocked forever'**
  String pointsUnlockedToast(String name);

  /// No description provided for @pointsEarnedToast.
  ///
  /// In en, this message translates to:
  /// **'+{points} points'**
  String pointsEarnedToast(int points);

  /// No description provided for @pointsTasksButton.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get pointsTasksButton;

  /// No description provided for @reciterTitle.
  ///
  /// In en, this message translates to:
  /// **'Reciter'**
  String get reciterTitle;

  /// No description provided for @reciterSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap play to hear any reciter. Alafasy is free; the others open with a short ad or Premium.'**
  String get reciterSubtitle;

  /// No description provided for @reciterStyleMurattal.
  ///
  /// In en, this message translates to:
  /// **'Murattal'**
  String get reciterStyleMurattal;

  /// No description provided for @reciterStyleMujawwad.
  ///
  /// In en, this message translates to:
  /// **'Mujawwad'**
  String get reciterStyleMujawwad;

  /// No description provided for @reciterStyleMuallim.
  ///
  /// In en, this message translates to:
  /// **'Muallim (teaching)'**
  String get reciterStyleMuallim;

  /// No description provided for @reciterWordHighlight.
  ///
  /// In en, this message translates to:
  /// **'Word-by-word highlight'**
  String get reciterWordHighlight;

  /// No description provided for @reciterDownloaded.
  ///
  /// In en, this message translates to:
  /// **'{count} surahs downloaded'**
  String reciterDownloaded(int count);

  /// No description provided for @reciterPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get reciterPreview;

  /// No description provided for @reciterChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get reciterChange;

  /// No description provided for @reciterChanged.
  ///
  /// In en, this message translates to:
  /// **'Now reciting: {name}'**
  String reciterChanged(String name);

  /// No description provided for @reciterLockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Recite with {name}'**
  String reciterLockedTitle(String name);

  /// No description provided for @reciterLockedBody.
  ///
  /// In en, this message translates to:
  /// **'Previews are free. Watch a short ad to recite with this reciter for {hours} hours, or get Premium for every reciter.'**
  String reciterLockedBody(int hours);

  /// No description provided for @reciterWatchAd.
  ///
  /// In en, this message translates to:
  /// **'Watch an ad · {hours} hours'**
  String reciterWatchAd(int hours);

  /// No description provided for @reciterUnlockAll.
  ///
  /// In en, this message translates to:
  /// **'Every reciter with Premium'**
  String get reciterUnlockAll;

  /// No description provided for @reciterHoursLeft.
  ///
  /// In en, this message translates to:
  /// **'{hours} h left'**
  String reciterHoursLeft(int hours);

  /// No description provided for @reciterExpired.
  ///
  /// In en, this message translates to:
  /// **'Your time with {name} has ended. Now reciting: {free}'**
  String reciterExpired(String name, String free);

  /// No description provided for @paywallBenefitReciters.
  ///
  /// In en, this message translates to:
  /// **'Every Quran reciter, no ads to unlock'**
  String get paywallBenefitReciters;

  /// No description provided for @galleryTitle.
  ///
  /// In en, this message translates to:
  /// **'Islamic Gallery'**
  String get galleryTitle;

  /// No description provided for @galleryTabAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get galleryTabAll;

  /// No description provided for @galleryRamadan.
  ///
  /// In en, this message translates to:
  /// **'Ramadan'**
  String get galleryRamadan;

  /// No description provided for @galleryJumma.
  ///
  /// In en, this message translates to:
  /// **'Jumma'**
  String get galleryJumma;

  /// No description provided for @galleryHajj.
  ///
  /// In en, this message translates to:
  /// **'Hajj'**
  String get galleryHajj;

  /// No description provided for @galleryEidAdha.
  ///
  /// In en, this message translates to:
  /// **'Eid Al Adha'**
  String get galleryEidAdha;

  /// No description provided for @galleryEidFitr.
  ///
  /// In en, this message translates to:
  /// **'Eid Al Fitr'**
  String get galleryEidFitr;

  /// No description provided for @galleryLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load cards. Check your connection and try again.'**
  String get galleryLoadError;

  /// No description provided for @galleryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No cards here yet.'**
  String get galleryEmpty;

  /// No description provided for @galleryPremiumHint.
  ///
  /// In en, this message translates to:
  /// **'Premium artwork · watch a short ad to download or share it'**
  String get galleryPremiumHint;

  /// No description provided for @galleryAdSkipped.
  ///
  /// In en, this message translates to:
  /// **'Watch the whole ad to unlock this artwork'**
  String get galleryAdSkipped;

  /// No description provided for @toolkitKhatm.
  ///
  /// In en, this message translates to:
  /// **'Khatm'**
  String get toolkitKhatm;

  /// No description provided for @toolkitZakat.
  ///
  /// In en, this message translates to:
  /// **'Zakat'**
  String get toolkitZakat;

  /// No description provided for @toolkitGuide.
  ///
  /// In en, this message translates to:
  /// **'Wudu & Salah'**
  String get toolkitGuide;

  /// No description provided for @toolkitQada.
  ///
  /// In en, this message translates to:
  /// **'Qada prayers'**
  String get toolkitQada;

  /// No description provided for @toolkitFasting.
  ///
  /// In en, this message translates to:
  /// **'Fasting'**
  String get toolkitFasting;

  /// No description provided for @fastingTitle.
  ///
  /// In en, this message translates to:
  /// **'Fasting tracker'**
  String get fastingTitle;

  /// No description provided for @fastingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sunnah fasts, make-up days and your log'**
  String get fastingSubtitle;

  /// No description provided for @fastingToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get fastingToday;

  /// No description provided for @fastDayEid.
  ///
  /// In en, this message translates to:
  /// **'Eid: fasting is not allowed'**
  String get fastDayEid;

  /// No description provided for @fastDayTashreeq.
  ///
  /// In en, this message translates to:
  /// **'Days of Tashreeq: fasting is not allowed'**
  String get fastDayTashreeq;

  /// No description provided for @fastDayRamadan.
  ///
  /// In en, this message translates to:
  /// **'Ramadan: obligatory fast'**
  String get fastDayRamadan;

  /// No description provided for @fastDayArafah.
  ///
  /// In en, this message translates to:
  /// **'Day of Arafah'**
  String get fastDayArafah;

  /// No description provided for @fastDayAshura.
  ///
  /// In en, this message translates to:
  /// **'Ashura (10 Muharram)'**
  String get fastDayAshura;

  /// No description provided for @fastDayTasua.
  ///
  /// In en, this message translates to:
  /// **'Tasu\'a (9 Muharram)'**
  String get fastDayTasua;

  /// No description provided for @fastDayDhulHijjah.
  ///
  /// In en, this message translates to:
  /// **'First days of Dhu al-Hijjah'**
  String get fastDayDhulHijjah;

  /// No description provided for @fastDayWhiteDays.
  ///
  /// In en, this message translates to:
  /// **'White days (13–15)'**
  String get fastDayWhiteDays;

  /// No description provided for @fastDayMonday.
  ///
  /// In en, this message translates to:
  /// **'Monday fast'**
  String get fastDayMonday;

  /// No description provided for @fastDayThursday.
  ///
  /// In en, this message translates to:
  /// **'Thursday fast'**
  String get fastDayThursday;

  /// No description provided for @fastDayShawwal.
  ///
  /// In en, this message translates to:
  /// **'Six days of Shawwal'**
  String get fastDayShawwal;

  /// No description provided for @fastDayOrdinary.
  ///
  /// In en, this message translates to:
  /// **'No special fast today'**
  String get fastDayOrdinary;

  /// No description provided for @fastingSunnahTag.
  ///
  /// In en, this message translates to:
  /// **'Sunnah'**
  String get fastingSunnahTag;

  /// No description provided for @fastingMarkToday.
  ///
  /// In en, this message translates to:
  /// **'I\'m fasting today'**
  String get fastingMarkToday;

  /// No description provided for @fastingMarkedToday.
  ///
  /// In en, this message translates to:
  /// **'Fasting today'**
  String get fastingMarkedToday;

  /// No description provided for @fastingQadaTitle.
  ///
  /// In en, this message translates to:
  /// **'Ramadan days to make up'**
  String get fastingQadaTitle;

  /// No description provided for @fastingQadaOwed.
  ///
  /// In en, this message translates to:
  /// **'{count} left'**
  String fastingQadaOwed(int count);

  /// No description provided for @fastingQadaDone.
  ///
  /// In en, this message translates to:
  /// **'{count} made up'**
  String fastingQadaDone(int count);

  /// No description provided for @fastingLogAsSunnah.
  ///
  /// In en, this message translates to:
  /// **'Sunnah or voluntary fast'**
  String get fastingLogAsSunnah;

  /// No description provided for @fastingLogAsQada.
  ///
  /// In en, this message translates to:
  /// **'Making up a Ramadan day'**
  String get fastingLogAsQada;

  /// No description provided for @fastingClear.
  ///
  /// In en, this message translates to:
  /// **'Not fasted'**
  String get fastingClear;

  /// No description provided for @fastingThisMonth.
  ///
  /// In en, this message translates to:
  /// **'{count} days fasted this month'**
  String fastingThisMonth(int count);

  /// No description provided for @fastingUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Sunnah fasts'**
  String get fastingUpcoming;

  /// No description provided for @fastingInDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Today} =1{Tomorrow} other{In {days} days}}'**
  String fastingInDays(int days);

  /// No description provided for @fastingLegendFasted.
  ///
  /// In en, this message translates to:
  /// **'Fasted'**
  String get fastingLegendFasted;

  /// No description provided for @fastingLegendForbidden.
  ///
  /// In en, this message translates to:
  /// **'No fasting'**
  String get fastingLegendForbidden;

  /// No description provided for @fastingFutureDay.
  ///
  /// In en, this message translates to:
  /// **'You can log a day once it comes.'**
  String get fastingFutureDay;

  /// No description provided for @fastingForbiddenDay.
  ///
  /// In en, this message translates to:
  /// **'Fasting is not allowed on this day.'**
  String get fastingForbiddenDay;

  /// No description provided for @galleryDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get galleryDownload;

  /// No description provided for @galleryShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get galleryShare;

  /// No description provided for @galleryDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading {percent}%'**
  String galleryDownloading(int percent);

  /// No description provided for @galleryPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing…'**
  String get galleryPreparing;

  /// No description provided for @gallerySaved.
  ///
  /// In en, this message translates to:
  /// **'Saved to Photos'**
  String get gallerySaved;

  /// No description provided for @gallerySaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the image. Try again.'**
  String get gallerySaveFailed;

  /// No description provided for @galleryShareFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t share the image. Try again.'**
  String get galleryShareFailed;

  /// No description provided for @galleryPermissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Allow photo access'**
  String get galleryPermissionTitle;

  /// No description provided for @galleryPermissionBody.
  ///
  /// In en, this message translates to:
  /// **'To save cards, allow {app} to add photos in Settings.'**
  String galleryPermissionBody(String app);

  /// No description provided for @galleryOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get galleryOpenSettings;

  /// No description provided for @galleryShareText.
  ///
  /// In en, this message translates to:
  /// **'Sent from {app}'**
  String galleryShareText(String app);

  /// No description provided for @galleryQuotes.
  ///
  /// In en, this message translates to:
  /// **'Quotes'**
  String get galleryQuotes;

  /// No description provided for @shareImageTitle.
  ///
  /// In en, this message translates to:
  /// **'Share as image'**
  String get shareImageTitle;

  /// No description provided for @shareImageShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareImageShare;

  /// No description provided for @shareImageTranslation.
  ///
  /// In en, this message translates to:
  /// **'Translation'**
  String get shareImageTranslation;

  /// No description provided for @shareImageTransliteration.
  ///
  /// In en, this message translates to:
  /// **'Transliteration'**
  String get shareImageTransliteration;

  /// No description provided for @shareAsImage.
  ///
  /// In en, this message translates to:
  /// **'Share as image'**
  String get shareAsImage;

  /// No description provided for @ayahSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search verses: words, Arabic or 2:255'**
  String get ayahSearchHint;

  /// No description provided for @ayahSearchTip.
  ///
  /// In en, this message translates to:
  /// **'Search Arabic (harakat optional), transliteration or translation'**
  String get ayahSearchTip;

  /// No description provided for @ayahSearchCount.
  ///
  /// In en, this message translates to:
  /// **'{count} verses'**
  String ayahSearchCount(int count);

  /// No description provided for @ayahSearchEmpty.
  ///
  /// In en, this message translates to:
  /// **'No verse matches. Try fewer words or another spelling.'**
  String get ayahSearchEmpty;

  /// No description provided for @ayahSearchAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get ayahSearchAll;

  /// No description provided for @ayahSearchOpen.
  ///
  /// In en, this message translates to:
  /// **'Search inside verses'**
  String get ayahSearchOpen;

  /// No description provided for @ayahSearchFor.
  ///
  /// In en, this message translates to:
  /// **'Search \"{query}\" in verses'**
  String ayahSearchFor(String query);

  /// No description provided for @locationPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get locationPickerTitle;

  /// No description provided for @locationUseDevice.
  ///
  /// In en, this message translates to:
  /// **'Use my current location'**
  String get locationUseDevice;

  /// No description provided for @locationDeviceNow.
  ///
  /// In en, this message translates to:
  /// **'Prayer times follow your device location'**
  String get locationDeviceNow;

  /// No description provided for @locationManualNow.
  ///
  /// In en, this message translates to:
  /// **'Now: {place}'**
  String locationManualNow(String place);

  /// No description provided for @locationManual.
  ///
  /// In en, this message translates to:
  /// **'Location (set manually)'**
  String get locationManual;

  /// No description provided for @locationSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search a country or city'**
  String get locationSearchHint;

  /// No description provided for @locationSearchCityHint.
  ///
  /// In en, this message translates to:
  /// **'Search a city'**
  String get locationSearchCityHint;

  /// No description provided for @locationCities.
  ///
  /// In en, this message translates to:
  /// **'Cities'**
  String get locationCities;

  /// No description provided for @locationCountries.
  ///
  /// In en, this message translates to:
  /// **'Countries'**
  String get locationCountries;

  /// No description provided for @locationNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No match'**
  String get locationNoMatch;

  /// No description provided for @prePrayerTitle.
  ///
  /// In en, this message translates to:
  /// **'{prayer} in {minutes} min'**
  String prePrayerTitle(String prayer, int minutes);

  /// No description provided for @prePrayerBody.
  ///
  /// In en, this message translates to:
  /// **'Time to get ready: make wudu and prepare for prayer.'**
  String get prePrayerBody;

  /// No description provided for @prePrayerSetting.
  ///
  /// In en, this message translates to:
  /// **'Reminder before prayer'**
  String get prePrayerSetting;

  /// No description provided for @prePrayerOff.
  ///
  /// In en, this message translates to:
  /// **'Off: no notification before prayer times'**
  String get prePrayerOff;

  /// No description provided for @prePrayerOn.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min before each prayer'**
  String prePrayerOn(int minutes);

  /// No description provided for @prePrayerMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} minutes'**
  String prePrayerMinutes(int minutes);

  /// No description provided for @adhanBackgroundTitle.
  ///
  /// In en, this message translates to:
  /// **'Adhan screen background'**
  String get adhanBackgroundTitle;

  /// No description provided for @adhanBackgroundSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick the picture behind the full-screen adhan'**
  String get adhanBackgroundSubtitle;

  /// No description provided for @adhanPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get adhanPreview;

  /// No description provided for @adhanPreviewQuote.
  ///
  /// In en, this message translates to:
  /// **'Pause your work and give this time to Allah.'**
  String get adhanPreviewQuote;

  /// No description provided for @audioSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Playback settings'**
  String get audioSettingsTitle;

  /// No description provided for @audioSeek.
  ///
  /// In en, this message translates to:
  /// **'Seek'**
  String get audioSeek;

  /// No description provided for @audioRestartAyah.
  ///
  /// In en, this message translates to:
  /// **'Play this ayah from the start'**
  String get audioRestartAyah;

  /// No description provided for @audioSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get audioSpeed;

  /// No description provided for @audioRepeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get audioRepeat;

  /// No description provided for @audioRepeatHifzNote.
  ///
  /// In en, this message translates to:
  /// **'Memorisation sets its own repeats while it runs.'**
  String get audioRepeatHifzNote;

  /// No description provided for @audioLoopOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get audioLoopOff;

  /// No description provided for @audioLoopAyah.
  ///
  /// In en, this message translates to:
  /// **'This ayah'**
  String get audioLoopAyah;

  /// No description provided for @audioLoopSurahTimes.
  ///
  /// In en, this message translates to:
  /// **'Surah {count, plural, =1{1 more time} other{{count} more times}}'**
  String audioLoopSurahTimes(int count);

  /// No description provided for @audioLoopInfinite.
  ///
  /// In en, this message translates to:
  /// **'Forever'**
  String get audioLoopInfinite;

  /// No description provided for @audioLoopsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Last time through the surah} =1{The surah plays 1 more time} other{The surah plays {count} more times}}'**
  String audioLoopsLeft(int count);

  /// No description provided for @offlineTranslationAdSkipped.
  ///
  /// In en, this message translates to:
  /// **'Watch the whole ad to save the translation for offline reading.'**
  String get offlineTranslationAdSkipped;

  /// No description provided for @alarmDisplayPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Show the adhan on screen'**
  String get alarmDisplayPromptTitle;

  /// No description provided for @alarmDisplayPromptBody.
  ///
  /// In en, this message translates to:
  /// **'So the adhan screen opens by itself at prayer time, even while you use another app or the phone is locked, allow two settings next: full-screen alarms and display over other apps.'**
  String get alarmDisplayPromptBody;

  /// No description provided for @alarmDisplayPromptAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get alarmDisplayPromptAllow;

  /// No description provided for @alarmDisplayPromptLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get alarmDisplayPromptLater;

  /// No description provided for @ramadanStartsOn.
  ///
  /// In en, this message translates to:
  /// **'starts around {date}'**
  String ramadanStartsOn(String date);

  /// No description provided for @ramadanTimesVoluntary.
  ///
  /// In en, this message translates to:
  /// **'Today\'s times, for a voluntary fast'**
  String get ramadanTimesVoluntary;

  /// No description provided for @ramadanSuhoorReminderLater.
  ///
  /// In en, this message translates to:
  /// **'45 min before Fajr, once Ramadan begins'**
  String get ramadanSuhoorReminderLater;

  /// No description provided for @ramadanLogLocked.
  ///
  /// In en, this message translates to:
  /// **'The fasting log opens when Ramadan begins (around {date}).'**
  String ramadanLogLocked(String date);

  /// No description provided for @ramadanDayNotYet.
  ///
  /// In en, this message translates to:
  /// **'Day {day} of Ramadan has not come yet.'**
  String ramadanDayNotYet(int day);

  /// No description provided for @ramadanLastYear.
  ///
  /// In en, this message translates to:
  /// **'Ramadan {year} AH: you fasted {count} of {total} days'**
  String ramadanLastYear(int year, int count, int total);

  /// No description provided for @paywallPerMonth.
  ///
  /// In en, this message translates to:
  /// **'{price}/month'**
  String paywallPerMonth(String price);

  /// No description provided for @paywallSavePercent.
  ///
  /// In en, this message translates to:
  /// **'Save {percent}%'**
  String paywallSavePercent(int percent);

  /// No description provided for @pointsGainToast.
  ///
  /// In en, this message translates to:
  /// **'+{points} points · Total {total}'**
  String pointsGainToast(int points, int total);

  /// No description provided for @pointsUnit.
  ///
  /// In en, this message translates to:
  /// **'points'**
  String get pointsUnit;

  /// No description provided for @pointsCelebrateTitle.
  ///
  /// In en, this message translates to:
  /// **'Points earned!'**
  String get pointsCelebrateTitle;

  /// No description provided for @pointsCelebrateTotal.
  ///
  /// In en, this message translates to:
  /// **'Total: {points} points'**
  String pointsCelebrateTotal(int points);

  /// No description provided for @pointsCelebrateHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to continue'**
  String get pointsCelebrateHint;

  /// No description provided for @appUpdateTitle.
  ///
  /// In en, this message translates to:
  /// **'A new version is available'**
  String get appUpdateTitle;

  /// No description provided for @appUpdateBody.
  ///
  /// In en, this message translates to:
  /// **'Update Quran Pro to get the latest features, better performance and a smoother experience.'**
  String get appUpdateBody;

  /// No description provided for @appUpdateNow.
  ///
  /// In en, this message translates to:
  /// **'Update now'**
  String get appUpdateNow;

  /// No description provided for @appUpdateLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get appUpdateLater;

  /// No description provided for @offlineTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline'**
  String get offlineTitle;

  /// No description provided for @offlineBody.
  ///
  /// In en, this message translates to:
  /// **'This feature needs an internet connection. Turn on Wi-Fi or mobile data and it will open by itself.'**
  String get offlineBody;

  /// No description provided for @offlineStillWorks.
  ///
  /// In en, this message translates to:
  /// **'Still available offline'**
  String get offlineStillWorks;

  /// No description provided for @offlineDownloadedAudio.
  ///
  /// In en, this message translates to:
  /// **'Downloaded audio'**
  String get offlineDownloadedAudio;

  /// No description provided for @offlinePrayerTimes.
  ///
  /// In en, this message translates to:
  /// **'Prayer times & adhan'**
  String get offlinePrayerTimes;

  /// No description provided for @offlineRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get offlineRetry;

  /// No description provided for @offlineStill.
  ///
  /// In en, this message translates to:
  /// **'Still no connection'**
  String get offlineStill;

  /// No description provided for @offlineBanner.
  ///
  /// In en, this message translates to:
  /// **'Offline · Only the Quran and prayer times work. Turn on internet for every feature'**
  String get offlineBanner;

  /// No description provided for @offlineDialogBody.
  ///
  /// In en, this message translates to:
  /// **'Without internet only the Quran, downloaded audio and prayer times with the adhan work. Turn on Wi-Fi or mobile data to use Qibla, Tasbih, Azkar and every other feature.'**
  String get offlineDialogBody;

  /// No description provided for @offlineContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue offline'**
  String get offlineContinue;

  /// No description provided for @offlineTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on internet'**
  String get offlineTurnOn;

  /// No description provided for @skinsTabAdhan.
  ///
  /// In en, this message translates to:
  /// **'Adhan'**
  String get skinsTabAdhan;

  /// No description provided for @adOpening.
  ///
  /// In en, this message translates to:
  /// **'Loading ad…'**
  String get adOpening;

  /// No description provided for @skinRamadanFreeLine.
  ///
  /// In en, this message translates to:
  /// **'🌙 Free all month during Ramadan'**
  String get skinRamadanFreeLine;

  /// No description provided for @skinRamadanFreeNow.
  ///
  /// In en, this message translates to:
  /// **'🌙 Free now, all of Ramadan'**
  String get skinRamadanFreeNow;

  /// No description provided for @alarmVibrateOnly.
  ///
  /// In en, this message translates to:
  /// **'Vibrate only for this prayer'**
  String get alarmVibrateOnly;

  /// No description provided for @prayerAlertQuestion.
  ///
  /// In en, this message translates to:
  /// **'How should prayer times alert you?'**
  String get prayerAlertQuestion;

  /// No description provided for @prayerAlertAdhan.
  ///
  /// In en, this message translates to:
  /// **'Adhan'**
  String get prayerAlertAdhan;

  /// No description provided for @prayerAlertChangeLater.
  ///
  /// In en, this message translates to:
  /// **'You can change this for each prayer on Home.'**
  String get prayerAlertChangeLater;

  /// No description provided for @inviteFriends.
  ///
  /// In en, this message translates to:
  /// **'Invite friends'**
  String get inviteFriends;

  /// No description provided for @inviteFriendsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get {points} Points each day you invite'**
  String inviteFriendsSubtitle(int points);

  /// No description provided for @inviteSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Invite friends, earn Points'**
  String get inviteSheetTitle;

  /// No description provided for @inviteRewardYou.
  ///
  /// In en, this message translates to:
  /// **'You, once a day'**
  String get inviteRewardYou;

  /// No description provided for @inviteRewardFriend.
  ///
  /// In en, this message translates to:
  /// **'Your friend, when they install'**
  String get inviteRewardFriend;

  /// No description provided for @inviteDoneToday.
  ///
  /// In en, this message translates to:
  /// **'Received today, come back tomorrow'**
  String get inviteDoneToday;

  /// No description provided for @inviteSheetBody.
  ///
  /// In en, this message translates to:
  /// **'Share Quran Pro so your friends never miss a prayer. Points unlock skins and tasbih beads.'**
  String get inviteSheetBody;

  /// No description provided for @inviteShareButton.
  ///
  /// In en, this message translates to:
  /// **'Share invite link'**
  String get inviteShareButton;

  /// No description provided for @inviteShareMessage.
  ///
  /// In en, this message translates to:
  /// **'Assalamu alaikum! I use Quran Pro for prayer times with adhan, Qibla and the Quran. Install it with my link and get {points} free Points: {link}'**
  String inviteShareMessage(int points, String link);

  /// No description provided for @inviteWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'A welcome gift from your friend'**
  String get inviteWelcomeTitle;

  /// No description provided for @pointsTaskInvite.
  ///
  /// In en, this message translates to:
  /// **'Invite a friend'**
  String get pointsTaskInvite;

  /// No description provided for @appNewsSetting.
  ///
  /// In en, this message translates to:
  /// **'App news'**
  String get appNewsSetting;

  /// No description provided for @appNewsSettingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'App updates and occasional reminders'**
  String get appNewsSettingSubtitle;

  /// No description provided for @dailyGiftTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily gift'**
  String get dailyGiftTitle;

  /// No description provided for @dailyGiftHint.
  ///
  /// In en, this message translates to:
  /// **'Miss a day? You carry on where you left off.'**
  String get dailyGiftHint;

  /// No description provided for @dailyGiftDay.
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String dailyGiftDay(int day);

  /// No description provided for @dailyGiftClaim.
  ///
  /// In en, this message translates to:
  /// **'Claim +{points}'**
  String dailyGiftClaim(int points);

  /// No description provided for @giftWheelTitle.
  ///
  /// In en, this message translates to:
  /// **'Gift wheel'**
  String get giftWheelTitle;

  /// No description provided for @giftWheelSubtitleSpins.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 spin ready} other{{count} spins ready}}'**
  String giftWheelSubtitleSpins(int count);

  /// No description provided for @giftWheelSubtitleAd.
  ///
  /// In en, this message translates to:
  /// **'Watch an ad for another spin'**
  String get giftWheelSubtitleAd;

  /// No description provided for @giftWheelDone.
  ///
  /// In en, this message translates to:
  /// **'No spins left today. Come back tomorrow!'**
  String get giftWheelDone;

  /// No description provided for @giftWheelSpin.
  ///
  /// In en, this message translates to:
  /// **'Spin'**
  String get giftWheelSpin;

  /// No description provided for @giftWheelWatchAd.
  ///
  /// In en, this message translates to:
  /// **'Watch an ad: +{points} points, +1 spin'**
  String giftWheelWatchAd(int points);

  /// No description provided for @giftWheelAdsLeft.
  ///
  /// In en, this message translates to:
  /// **'{left} of {total} ads left today'**
  String giftWheelAdsLeft(int left, int total);

  /// No description provided for @giftWheelAdEarned.
  ///
  /// In en, this message translates to:
  /// **'+{points} points and 1 spin added'**
  String giftWheelAdEarned(int points);

  /// No description provided for @giftWheelWon.
  ///
  /// In en, this message translates to:
  /// **'You got {points} points'**
  String giftWheelWon(int points);

  /// No description provided for @giftWheelOdds.
  ///
  /// In en, this message translates to:
  /// **'Chances on each spin'**
  String get giftWheelOdds;

  /// No description provided for @giftWheelNote.
  ///
  /// In en, this message translates to:
  /// **'Every spin wins. The slices look the same size, but the chances are the ones shown here. If every skin or bead is already open, you get {points} points instead.'**
  String giftWheelNote(int points);

  /// No description provided for @discoverMorning.
  ///
  /// In en, this message translates to:
  /// **'Start your morning with the remembrance of Allah'**
  String get discoverMorning;

  /// No description provided for @discoverEvening.
  ///
  /// In en, this message translates to:
  /// **'Close your day in peace with the evening azkar'**
  String get discoverEvening;

  /// No description provided for @discoverSleep.
  ///
  /// In en, this message translates to:
  /// **'A few duas before you sleep'**
  String get discoverSleep;

  /// No description provided for @discoverLateNight.
  ///
  /// In en, this message translates to:
  /// **'The night is quiet: a few verses of the Quran before Fajr'**
  String get discoverLateNight;

  /// No description provided for @discoverFriday.
  ///
  /// In en, this message translates to:
  /// **'It is Friday: take a moment for Surah Al-Kahf'**
  String get discoverFriday;

  /// No description provided for @discoverBeforePrayer.
  ///
  /// In en, this message translates to:
  /// **'{prayer} is close. Find the Qibla and get ready'**
  String discoverBeforePrayer(String prayer);

  /// No description provided for @discoverAfterPrayer.
  ///
  /// In en, this message translates to:
  /// **'After {prayer}, stay a moment for tasbih'**
  String discoverAfterPrayer(String prayer);

  /// No description provided for @discoverRamadan.
  ///
  /// In en, this message translates to:
  /// **'Suhoor, iftar and duas: everything for today\'s fast'**
  String get discoverRamadan;

  /// No description provided for @discoverFastMonday.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow is Monday, a day many choose to fast'**
  String get discoverFastMonday;

  /// No description provided for @discoverFastThursday.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow is Thursday, a day many choose to fast'**
  String get discoverFastThursday;

  /// No description provided for @discoverQuran.
  ///
  /// In en, this message translates to:
  /// **'A page of the Quran a day, with translation and recitation'**
  String get discoverQuran;

  /// No description provided for @discoverNames.
  ///
  /// In en, this message translates to:
  /// **'Learn the 99 Names of Allah, one at a time'**
  String get discoverNames;

  /// No description provided for @discoverTasbih.
  ///
  /// In en, this message translates to:
  /// **'Count your dhikr anywhere with the digital tasbih'**
  String get discoverTasbih;

  /// No description provided for @discoverKhatm.
  ///
  /// In en, this message translates to:
  /// **'Plan your Khatm and finish the Quran at your own pace'**
  String get discoverKhatm;

  /// No description provided for @discoverGallery.
  ///
  /// In en, this message translates to:
  /// **'Beautiful Islamic cards to share with those you love'**
  String get discoverGallery;

  /// No description provided for @discoverCalendar.
  ///
  /// In en, this message translates to:
  /// **'See the Hijri date and the days that matter ahead'**
  String get discoverCalendar;

  /// No description provided for @prayerAlertNotify.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get prayerAlertNotify;

  /// No description provided for @prayerAlertAppliesTo.
  ///
  /// In en, this message translates to:
  /// **'Applies every day at {prayer}.'**
  String prayerAlertAppliesTo(String prayer);

  /// No description provided for @prayerAlertVibrate.
  ///
  /// In en, this message translates to:
  /// **'Vibration'**
  String get prayerAlertVibrate;

  /// No description provided for @prayerAlertVibrateNote.
  ///
  /// In en, this message translates to:
  /// **'Your phone vibrates when the time comes.'**
  String get prayerAlertVibrateNote;

  /// No description provided for @prayerAlertModeMute.
  ///
  /// In en, this message translates to:
  /// **'Silent'**
  String get prayerAlertModeMute;

  /// No description provided for @prayerAlertModeDing.
  ///
  /// In en, this message translates to:
  /// **'Ding'**
  String get prayerAlertModeDing;

  /// No description provided for @prayerAlertModeChime.
  ///
  /// In en, this message translates to:
  /// **'Chime'**
  String get prayerAlertModeChime;

  /// No description provided for @prayerAlertModeAdhan.
  ///
  /// In en, this message translates to:
  /// **'Adhan'**
  String get prayerAlertModeAdhan;

  /// No description provided for @prayerAlertMute.
  ///
  /// In en, this message translates to:
  /// **'No sound'**
  String get prayerAlertMute;

  /// No description provided for @prayerAlertDing.
  ///
  /// In en, this message translates to:
  /// **'Default sound'**
  String get prayerAlertDing;

  /// No description provided for @prayerAlertDingNote.
  ///
  /// In en, this message translates to:
  /// **'A single short \"ding\".'**
  String get prayerAlertDingNote;

  /// No description provided for @prayerAlertMedina.
  ///
  /// In en, this message translates to:
  /// **'Adhan – Prophet\'s Mosque'**
  String get prayerAlertMedina;

  /// No description provided for @prayerAlertChime.
  ///
  /// In en, this message translates to:
  /// **'Gentle chime'**
  String get prayerAlertChime;

  /// No description provided for @prayerAlertChimeNote.
  ///
  /// In en, this message translates to:
  /// **'A soft melody, repeated until you stop it.'**
  String get prayerAlertChimeNote;

  /// No description provided for @prayerAlertShort.
  ///
  /// In en, this message translates to:
  /// **'Short adhan, repeated until you stop it.'**
  String get prayerAlertShort;

  /// No description provided for @prayerAlertFullFajr.
  ///
  /// In en, this message translates to:
  /// **'Full Fajr adhan · {length}'**
  String prayerAlertFullFajr(String length);

  /// No description provided for @prayerAlertFull.
  ///
  /// In en, this message translates to:
  /// **'Full adhan · {length}'**
  String prayerAlertFull(String length);

  /// No description provided for @discoverLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get discoverLater;

  /// No description provided for @prayerAlertTitle.
  ///
  /// In en, this message translates to:
  /// **'Prayer alerts'**
  String get prayerAlertTitle;

  /// No description provided for @sunriseShort.
  ///
  /// In en, this message translates to:
  /// **'Sunrise'**
  String get sunriseShort;

  /// No description provided for @prayerAlertSunrise.
  ///
  /// In en, this message translates to:
  /// **'Sunrise'**
  String get prayerAlertSunrise;

  /// No description provided for @prayerAlertSunriseTitle.
  ///
  /// In en, this message translates to:
  /// **'The sun has risen'**
  String get prayerAlertSunriseTitle;

  /// No description provided for @prayerAlertSunriseBody.
  ///
  /// In en, this message translates to:
  /// **'The time for Fajr has ended.'**
  String get prayerAlertSunriseBody;

  /// No description provided for @prayerAlertOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get prayerAlertOn;

  /// No description provided for @prayerAlertOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get prayerAlertOff;

  /// No description provided for @giftWheelWelcomeHeading.
  ///
  /// In en, this message translates to:
  /// **'Welcome gift'**
  String get giftWheelWelcomeHeading;

  /// No description provided for @giftWheelWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You have 1 lucky spin} other{You have {count} lucky spins}}'**
  String giftWheelWelcomeTitle(int count);

  /// No description provided for @giftWheelWelcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Every spin wins something: points, skins or tasbih beads. These spins are for today.'**
  String get giftWheelWelcomeBody;

  /// No description provided for @giftWheelDailyHeading.
  ///
  /// In en, this message translates to:
  /// **'Today\'s gift'**
  String get giftWheelDailyHeading;

  /// No description provided for @giftWheelDailyTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You got 1 more spin} other{You got {count} more spins}}'**
  String giftWheelDailyTitle(int count);

  /// No description provided for @giftWheelDailyBody.
  ///
  /// In en, this message translates to:
  /// **'Open the app each day for a free spin.'**
  String get giftWheelDailyBody;

  /// No description provided for @giftWheelOpen.
  ///
  /// In en, this message translates to:
  /// **'Spin now'**
  String get giftWheelOpen;

  /// No description provided for @giftWheelLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get giftWheelLater;

  /// No description provided for @giftWheelSpinUnit.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{spin} other{spins}}'**
  String giftWheelSpinUnit(int count);

  /// No description provided for @giftWheelMoreSpins.
  ///
  /// In en, this message translates to:
  /// **'Spin again!'**
  String get giftWheelMoreSpins;

  /// No description provided for @giftWheelPrizePoints.
  ///
  /// In en, this message translates to:
  /// **'{count} points'**
  String giftWheelPrizePoints(int count);

  /// No description provided for @giftWheelPrizeSpins.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more spin} other{{count} more spins}}'**
  String giftWheelPrizeSpins(int count);

  /// No description provided for @giftWheelPrizeSkin.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{A premium skin, free for 1 day} other{A premium skin, free for {count} days}}'**
  String giftWheelPrizeSkin(int count);

  /// No description provided for @giftWheelPrizeBead.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Premium beads, free for 1 day} other{Premium beads, free for {count} days}}'**
  String giftWheelPrizeBead(int count);

  /// No description provided for @giftWheelWonItem.
  ///
  /// In en, this message translates to:
  /// **'{name}: {count, plural, =1{free for 1 day} other{free for {count} days}}'**
  String giftWheelWonItem(String name, int count);

  /// No description provided for @giftWheelSkinWon.
  ///
  /// In en, this message translates to:
  /// **'A new skin for your app'**
  String get giftWheelSkinWon;

  /// No description provided for @giftWheelBeadWon.
  ///
  /// In en, this message translates to:
  /// **'New beads for your tasbih'**
  String get giftWheelBeadWon;

  /// No description provided for @giftWheelItemBody.
  ///
  /// In en, this message translates to:
  /// **'Open now. You can also switch later in Skins.'**
  String get giftWheelItemBody;

  /// No description provided for @giftWheelUseNow.
  ///
  /// In en, this message translates to:
  /// **'Use now'**
  String get giftWheelUseNow;

  /// No description provided for @troubleshootTitle.
  ///
  /// In en, this message translates to:
  /// **'Troubleshooting'**
  String get troubleshootTitle;

  /// No description provided for @troubleshootSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check that the adhan rings on time'**
  String get troubleshootSubtitle;

  /// No description provided for @troubleshootIssues.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 problem to fix} other{{count} problems to fix}}'**
  String troubleshootIssues(int count);

  /// No description provided for @troubleshootIssuesBody.
  ///
  /// In en, this message translates to:
  /// **'The adhan may come late or not show.'**
  String get troubleshootIssuesBody;

  /// No description provided for @troubleshootAllGood.
  ///
  /// In en, this message translates to:
  /// **'All good'**
  String get troubleshootAllGood;

  /// No description provided for @troubleshootAllGoodBody.
  ///
  /// In en, this message translates to:
  /// **'Nothing on this phone is holding the adhan back.'**
  String get troubleshootAllGoodBody;

  /// No description provided for @troubleshootTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get troubleshootTurnOn;

  /// No description provided for @troubleshootFix.
  ///
  /// In en, this message translates to:
  /// **'Fix now'**
  String get troubleshootFix;

  /// No description provided for @troubleshootAdhanOk.
  ///
  /// In en, this message translates to:
  /// **'Adhan alerts are on'**
  String get troubleshootAdhanOk;

  /// No description provided for @troubleshootAdhanIssue.
  ///
  /// In en, this message translates to:
  /// **'Adhan alerts are off'**
  String get troubleshootAdhanIssue;

  /// No description provided for @troubleshootAdhanWhy.
  ///
  /// In en, this message translates to:
  /// **'All five prayers are turned off, so nothing will ring.'**
  String get troubleshootAdhanWhy;

  /// No description provided for @troubleshootTimesOk.
  ///
  /// In en, this message translates to:
  /// **'Prayer times are loaded'**
  String get troubleshootTimesOk;

  /// No description provided for @troubleshootTimesIssue.
  ///
  /// In en, this message translates to:
  /// **'Prayer times are missing'**
  String get troubleshootTimesIssue;

  /// No description provided for @troubleshootTimesWhy.
  ///
  /// In en, this message translates to:
  /// **'The app needs your location to work out prayer times.'**
  String get troubleshootTimesWhy;

  /// No description provided for @troubleshootNotificationsOk.
  ///
  /// In en, this message translates to:
  /// **'Notifications are allowed'**
  String get troubleshootNotificationsOk;

  /// No description provided for @troubleshootNotificationsIssue.
  ///
  /// In en, this message translates to:
  /// **'Notifications are blocked'**
  String get troubleshootNotificationsIssue;

  /// No description provided for @troubleshootNotificationsWhy.
  ///
  /// In en, this message translates to:
  /// **'Without them you won\'t see adhan alerts and reminders.'**
  String get troubleshootNotificationsWhy;

  /// No description provided for @troubleshootExactOk.
  ///
  /// In en, this message translates to:
  /// **'Rings at the exact minute'**
  String get troubleshootExactOk;

  /// No description provided for @troubleshootExactIssue.
  ///
  /// In en, this message translates to:
  /// **'Exact alarms are off'**
  String get troubleshootExactIssue;

  /// No description provided for @troubleshootExactWhy.
  ///
  /// In en, this message translates to:
  /// **'The phone may delay the adhan by up to an hour.'**
  String get troubleshootExactWhy;

  /// No description provided for @troubleshootFullScreenOk.
  ///
  /// In en, this message translates to:
  /// **'Adhan shows full screen when locked'**
  String get troubleshootFullScreenOk;

  /// No description provided for @troubleshootFullScreenIssue.
  ///
  /// In en, this message translates to:
  /// **'Full-screen adhan is off'**
  String get troubleshootFullScreenIssue;

  /// No description provided for @troubleshootFullScreenWhy.
  ///
  /// In en, this message translates to:
  /// **'When the phone is locked, the adhan screen won\'t open by itself.'**
  String get troubleshootFullScreenWhy;

  /// No description provided for @troubleshootOverlayOk.
  ///
  /// In en, this message translates to:
  /// **'Adhan shows over other apps'**
  String get troubleshootOverlayOk;

  /// No description provided for @troubleshootOverlayIssue.
  ///
  /// In en, this message translates to:
  /// **'Adhan can\'t show over other apps'**
  String get troubleshootOverlayIssue;

  /// No description provided for @troubleshootOverlayWhy.
  ///
  /// In en, this message translates to:
  /// **'While you use another app, the adhan screen won\'t open by itself.'**
  String get troubleshootOverlayWhy;

  /// No description provided for @troubleshootBatteryOk.
  ///
  /// In en, this message translates to:
  /// **'Battery saving won\'t stop the adhan'**
  String get troubleshootBatteryOk;

  /// No description provided for @troubleshootBatteryIssue.
  ///
  /// In en, this message translates to:
  /// **'Battery saving may stop the adhan'**
  String get troubleshootBatteryIssue;

  /// No description provided for @troubleshootBatteryWhy.
  ///
  /// In en, this message translates to:
  /// **'Let the app run in the background so the phone doesn\'t close it.'**
  String get troubleshootBatteryWhy;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'af',
    'am',
    'ar',
    'az',
    'be',
    'bg',
    'bn',
    'bs',
    'ca',
    'cs',
    'da',
    'de',
    'el',
    'en',
    'eo',
    'es',
    'et',
    'fa',
    'fi',
    'fr',
    'fy',
    'ga',
    'gl',
    'gu',
    'ha',
    'haw',
    'he',
    'hi',
    'hmn',
    'hr',
    'ht',
    'hu',
    'hy',
    'id',
    'is',
    'it',
    'ja',
    'ka',
    'kk',
    'km',
    'kn',
    'ko',
    'ku',
    'ky',
    'lo',
    'lt',
    'lv',
    'mg',
    'mi',
    'mk',
    'ml',
    'mn',
    'mr',
    'ms',
    'mt',
    'my',
    'ne',
    'nl',
    'no',
    'pa',
    'pl',
    'pt',
    'ro',
    'ru',
    'si',
    'sk',
    'sl',
    'sq',
    'sr',
    'sv',
    'sw',
    'ta',
    'tr',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'af':
      return AppLocalizationsAf();
    case 'am':
      return AppLocalizationsAm();
    case 'ar':
      return AppLocalizationsAr();
    case 'az':
      return AppLocalizationsAz();
    case 'be':
      return AppLocalizationsBe();
    case 'bg':
      return AppLocalizationsBg();
    case 'bn':
      return AppLocalizationsBn();
    case 'bs':
      return AppLocalizationsBs();
    case 'ca':
      return AppLocalizationsCa();
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'eo':
      return AppLocalizationsEo();
    case 'es':
      return AppLocalizationsEs();
    case 'et':
      return AppLocalizationsEt();
    case 'fa':
      return AppLocalizationsFa();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'fy':
      return AppLocalizationsFy();
    case 'ga':
      return AppLocalizationsGa();
    case 'gl':
      return AppLocalizationsGl();
    case 'gu':
      return AppLocalizationsGu();
    case 'ha':
      return AppLocalizationsHa();
    case 'haw':
      return AppLocalizationsHaw();
    case 'he':
      return AppLocalizationsHe();
    case 'hi':
      return AppLocalizationsHi();
    case 'hmn':
      return AppLocalizationsHmn();
    case 'hr':
      return AppLocalizationsHr();
    case 'ht':
      return AppLocalizationsHt();
    case 'hu':
      return AppLocalizationsHu();
    case 'hy':
      return AppLocalizationsHy();
    case 'id':
      return AppLocalizationsId();
    case 'is':
      return AppLocalizationsIs();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ka':
      return AppLocalizationsKa();
    case 'kk':
      return AppLocalizationsKk();
    case 'km':
      return AppLocalizationsKm();
    case 'kn':
      return AppLocalizationsKn();
    case 'ko':
      return AppLocalizationsKo();
    case 'ku':
      return AppLocalizationsKu();
    case 'ky':
      return AppLocalizationsKy();
    case 'lo':
      return AppLocalizationsLo();
    case 'lt':
      return AppLocalizationsLt();
    case 'lv':
      return AppLocalizationsLv();
    case 'mg':
      return AppLocalizationsMg();
    case 'mi':
      return AppLocalizationsMi();
    case 'mk':
      return AppLocalizationsMk();
    case 'ml':
      return AppLocalizationsMl();
    case 'mn':
      return AppLocalizationsMn();
    case 'mr':
      return AppLocalizationsMr();
    case 'ms':
      return AppLocalizationsMs();
    case 'mt':
      return AppLocalizationsMt();
    case 'my':
      return AppLocalizationsMy();
    case 'ne':
      return AppLocalizationsNe();
    case 'nl':
      return AppLocalizationsNl();
    case 'no':
      return AppLocalizationsNo();
    case 'pa':
      return AppLocalizationsPa();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'si':
      return AppLocalizationsSi();
    case 'sk':
      return AppLocalizationsSk();
    case 'sl':
      return AppLocalizationsSl();
    case 'sq':
      return AppLocalizationsSq();
    case 'sr':
      return AppLocalizationsSr();
    case 'sv':
      return AppLocalizationsSv();
    case 'sw':
      return AppLocalizationsSw();
    case 'ta':
      return AppLocalizationsTa();
    case 'tr':
      return AppLocalizationsTr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
