// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovenian (`sl`).
class AppLocalizationsSl extends AppLocalizations {
  AppLocalizationsSl([String locale = 'sl']) : super(locale);

  @override
  String get week => 'Teden';

  @override
  String get month => 'Mesec';

  @override
  String get lifetime => 'Ves čas';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Za trenutek prekinite delo in si vzemite čas za Allaha.';

  @override
  String get prayerAlarmDefaultName => 'Namaz';

  @override
  String productUnavailable(Object id) {
    return 'Izdelek $id ni na voljo za nakup.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'Nakup $productId je uspel!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'Nakup $productId je obnovljen!';
  }

  @override
  String daysCount(Object count) {
    return '$count dni';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'SLEDI: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Razdalja do Meke: $distance km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Opomni me čez $minutes minut';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'Nastopil je čas za namaz $prayerName';
  }

  @override
  String roundValue(Object round) {
    return 'Krog: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return 'Izbran jezik: $language';
  }

  @override
  String juzNumber(Object juz) {
    return 'Džuz $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Stran $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Hizb $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: ajet $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count ajetov';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Številka ayah: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current od $total ayah';
  }

  @override
  String get selectSurah => 'Izberi suro';

  @override
  String get meccan => 'MEŠKA';

  @override
  String get medinan => 'MEDINSKA';

  @override
  String levelNumber(Object level) {
    return 'STOPNJA $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Sura Al-Bekare 2:238)';

  @override
  String get text1juz => '1 džuz';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 strani';

  @override
  String get text100dhikr => '100 dhikrov';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 strani';

  @override
  String get text28cclearsky => '28°C - Jasno nebo';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 strani';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'O aplikaciji';

  @override
  String get aboutQuranPro => 'O Quran Pro';

  @override
  String get activity => 'Aktivnost';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Oglas se nalaga. Poskusite znova čez trenutek.';

  @override
  String get addCustomDhikr => 'Dodaj lasten dhikr';

  @override
  String get addCustomDhikr2 => 'Dodaj lasten dhikr';

  @override
  String get addDhikr => 'Dodaj dhikr';

  @override
  String get adjustPosition => 'PRILAGODI POLOŽAJ';

  @override
  String get afternoon => 'POPOLDNE';

  @override
  String get alMasjidAlHaram => 'Al-Masdžid al-Haram';

  @override
  String get alhamdulillahiRabbilAlamin => 'Alhamdulillahi Rabbil Alamin';

  @override
  String get alignedToQibla => 'PORAVNANO S KIBLO';

  @override
  String get allPraiseIsDueToAllah => 'Vsa hvala pripada Allahu';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Vse premium možnosti po znižani ceni';

  @override
  String get allInOneQuranApp => 'Aplikacija za Koran vse v enem';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Allah mi zadošča; ni boga razen Njega';

  @override
  String get allahIsTheGreatest => 'Allah je največji';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get allahummaSalliAlaMuhammad => 'Allahumma salli ala Muhammad';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Dovolite dostop do lokacije ali tapnite Poskusi znova za rezervni razpored.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Dovolite obvestila za prejemanje časov namaza in dnevnih opomnikov.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Dovolite aplikaciji delovanje v ozadju';

  @override
  String get app => 'Aplikacija';

  @override
  String get arabic => 'Arabščina';

  @override
  String get asr => 'Asr';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Auzu billahi min ash-shaytanir rajim';

  @override
  String get avg => 'Povpr.';

  @override
  String get ayah => 'Ajet';

  @override
  String get batteryOptimization => 'Optimizacija baterije';

  @override
  String get beautifulWidgets => 'Čudoviti gradniki';

  @override
  String get bestValue => 'NAJUGODNEJE';

  @override
  String get blackOnyx => 'Črni oniks';

  @override
  String get bookmarks => 'Zaznamki';

  @override
  String get brightIvoryInterface => 'Svetel vmesnik v barvi slonovine';

  @override
  String get calculatingDistance => 'Računanje razdalje...';

  @override
  String get calibrateYourDirection => 'Umerite svojo smer';

  @override
  String get cancel => 'Prekliči';

  @override
  String get change => 'Spremeni';

  @override
  String get changeTasbihMode => 'Spremenim način tasbiha?';

  @override
  String get chooseDhikr => 'Izberi dhikr';

  @override
  String get chooseDisplayLanguage => 'Izberite jezik prikaza';

  @override
  String get chooseTheme => 'Izberi temo';

  @override
  String get chooseYourPreferredLanguage => 'Izberite želeni jezik';

  @override
  String get clickOrSwipeToCount => 'Tapnite ali povlecite za štetje';

  @override
  String get close => 'Zapri';

  @override
  String get closeCustomGoal => 'Zapri lasten cilj';

  @override
  String get completeAtLeast33Dhikr => 'Opravite vsaj 33 dhikrov';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Povežite svoje srce s svetim Koranom.';

  @override
  String get continueReading => 'Nadaljuj branje';

  @override
  String get countsPerRound => 'Število na krog';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Sestavite svojo zbirko mojstrsko izdelanih duhovnih dragih kamnov.';

  @override
  String get current => 'TRENUTNO';

  @override
  String get current2 => 'Trenutno';

  @override
  String get currentLocationToMecca => 'Od trenutne lokacije do Meke';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Trenutni napredek se bo ponastavil za nov način.';

  @override
  String get currentStreak => 'Trenutni niz';

  @override
  String get custom => 'Po meri';

  @override
  String get customDhikr => 'Lasten dhikr';

  @override
  String get customGoal => 'Cilj po meri';

  @override
  String get customPrayerSounds => 'Lastni zvoki za namaz';

  @override
  String get dailyGoal => 'Dnevni cilj';

  @override
  String get dailyQuests => 'Dnevne naloge';

  @override
  String get dailyQuranReminder => 'Dnevni opomnik za Koran';

  @override
  String get dailyReminders => 'Dnevni opomniki';

  @override
  String get dailyTasbih => 'Dnevni tasbih';

  @override
  String get dark => 'Temna';

  @override
  String get dawn => 'ZORA';

  @override
  String get debug => 'Razhroščevanje';

  @override
  String get dhikr => 'Dhikr';

  @override
  String get dhikrActivity => 'Dejavnost dhikra';

  @override
  String get dhuAlHijjah => 'Zul-hidždže';

  @override
  String get dhuAlQadah => 'Zul-kade';

  @override
  String get dhuhr => 'Zuhr';

  @override
  String get direction => 'SMER';

  @override
  String get disableBatteryOptimization => 'Onemogoči optimizacijo baterije';

  @override
  String get disableOptimization => 'ONEMOGOČI OPTIMIZACIJO';

  @override
  String get distance => 'RAZDALJA';

  @override
  String get e => 'V';

  @override
  String get eGHasbunallah => 'npr. HasbunAllah';

  @override
  String get east => 'Vzhod';

  @override
  String get enableAutoStart => 'Omogoči samodejni zagon';

  @override
  String get enableNotifications => 'Omogoči obvestila';

  @override
  String get notificationsEnabled => 'Obvestila so vklopljena';

  @override
  String get enableReminders => 'Omogoči opomnike';

  @override
  String get english => 'Angleščina';

  @override
  String get enterYourName => 'Vnesite svoje ime';

  @override
  String get equipped => 'V UPORABI';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Vse, kar potrebujete za boljše doživetje Korana.';

  @override
  String get fajr => 'Fadžr';

  @override
  String get feedback => 'Povratne informacije';

  @override
  String get first => 'Prvi';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'Za najbolj natančne rezultate držite telefon vodoravno in stran od magnetnih predmetov.';

  @override
  String get free => 'Brezplačno';

  @override
  String get fullBundle => 'Celoten paket';

  @override
  String get getAnAdFreeExperienceForever => 'Za vedno brez oglasov';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Prejemajte opomnike za branje in ostanite dosledni.';

  @override
  String get getStarted => 'Začnimo';

  @override
  String get gloryAndPraiseBeToAllah => 'Slava in hvala Allahu';

  @override
  String get gloryBeToAllah => 'Slava Allahu';

  @override
  String get gloryBeToAllahTheMagnificent => 'Slava Allahu, Veličastnemu';

  @override
  String get goToHome => 'Pojdi na začetno stran';

  @override
  String get goldenEngraved => 'Zlato gravirano';

  @override
  String get greenJade => 'Zeleni žad';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Hanoj, Vietnam';

  @override
  String get haptic => 'Vibriranje';

  @override
  String get hasanatHub => 'Središče hasanata';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Hasbiyallahu la ilaha illa Huwa';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Domov';

  @override
  String get howYourDataIsHandled => 'Kako ravnamo z vašimi podatki';

  @override
  String get iSeekForgivenessFromAllah => 'Prosim Allaha za odpuščanje';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Pri Allahu iščem zatočišče pred prekletim šejtanom';

  @override
  String get immediateAlerts => 'Takojšnja opozorila';

  @override
  String get inTheNameOfAllah => 'V imenu Allaha';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Zares Allahu pripadamo in k Njemu se vračamo';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'Inna lillahi wa inna ilayhi rajiun';

  @override
  String get isha => 'Iša';

  @override
  String get jumadaAlAwwal => 'Džumadel-ula';

  @override
  String get jumadaAlThani => 'Džumadel-uhra';

  @override
  String get juz => 'DŽUZ';

  @override
  String get juz2 => 'Džuz';

  @override
  String get keepAdhanAlarmsReliable => 'Ohranite zanesljive alarme za ezan';

  @override
  String get keepItUpYouReDoingGreat => 'Kar tako! Odlično vam gre.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Ezan ostane zanesljiv tudi, ko je aplikacija zaprta.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'La hawla wa la quwwata illa billah';

  @override
  String get laIlahaIllallah => 'La ilaha illallah';

  @override
  String get language => 'Jezik';

  @override
  String get lapisLazuli => 'Lapis lazuli';

  @override
  String get last7Days => 'Zadnjih 7 dni';

  @override
  String get later => 'POZNEJE';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Začnimo vašo čudovito pot s Koranom.';

  @override
  String get letSPersonalizeYourExperience => 'Prilagodimo\nvašo izkušnjo';

  @override
  String get light => 'Svetla';

  @override
  String get lightMode => 'Svetli način';

  @override
  String get listenToOrReadAnyAyahToday =>
      'Danes poslušajte ali preberite kateri koli ajet';

  @override
  String get locating => 'Iskanje lokacije...';

  @override
  String get location => 'Lokacija';

  @override
  String get locationPermissionsAreDenied =>
      'Dovoljenja za lokacijo so zavrnjena';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Dovoljenja za lokacijo so trajno zavrnjena.';

  @override
  String get locationServicesAreDisabled =>
      'Lokacijske storitve so onemogočene.';

  @override
  String get longestStreak => 'Najdaljši niz';

  @override
  String get maghrib => 'Magrib';

  @override
  String get maybeLater => 'Mogoče pozneje';

  @override
  String get meccaSaudiArabia => 'Meka, Saudova Arabija';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'Moj Gospod, odpusti in usmili se';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Moj Gospod, potrebujem vsako dobro, ki mi ga pošlješ';

  @override
  String get myLordIncreaseMeInKnowledge => 'Moj Gospod, povečaj mi znanje';

  @override
  String get myLordMakeItEasyAndDoNot => 'Moj Gospod, olajšaj in ne otežuj';

  @override
  String get n => 'S';

  @override
  String get nameOptional => 'Ime (neobvezno)';

  @override
  String get next => 'Naprej';

  @override
  String get nextDhikr => 'Naslednji dhikr';

  @override
  String get nextPrayer => 'NASLEDNJI NAMAZ';

  @override
  String get night => 'NOČ';

  @override
  String get nightEmeraldInterface => 'Nočni smaragdni vmesnik';

  @override
  String get noBookmarksYet => 'Ni še zaznamkov';

  @override
  String get noon => 'OPOLDNE';

  @override
  String get north => 'Sever';

  @override
  String get northeast => 'Severovzhod';

  @override
  String get northwest => 'Severozahod';

  @override
  String get notificationsAlarm => 'Obvestila in alarm';

  @override
  String get notificationsForPrayerTimes => 'Obvestila za čase namaza';

  @override
  String get oAllahSendBlessingsUponMuhammad => 'O Allah, blagoslovi Muhammeda';

  @override
  String get oEverLivingOSustainer => 'O Večno Živi, o Vzdrževalec';

  @override
  String get openAutoStart => 'ODPRI SAMODEJNI ZAGON';

  @override
  String get optimizeAdhanPerformance => 'Optimiziraj delovanje ezana';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Naš Gospod, daj nam dobro na tem svetu';

  @override
  String get page => 'STRAN';

  @override
  String get pearl => 'Biser';

  @override
  String get personalizeYourAdhanNotifications =>
      'Prilagodite obvestila za ezan';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Hvala Allahu, Gospodarju svetov';

  @override
  String get prayerAlarms => 'Alarmi za namaz';

  @override
  String get prayerSchedule => 'Razpored namazov';

  @override
  String get prayerTimeNotifications => 'Obvestila o časih namaza';

  @override
  String get prayerTimesAreLoading => 'Časi namaza se nalagajo';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Časi namaza, kibla, branje Korana in tasbih v enem dnevnem spremljevalcu.';

  @override
  String get prayerQuranQibla => 'NAMAZ • KORAN • KIBLA';

  @override
  String get premiumThemes => 'Premium teme';

  @override
  String get preparingYourSpiritualJourney =>
      'Pripravljamo vašo duhovno pot...';

  @override
  String get previousDhikr => 'Prejšnji dhikr';

  @override
  String get privacyChoices => 'Izbire zasebnosti';

  @override
  String get privacyPolicy => 'Politika zasebnosti';

  @override
  String get qibla => 'Kibla';

  @override
  String get qiblaFinder => 'Iskalnik kible';

  @override
  String get qiblaMap => 'Zemljevid Qible';

  @override
  String get quran => 'Koran';

  @override
  String get quranPlayback => 'Predvajanje Korana';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro združuje čase namaza, kiblo, branje Korana in tasbih v enega preprostega dnevnega spremljevalca.';

  @override
  String get quranProPreferences => 'Nastavitve Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro shranjuje nastavitve uvajanja in napredka lokalno v tej napravi. Analitika se lahko uporablja za izboljšanje stabilnosti in kakovosti.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro shranjuje vaš napredek pri tasbihu lokalno v tej napravi. Analitika se lahko uporablja za izboljšanje stabilnosti aplikacije in kakovosti izdelka.';

  @override
  String get quranRecitation => 'Recitacija Korana';

  @override
  String get rabbanaAtinaFidDunyaHasanah => 'Rabbana atina fid-dunya hasanah';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'Rabbi inni lima anzalta ilayya min khayrin faqir';

  @override
  String get rabbiYassirWaLaTuassir => 'Rabbi yassir wa la tuassir';

  @override
  String get rabbiZidniIlma => 'Rabbi zidni ilma';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'Rabbighfir warham wa anta khayrur rahimin';

  @override
  String get rabiAlAwwal => 'Rebiul-evvel';

  @override
  String get rabiAlThani => 'Rebiul-ahir';

  @override
  String get rateApp => 'Oceni aplikacijo';

  @override
  String get rateQuranPro => 'Oceni Quran Pro';

  @override
  String get readListen => 'Beri in poslušaj';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Berite Koran ob čudovitih recitacijah.';

  @override
  String get recent => 'Nedavno';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Priporočeno za Xiaomi, Oppo, Vivo in Huawei';

  @override
  String get redCarnelian => 'Rdeči karneol';

  @override
  String get remindMeAt => 'Opomni me ob';

  @override
  String get removeAds => 'Odstrani oglase';

  @override
  String get requestingLocationPermission =>
      'Zahtevanje dovoljenja za lokacijo...';

  @override
  String get reset => 'Ponastavi';

  @override
  String get retry => 'Poskusi znova';

  @override
  String get returnToCompass => 'Nazaj na kompas';

  @override
  String get s => 'J';

  @override
  String get save => 'Shrani';

  @override
  String get saveGoal => 'Shrani cilj';

  @override
  String get searchSurahNumberArabic => 'Iskanje sure, številke, arabščine...';

  @override
  String get searchSurah => 'Iskanje sure...';

  @override
  String get selectLanguage => 'Izberi jezik';

  @override
  String get selectTheThemeYouLike => 'Izberite temo, ki vam je všeč';

  @override
  String get selectYourBead => 'Izberite svojo jagodo';

  @override
  String get shop => 'Trgovina';

  @override
  String get shopCustomization => 'Trgovina in prilagajanje';

  @override
  String get sound => 'Zvok';

  @override
  String get south => 'Jug';

  @override
  String get southeast => 'Jugovzhod';

  @override
  String get southwest => 'Jugozahod';

  @override
  String get specialOccasionsAndMore => 'Posebne priložnosti in še več';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Ocenjevanje v trgovini bo na voljo, ko bo produkcijska objava pripravljena.';

  @override
  String get subhanallahiWaBihamdihi => 'SubhanAllahi wa bihamdihi';

  @override
  String get subhanallahilAzim => 'SubhanAllahil Azim';

  @override
  String get sunset => 'SONČNI ZAHOD';

  @override
  String get supportQuranProOnTheStore => 'Podprite Quran Pro v trgovini';

  @override
  String get surah => 'Sura';

  @override
  String get tasbih => 'Tasbih';

  @override
  String get tasbihSettings => 'Nastavitve tasbiha';

  @override
  String get tellUsWhatToImprove => 'Povejte nam, kaj naj izboljšamo';

  @override
  String get termsOfUse => 'Pogoji uporabe';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Hvala, ker uporabljate Quran Pro. Ocenjevanje v trgovini bo na voljo, ko bo produkcijska objava pripravljena.';

  @override
  String get thereIsNoDeityExceptAllah => 'Ni boga razen Allaha';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Ni moči ne sile razen pri Allahu';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'To nam pomaga prilagoditi opomnike in slediti vašemu napredku.';

  @override
  String get tigerSEye => 'Tigrovo oko';

  @override
  String get today => 'Danes';

  @override
  String get total => 'Skupaj';

  @override
  String get totalHasanat => 'SKUPAJ HASANATA';

  @override
  String get trackProgress => 'Spremljaj napredek';

  @override
  String get trackYourReadingAndAchievements =>
      'Spremljajte svoje branje in dosežke.';

  @override
  String get tryAgain => 'Poskusite znova';

  @override
  String get undo => 'Razveljavi';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Odklenite vse teme in prilagoditve aplikacije';

  @override
  String get usageGuidelines => 'Smernice za uporabo';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Quran Pro uporabljajte spoštljivo za osebni ibadet, učenje in vsakodnevne islamske navade.';

  @override
  String get viewAll => 'Prikaži vse';

  @override
  String get w => 'Z';

  @override
  String get welcome => 'Dobrodošli';

  @override
  String get west => 'Zahod';

  @override
  String get yaHayyuYaQayyum => 'Ya Hayyu Ya Qayyum';

  @override
  String get youReAllSet => 'Vse je pripravljeno!';

  @override
  String get yourProgress => 'Vaš napredek';

  @override
  String get continueLabel => 'Nadaljuj';

  @override
  String get amethyst => 'Ametist';

  @override
  String get indonesian => 'Indonezijščina';

  @override
  String get turkish => 'Turščina';

  @override
  String get vietnamese => 'Vietnamščina';

  @override
  String get turquoise => 'Turkiz';

  @override
  String get wood => 'Les';

  @override
  String get left => 'še';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Ostanite navdahnjeni na domačem zaslonu.';

  @override
  String get settings => 'Nastavitve';

  @override
  String get rounds => 'Krogi';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Opomniki za molitev in alarm čez cel zaslon';

  @override
  String get holyMessage => 'Dnevni opomnik';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'Vse nastavitve aplikacije na enem mestu';

  @override
  String get aboutQuranProDescription =>
      'Časi molitev, Qibla, branje Qurana in Tasbih v enem dnevnem spremljevalcu.';

  @override
  String get feedbackDescription =>
      'Pošljite povratne informacije na support@quranpro.app. Vaši predlogi pomagajo izboljšati molitev, Quran, Qiblo in Tasbih.';

  @override
  String get stopAudio => 'Ustavi zvok';

  @override
  String get previousAyah => 'Prejšnja ayah';

  @override
  String get nextAyah => 'Naslednja ayah';

  @override
  String get reminderRing => 'Zvok vklopljen';

  @override
  String get reminderVibrate => 'Samo vibriranje';

  @override
  String get reminderSilent => 'Izklopljeno';

  @override
  String get darkMode => 'Temni način';

  @override
  String get unlimited => 'Neomejeno';

  @override
  String get skip => 'Preskoči';

  @override
  String get productUnavailableFriendly =>
      'Ta izdelek trenutno ni na voljo. Poskusite znova pozneje.';

  @override
  String get restorePurchases => 'Obnovi nakupe';

  @override
  String get calibratingCompass =>
      'Kalibriranje… premikajte telefon v obliki osmice';

  @override
  String get estimatedLocation => 'Ocenjena lokacija';

  @override
  String get exploreMore => 'Razišči';

  @override
  String get dailyToolkit => 'Vsakodnevna islamska orodja';

  @override
  String get toolkitMore => 'More';

  @override
  String get toolDescQibla => 'Find the exact Qibla direction anywhere';

  @override
  String get toolDescNames => 'Learn the 99 beautiful names and their meanings';

  @override
  String get toolDescQuran => 'Read, listen and reflect on the Quran every day';

  @override
  String get toolDescCalendar => 'Hijri dates and Islamic events at a glance';

  @override
  String get toolDescTasbih => 'Count your daily dhikr with ease';

  @override
  String get toolDescMessage => 'Open today\'s sacred message and reminder';

  @override
  String get toolDescGallery => 'Beautiful Islamic cards to save and share';

  @override
  String get toolDescAzkar => 'Morning and evening remembrance';

  @override
  String get toolDescKhatm => 'Plan and finish a complete Quran reading';

  @override
  String get toolDescZakat => 'Calculate the zakat you owe in seconds';

  @override
  String get toolDescGuide => 'Step-by-step wudu and prayer guide';

  @override
  String get toolDescQada => 'Track and make up missed prayers';

  @override
  String get toolDescRamadan => 'Suhoor, iftar and your Ramadan days';

  @override
  String get toolDescFasting => 'Track voluntary and obligatory fasts';

  @override
  String get toolGroupPrayer => 'Prayer';

  @override
  String get toolGroupQuran => 'Quran';

  @override
  String get toolGroupDaily => 'Daily';

  @override
  String get toolGroupUtilities => 'Utilities';

  @override
  String get namesOfAllah => '99 Allahovih imen';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Išči imena ali pomene';

  @override
  String get noNamesFound => 'Ni najdenih imen';

  @override
  String get islamicCalendar => 'Islamski koledar';

  @override
  String get hijriCalendarSubtitle => 'Datumi Hijri in islamski dogodki';

  @override
  String get upcomingIslamicEvents => 'Prihajajoči dogodki';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Čez $count dni',
      one: 'Jutri',
      zero: 'Danes',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Islamsko novo leto';

  @override
  String get eventAshura => 'Dan Ashure';

  @override
  String get eventMawlid => 'Mawlid an-Nabi';

  @override
  String get eventIsraMiraj => 'Isra in Mi\'raj';

  @override
  String get eventMidShaban => 'Sredina Sha\'bana';

  @override
  String get eventRamadanStart => 'Začetek Ramadana';

  @override
  String get eventLaylatAlQadr => 'Laylat al-Qadr';

  @override
  String get eventEidAlFitr => 'Eid al-Fitr';

  @override
  String get eventArafah => 'Dan Arafah';

  @override
  String get eventEidAlAdha => 'Eid al-Adha';

  @override
  String get hijriDateNote =>
      'Datumi Hijri so izračunani (Umm al-Qura) in se lahko za en dan razlikujejo od lokalnega opazovanja lune.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'Najboljši med vami so tisti z najlepšim vedenjem in značajem. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'Allah ne gleda vaših oblik in premoženja, temveč gleda vaša srca in vaša dejanja. (Muslim)';

  @override
  String get holyMessageText3 =>
      'Allahu so najljubša tista dejanja, ki so najbolj stalna, čeprav so majhna. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'Prijaznost je znamenje vere, in kdor ni prijazen, nima vere. (Muslim)';

  @override
  String get holyMessageText5 => 'Reci dobro besedo ali molči. (Bukhari)';

  @override
  String get aboutTagline =>
      'Vaš dnevni spremljevalec za molitev, Quran in spominjanje Allaha.';

  @override
  String get aboutFeaturesTitle => 'Kaj je v aplikaciji';

  @override
  String get aboutFeaturePrayerTitle => 'Časi molitev in Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Natančni časi za vašo lokacijo z alarmi Adhan čez cel zaslon.';

  @override
  String get aboutFeatureQiblaTitle => 'Smer Qible';

  @override
  String get aboutFeatureQiblaBody =>
      'Kompas, ki kaže proti Kabi, kjer koli ste.';

  @override
  String get aboutFeatureQuranTitle => 'Berite Quran';

  @override
  String get aboutFeatureQuranBody =>
      'Vseh 114 sur z zaznamki, da nadaljujete tam, kjer ste končali.';

  @override
  String get aboutFeatureTasbihTitle => 'Digitalni Tasbih';

  @override
  String get aboutFeatureTasbihBody => 'Štejte svoj dhikr z enim dotikom.';

  @override
  String get aboutFeatureNamesTitle => '99 imen in islamski koledar';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, datumi Hijri in islamski prazniki.';

  @override
  String get aboutFeatureReminderTitle => 'Dnevni opomniki in nizi';

  @override
  String get aboutFeatureReminderBody =>
      'Vsak dan hadis in nizi, ki vam pomagajo ostati dosledni.';

  @override
  String get prayerTracker => 'Sledenje molitvam';

  @override
  String get prayerTrackerSubtitle => 'Označite molitve, ko jih opravite';

  @override
  String prayedToday(int count) {
    return 'Danes opravljenih $count/5';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'Označi $prayer kot opravljeno';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer se še ni začela';
  }

  @override
  String get tapTimelineToMark => 'Tapnite čas molitve, da ga označite';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer označena kot opravljena (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Niz $count dni',
      one: 'Niz 1 dneva',
      zero: 'Še ni niza',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Izpolnjenost';

  @override
  String get totalPrayersLogged => 'Zabeležene molitve';

  @override
  String get todayPrayers => 'Danes';

  @override
  String get fullDayStreakHint =>
      'Niz šteje dneve, ko je označenih vseh pet molitev.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Osredotočite se povsem na svoje bogoslužje, brez oglasov.';

  @override
  String get paywallChoosePlan => 'Izberite svoj paket';

  @override
  String paywallContinue(String price) {
    return 'Nadaljuj · $price';
  }

  @override
  String get paywallOneTimeNote => 'Enkratno plačilo. Ni naročnina.';

  @override
  String get paywallBenefitNoAds => 'Brez oglasov na vseh zaslonih';

  @override
  String get paywallBenefitFocus => 'Berite Quran in molite brez motenj';

  @override
  String get paywallBenefitLifetime => 'Plačajte enkrat, obdržite za vedno';

  @override
  String get paywallBenefitSupport =>
      'Podprite prihodnje posodobitve Quran Pro';

  @override
  String get paywallLifetime => 'Doživljenjsko';

  @override
  String get periodModeTitle => 'Način menstruacije';

  @override
  String get periodModeOff =>
      'Ustavite sledenje v dneh, ko ne molite. Vaš niz se ohrani.';

  @override
  String periodModeOn(String date) {
    return 'Vklopljeno od $date. Ti dnevi ne prekinejo vašega niza.';
  }

  @override
  String get periodExcusedDay => 'Opravičen';

  @override
  String get periodLongPressHint =>
      'Dolgo pritisnite datum, da ga označite kot opravičen dan.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'Petek je: pripravite se na Jumu\'ah in preberite Surah Al-Kahf.';

  @override
  String get fridayReminderSetting => 'Petkov opomnik';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah in Surah Al-Kahf, petek ob 10:00';

  @override
  String get azkarMorning => 'Jutranji azkar';

  @override
  String get azkarEvening => 'Večerni azkar';

  @override
  String get azkarMorningReminderBody =>
      'Dan začnite z jutranjim spominjanjem.';

  @override
  String get azkarEveningReminderBody => 'Čas za večerno spominjanje.';

  @override
  String get azkarReminderSetting => 'Opomniki azkar';

  @override
  String get azkarReminderSettingSubtitle =>
      'Zjutraj ob 7:00 in zvečer ob 17:00';

  @override
  String get islamicRemindersChannel => 'Islamski opomniki';

  @override
  String get addHomeWidget => 'Dodaj pripomoček na domači zaslon';

  @override
  String get addHomeWidgetSubtitle =>
      'Naslednja molitev in odštevanje na prvi pogled';

  @override
  String get addHomeWidgetUnsupported =>
      'Vaš zaganjalnik ne more dodati pripomočkov iz aplikacije. Dolgo pritisnite domači zaslon, odprite Pripomočke in izberite Quran Pro.';

  @override
  String get countdownNotification => 'Odštevanje v obvestilih';

  @override
  String get countdownNotificationSubtitle =>
      'Naslednjo molitev in preostali čas obdrži v vrstici obvestil';

  @override
  String get azkarTitle => 'Duas in Azkar';

  @override
  String get azkarSubtitle => 'Dnevno spominjanje iz Hisn al-Muslim';

  @override
  String azkarCount(int count) {
    return '$count azkar';
  }

  @override
  String azkarRepeat(int count) {
    return 'Ponovi $count×';
  }

  @override
  String get azkarTapToCount => 'Tapnite kartico za štetje';

  @override
  String get azkarDone => 'Končano';

  @override
  String get azkarAllDone => 'Vse opravljeno. Naj Allah sprejme od vas.';

  @override
  String get azkarReset => 'Začni znova';

  @override
  String azkarSource(String source) {
    return 'Vir: $source';
  }

  @override
  String get azkarCatMorning => 'Jutro';

  @override
  String get azkarCatEvening => 'Večer';

  @override
  String get azkarCatAfterPrayer => 'Po molitvi';

  @override
  String get azkarCatSleep => 'Pred spanjem';

  @override
  String get azkarCatWaking => 'Ob prebujanju';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Mošeja';

  @override
  String get azkarCatHome => 'Odhod od doma in vrnitev';

  @override
  String get azkarCatFood => 'Jedenje';

  @override
  String get azkarCatTravel => 'Potovanje';

  @override
  String get azkarCatDistress => 'Tesnoba in stiska';

  @override
  String get azkarCatForgiveness => 'Prošnja za odpuščanje';

  @override
  String get azkarCatPraise => 'Poveličevanje Allaha';

  @override
  String get widgetPromptTitle => 'Časi molitev na domačem zaslonu';

  @override
  String get widgetPromptBody =>
      'Poglejte naslednjo molitev in odštevanje v živo, ne da bi odprli aplikacijo.';

  @override
  String get widgetPromptAdd => 'Dodaj pripomoček';

  @override
  String get widgetPromptLater => 'Morda pozneje';

  @override
  String get khatmTitle => 'Načrtovalnik Khatm';

  @override
  String get khatmSubtitle => 'Preberite celoten Quran po načrtu';

  @override
  String get khatmChoosePlan => 'Preberi Quran v';

  @override
  String khatmDays(int days) {
    return '$days dneh';
  }

  @override
  String get khatmStart => 'Začni načrt';

  @override
  String get khatmToday => 'Današnje branje';

  @override
  String khatmPages(int from, int to) {
    return 'Strani $from – $to';
  }

  @override
  String get khatmMarkDone => 'Prebral/a sem današnji del';

  @override
  String get khatmTodayDone => 'Današnji del je opravljen';

  @override
  String khatmProgress(int page) {
    return '$page / 604 strani';
  }

  @override
  String khatmDaysLeft(int days) {
    return 'Še $days dni';
  }

  @override
  String get khatmCurrentPage => 'Prebrane strani';

  @override
  String get khatmFinished => 'Prebrali ste Quran! Naj Allah sprejme.';

  @override
  String get khatmStartAgain => 'Začni nov khatm';

  @override
  String khatmCompleted(int count) {
    return 'Dokončani khatmi: $count';
  }

  @override
  String get khatmChangePlan => 'Spremeni načrt';

  @override
  String get qadaTitle => 'Molitve Qada';

  @override
  String get qadaSubtitle =>
      'Sledite zamujenim molitvam, ki jih je treba nadoknaditi';

  @override
  String qadaOwedTotal(int count) {
    return '$count molitev za nadoknaditev';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count nadoknajenih';
  }

  @override
  String get qadaMakeUp => 'Nadoknadena ena';

  @override
  String get qadaEstimate => 'Dodaj zamujene dni';

  @override
  String get qadaEstimateHint => 'Doda po eno od vsake molitve na dan';

  @override
  String get qadaDaysField => 'Dnevi';

  @override
  String get qadaAdd => 'Dodaj';

  @override
  String khatmPerDay(int pages) {
    return 'Približno $pages strani na dan';
  }

  @override
  String get zakatTitle => 'Kalkulator Zakat';

  @override
  String get zakatSubtitle => '2,5 % prihrankov nad nisabom';

  @override
  String get zakatAssets => 'Kaj imate';

  @override
  String get zakatCash => 'Gotovina in stanje na računih';

  @override
  String get zakatGoldGrams => 'Zlato (grami)';

  @override
  String get zakatSilverGrams => 'Srebro (grami)';

  @override
  String get zakatInvestments => 'Naložbe in trgovsko blago';

  @override
  String get zakatReceivables => 'Denar, ki vam ga dolgujejo';

  @override
  String get zakatDebts => 'Zapadli dolgovi';

  @override
  String get zakatPrices => 'Današnje cene (za gram)';

  @override
  String get zakatGoldPrice => 'Cena zlata';

  @override
  String get zakatSilverPrice => 'Cena srebra';

  @override
  String get zakatNisabBasis => 'Nisab temelji na';

  @override
  String get zakatGoldNisab => 'Zlato (85 g)';

  @override
  String get zakatSilverNisab => 'Srebro (595 g)';

  @override
  String get zakatNetWealth => 'Premoženje, obdavčeno z zakatom';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Zakat za plačilo';

  @override
  String get zakatBelowNisab => 'Pod nisabom: zakat ni dolžan.';

  @override
  String get zakatNeedPrice =>
      'Vnesite ceno zlata ali srebra za izračun nisaba.';

  @override
  String get zakatDisclaimer =>
      'Zakat je dolžan od premoženja, ki ga imate celo lunarno leto. Za posebne primere vprašajte učenjaka.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar in vaši posti';

  @override
  String ramadanDaysUntil(int days) {
    return '$days dni do Ramadana';
  }

  @override
  String ramadanDayOf(int day) {
    return '$day. dan Ramadana';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor se konča';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Do Iftarja';

  @override
  String get ramadanUntilSuhoor => 'Do konca Suhoorja';

  @override
  String get ramadanFastLog => 'Moji posti';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total dni posta';
  }

  @override
  String get ramadanFastHint => 'Tapnite dan, da ga označite kot postnega.';

  @override
  String get ramadanSuhoorReminder => 'Opomnik za Suhoor';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      '45 minut pred Fajr, med Ramadanom';

  @override
  String get ramadanSuhoorNotificationTitle => 'Čas za Suhoor';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr je ob $time. Jejte in pijte pred tem.';
  }

  @override
  String get ramadanNeedLocation =>
      'Za Suhoor in Iftar so potrebni časi molitev.';

  @override
  String get ramadanDuaIftar => 'Dua ob Iftarju';

  @override
  String get azkarCatIftar => 'Prekinitev posta';

  @override
  String get azkarCatQForgiveness => 'Forgiveness';

  @override
  String get azkarCatQRepentance => 'Repentance';

  @override
  String get azkarCatQMercy => 'Mercy';

  @override
  String get azkarCatQReverence => 'Steadfast faith';

  @override
  String get azkarCatQFamily => 'Spouse & children';

  @override
  String get azkarCatQParents => 'Parents';

  @override
  String get azkarCatQPatience => 'Patience & hardship';

  @override
  String get azkarCatQJustice => 'Justice & protection';

  @override
  String get azkarCatQRizq => 'Provision (rizq)';

  @override
  String get azkarCatQKnowledge => 'Knowledge';

  @override
  String get azkarCatQDaily => 'Everyday duas';

  @override
  String get azkarQuranDuas => 'Duas from the Quran';

  @override
  String get azkarQuranDuasNote =>
      'Supplications of the prophets and believers, word for word from the Quran.';

  @override
  String get verseOfTheDay => 'Ayah dneva';

  @override
  String get shortcutsNow => 'Zdaj';

  @override
  String get shortcutKhatmToday => 'Današnje branje Qurana';

  @override
  String get shortcutStartKhatm => 'Načrtuj khatm';

  @override
  String get hifzTitle => 'Uči se na pamet';

  @override
  String get hifzSubtitle => 'Ponavljaj ayah, dokler ti ne ostanejo v spominu';

  @override
  String hifzRange(int from, int to) {
    return 'Ayah $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Ponovi vsako ayah';

  @override
  String get hifzRounds => 'Ponovi celoten obseg';

  @override
  String get hifzEndless => 'Dokler ne ustavim';

  @override
  String get hifzHideText => 'Skrij arabsko besedilo';

  @override
  String get hifzHideTextHint => 'Tapni ayah, da se preveriš';

  @override
  String get hifzStart => 'Začni učenje na pamet';

  @override
  String get hifzStop => 'Ustavi';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Ayah $ayah · $rep/$reps · krog $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Vodnik za Wudu in Salah';

  @override
  String get guideSubtitle => 'Korak za korakom';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'Sledi običajni sunitski praksi. Nekatere podrobnosti se med šolami razlikujejo; ravnajte se po tem, kar ste se naučili.';

  @override
  String guideStep(int n) {
    return 'Korak $n';
  }

  @override
  String get wudu1T => 'Namera in Bismillah';

  @override
  String get wudu1B =>
      'V srcu izrazite namero za wudu in nato recite Bismillah.';

  @override
  String get wudu2T => 'Umijte roke';

  @override
  String get wudu2B => 'Umijte obe roki do zapestij trikrat, tudi med prsti.';

  @override
  String get wudu3T => 'Izperite usta';

  @override
  String get wudu3B =>
      'V usta vzemite vodo, jo premešajte in izpljunite, trikrat.';

  @override
  String get wudu4T => 'Izperite nos';

  @override
  String get wudu4B =>
      'Z desno roko vdihnite vodo v nos in jo z levo izpihnite, trikrat.';

  @override
  String get wudu5T => 'Umijte obraz';

  @override
  String get wudu5B =>
      'Umijte ves obraz, od las do brade in od ušesa do ušesa, trikrat.';

  @override
  String get wudu6T => 'Umijte roke do komolcev';

  @override
  String get wudu6B =>
      'Desno roko umijte od konic prstov do vključno komolca trikrat, nato levo.';

  @override
  String get wudu7T => 'Obrišite glavo';

  @override
  String get wudu7B =>
      'Z mokrimi rokami enkrat obrišite glavo od spredaj nazaj in spet nazaj.';

  @override
  String get wudu8T => 'Obrišite ušesa';

  @override
  String get wudu8B =>
      'Enkrat obrišite notranjost ušes s kazalci in zadnji del s palci.';

  @override
  String get wudu9T => 'Umijte stopala';

  @override
  String get wudu9B =>
      'Desno stopalo umijte do vključno gležnja trikrat, tudi med prsti, nato levo.';

  @override
  String get wudu10T => 'Dua po wudu';

  @override
  String get wudu10B =>
      'Izrecite pričevanje in prosite Allaha, naj vas očisti.';

  @override
  String get salah1T => 'Obrnite se proti Qibli';

  @override
  String get salah1B =>
      'Stojte obrnjeni proti Qibli z wudu in v srcu izrazite namero za molitev.';

  @override
  String get salah2T => 'Uvodni takbir';

  @override
  String get salah2B => 'Dvignite roke in za začetek recite Allahu Akbar.';

  @override
  String get salah3T => 'Stoja in recitacija';

  @override
  String get salah3B =>
      'Desno roko položite na levo. Recitirajte Surah Al-Fatiha, nato še eno suro ali nekaj ayah.';

  @override
  String get salah4T => 'Priklon (rukoo)';

  @override
  String get salah4B =>
      'Recite Allahu Akbar in se priklonite z zravnanim hrbtom in rokami na kolenih.';

  @override
  String get salah5T => 'Vstajanje iz rukoo';

  @override
  String get salah5B =>
      'Vstanite in recite prvo frazo, ko ste vzravnani, pa drugo.';

  @override
  String get salah6T => 'Padec na tla (sujood)';

  @override
  String get salah6B =>
      'Recite Allahu Akbar in padite na čelo in nos, obe dlani, obe koleni in prste na nogah.';

  @override
  String get salah7T => 'Sedenje med padci';

  @override
  String get salah7B =>
      'Recite Allahu Akbar, na kratko sedite, nato na enak način opravite drugi sujood. S tem je ena rak\'ah končana.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B =>
      'Po vsaki drugi rak\'ah sedite in recitirajte tashahhud.';

  @override
  String get salah9T => 'Blagoslov za Preroka';

  @override
  String get salah9B =>
      'V zadnjem sedenju po tashahhud pošljite blagoslov Preroku ﷺ.';

  @override
  String get salah10T => 'Sklepni salam';

  @override
  String get salah10B =>
      'Obrnite obraz na desno in nato na levo ter vsakič recite As-salamu alaykum wa rahmatullah.';

  @override
  String get salahRakahs =>
      'Obvezne rak\'ah: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer opravljena';
  }

  @override
  String get prayerDoneAccept => 'Naj Allah sprejme tvojo molitev';

  @override
  String prayerDoneToday(int count) {
    return 'Danes: $count/5 molitev';
  }

  @override
  String get prayerDoneAllFive => 'Vseh pet molitev danes opravljenih!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count hasanat';
  }

  @override
  String get prayerDoneContinue => 'Nadaljuj';

  @override
  String get prayerDoneDouble => 'x2 · Poglej oglas';

  @override
  String get prayerDoneDoubled => 'Podvojeno!';

  @override
  String get alarmStop => 'USTAVI';

  @override
  String get alarmSwipeHint => 'Podrsajte gor ali dol za ustavitev';

  @override
  String get alarmOpenApp => 'Odpri aplikacijo';

  @override
  String get alarmPrayNow => 'Pray now';

  @override
  String get alarmReadQuran => 'Quran';

  @override
  String get alarmQiblaDirection => 'Qibla direction';

  @override
  String get alarmMute => 'Mute athan';

  @override
  String get alarmUnmute => 'Unmute athan';

  @override
  String get splashAdsNotice => 'To dejanje lahko vsebuje oglase';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'Po $fajr in po $asr';
  }

  @override
  String get azkarDoneToday => 'Danes opravljeno';

  @override
  String get skinsTitle => 'Teme';

  @override
  String get skinsSettingsSubtitle => 'Teme aplikacije in jagode tasbiha';

  @override
  String get skinsTabApp => 'Tema aplikacije';

  @override
  String get skinsTabBeads => 'Jagode tasbiha';

  @override
  String get skinEmerald => 'Smaragd';

  @override
  String get skinEmeraldDesc => 'Globok smaragd z mehkim zlatom';

  @override
  String get skinDesert => 'Puščavski somrak';

  @override
  String get skinDesertDesc => 'Topel pesek, jantarna svetloba, sipine';

  @override
  String get skinMedina => 'Medinska noč';

  @override
  String get skinMedinaDesc => 'Polnočni indigo, polmesec in zvezde';

  @override
  String get skinAndalus => 'Andaluzijski rubin';

  @override
  String get skinAndalusDesc => 'Bordo in rožnato zlato pod podkvastimi loki';

  @override
  String get skinIsfahan => 'Isfahanske ploščice';

  @override
  String get skinIsfahanDesc => 'Turkizne ploščice z osemkrakimi zvezdami';

  @override
  String get skinAmethyst => 'Ametist';

  @override
  String get skinAmethystDesc => 'Vijolična noč s prepletenimi krogi';

  @override
  String get skinOnyxGold => 'Oniks in zlato';

  @override
  String get skinOnyxGoldDesc => 'Črn kot oglje, čista zlata mreža in okvir';

  @override
  String get skinRamadan => 'Ramazanska noč';

  @override
  String get skinRamadanDesc =>
      'Kraljevsko modra, zlati svetilniki, kupole in polmesec';

  @override
  String get beadWood => 'Agarovina';

  @override
  String get beadJade => 'Zeleni žad';

  @override
  String get beadOnyx => 'Črni oniks';

  @override
  String get beadLapis => 'Lapis lazuli';

  @override
  String get beadCarnelian => 'Rdeči karneol';

  @override
  String get beadPearl => 'Biser';

  @override
  String get beadAmethyst => 'Ametist';

  @override
  String get beadTurquoise => 'Turkiz';

  @override
  String get beadTigersEye => 'Tigrovo oko';

  @override
  String get beadGolden => 'Zlata filigrana';

  @override
  String get skinInUse => 'V uporabi';

  @override
  String get skinApply => 'Uporabi';

  @override
  String get skinFree => 'Brezplačno';

  @override
  String get skinLocked => 'Zaklenjeno';

  @override
  String skinUnlockHasanat(String count) {
    return 'Dosezi $count hasanatov';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Dosezi $count zikrov';
  }

  @override
  String get skinWatchAd => 'Oglej si oglas: preizkusi za 3 dni';

  @override
  String get skinPremiumOnly => 'Samo Premium';

  @override
  String get skinGetPremium => 'Odkleni za vedno s Premium';

  @override
  String get skinAdNotReady =>
      'Oglas še ni pripravljen. Poskusi znova čez trenutek.';

  @override
  String skinUnlockedToast(String name) {
    return '$name odklenjeno!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Tvoji hasanati: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Tvoji zikri: $count';
  }

  @override
  String get skinChooseBeads => 'Izberi jagode';

  @override
  String skinTrialLeft(String time) {
    return 'Preizkus · še $time';
  }

  @override
  String skinTrialToast(String name) {
    return '$name odklenjeno za 3 dni';
  }

  @override
  String get skinRamadanFreeHint => 'Brezplačno vsak ramazan';

  @override
  String get skinsTabFrames => 'Okvirji';

  @override
  String get frameHint => 'Okvir okoli naslova sure. Vsi brezplačni.';

  @override
  String get skinsTabCompass => 'Compass';

  @override
  String get compassFollowTheme => 'Match theme';

  @override
  String get compassHint => 'Premium compasses with live effects';

  @override
  String get compassChange => 'Change compass';

  @override
  String get compassCrystalEmerald => 'Crystal Emerald';

  @override
  String get compassBrassFiligree => 'Brass Filigree';

  @override
  String get compassMalachite => 'Golden Malachite';

  @override
  String get compassIvoryEbony => 'Ivory & Ebony';

  @override
  String get compassStainedGlass => 'Stained Glass';

  @override
  String get compassAstrolabe => 'Astrolabe';

  @override
  String get frameNone => 'Brez okvirja';

  @override
  String get frameCartouche => 'Kartuša';

  @override
  String get frameClassic => 'Klasično zlato';

  @override
  String get frameMihrab => 'Mihrabski lok';

  @override
  String get frameOttoman => 'Otomanski';

  @override
  String get frameStar => 'Zvezdasti konci';

  @override
  String get frameVine => 'Vitica trte';

  @override
  String get frameBeads => 'Biserni rob';

  @override
  String get frameRoyal => 'Kraljevska krona';

  @override
  String get notificationPermissionNeeded =>
      'Dovoli obvestila v nastavitvah, da boš prejel ta opomnik.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Nove teme in jagode: preizkusite vse brezplačno 7 dni. Še $time';
  }

  @override
  String get newBadge => 'NOVO';

  @override
  String get iapSuccessTitle => 'Nakup je končan';

  @override
  String iapSuccessBody(String product) {
    return '$product je zdaj vaš. Hvala, ker podpirate aplikacijo!';
  }

  @override
  String get iapRestoredTitle => 'Nakup je obnovljen';

  @override
  String iapRestoredBody(String product) {
    return '$product je na tej napravi spet aktiven.';
  }

  @override
  String get iapFailedTitle => 'Nakup ni uspel';

  @override
  String get iapFailedBody =>
      'Nič vam ni bilo zaračunano. Preverite povezavo in način plačila ter poskusite znova.';

  @override
  String get iapUnlockSkins => 'Vse teme in jagode tasbiha so odklenjene';

  @override
  String get iapChooseTheme => 'Izberite temo';

  @override
  String get hifzGuide =>
      'Tapnite tukaj za učenje na pamet: ponavljajte ajete in skrijte besedilo, da se preizkusite';

  @override
  String get gotIt => 'Razumem';

  @override
  String skinWatchAdDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Watch an ad: try it for $days days',
      one: 'Watch an ad: try it for 1 day',
    );
    return '$_temp0';
  }

  @override
  String skinWatchAdHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Watch an ad: try it for $hours hours',
      one: 'Watch an ad: try it for 1 hour',
    );
    return '$_temp0';
  }

  @override
  String skinTrialToastDays(String name, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$name unlocked for $days days',
      one: '$name unlocked for 1 day',
    );
    return '$_temp0';
  }

  @override
  String skinTrialToastHours(String name, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$name unlocked for $hours hours',
      one: '$name unlocked for 1 hour',
    );
    return '$_temp0';
  }

  @override
  String get skinUnlockButton => 'Unlock';

  @override
  String get offlineDownloads => 'Offline downloads';

  @override
  String get offlineDownloadsSubtitle =>
      'Read and listen to the Quran without internet';

  @override
  String get offlineTranslationTitle => 'Quran translation';

  @override
  String offlineTranslationSaved(int saved) {
    return '$saved of 114 surahs saved';
  }

  @override
  String get offlineTranslationBuiltIn =>
      'The Arabic text and English translation are built in and always work offline.';

  @override
  String get offlineDownloadAll => 'Download all';

  @override
  String get offlineAudioTitle => 'Recitation audio';

  @override
  String offlineAudioUsed(String reciter, String size) {
    return '$reciter · $size on this device';
  }

  @override
  String offlineAudioFreeLimit(int count) {
    return 'Free: keep up to $count surahs offline. Premium: unlimited, and download the whole Quran in one tap.';
  }

  @override
  String get offlineAudioDownloadQuran => 'Download the whole Quran';

  @override
  String get offlineDownloadFailed =>
      'Download stopped. Check your connection and try again.';

  @override
  String get offlineRemoveDownload => 'Remove download';

  @override
  String get offlineLimitTitle => 'Free download limit reached';

  @override
  String offlineLimitBody(int count) {
    return 'You can keep $count surahs offline for free. Remove one, or go Premium for unlimited offline audio.';
  }

  @override
  String get offlineGoPremium => 'Go Premium';

  @override
  String get offlineDownloadAudio => 'Download audio';

  @override
  String get offlineAvailable => 'Available offline';

  @override
  String get premiumYearlyTitle => 'Premium · Yearly';

  @override
  String get premiumYearlyDesc =>
      'No ads, all themes, unlimited offline Quran audio';

  @override
  String get premiumLifetimeTitle => 'Premium · Lifetime';

  @override
  String get premiumLifetimeDesc => 'Everything in Premium, pay once';

  @override
  String get paywallBenefitOfflineAudio => 'Listen to the whole Quran offline';

  @override
  String get paywallSubscriptionNote =>
      'Renews every year. Cancel anytime in Google Play.';

  @override
  String get premiumMonthlyTitle => 'Premium · Monthly';

  @override
  String get premiumMonthlyDesc => 'Everything in Premium, billed monthly';

  @override
  String paywallFreeTrialDays(int days) {
    return '$days-day free trial';
  }

  @override
  String paywallStartTrial(int days) {
    return 'Start $days-day free trial';
  }

  @override
  String paywallTrialNote(int days, String price) {
    return 'Free for $days days, then $price/year. Cancel anytime in Google Play.';
  }

  @override
  String paywallTrialNoteMonthly(int days, String price) {
    return 'Free for $days days, then $price/month. Cancel anytime in Google Play.';
  }

  @override
  String get paywallMonthlyNote =>
      'Renews every month. Cancel anytime in Google Play.';

  @override
  String get skinPrayerTime => 'Prayer Times';

  @override
  String get skinPrayerTimeDesc =>
      'Changes with each prayer: Fajr, Dhuhr, Asr, Maghrib, Isha';

  @override
  String get skinRamadanPremiumNote => 'Premium · Free during Ramadan';

  @override
  String get skinRamadanFreeBadge => 'Free in Ramadan';

  @override
  String get skinPrayerTimeBadge => 'Auto';

  @override
  String pointsBalance(int points) {
    return '$points pts';
  }

  @override
  String get pointsTasksTitle => 'Today\'s tasks';

  @override
  String get pointsTasksSubtitle =>
      'Earn points to unlock skins and beads forever';

  @override
  String get pointsTaskPrayers => 'Mark all 5 prayers';

  @override
  String get pointsTaskQuran => 'Read the Quran for 2 minutes';

  @override
  String get pointsTaskTasbih => 'Tasbih 100 times';

  @override
  String get pointsTaskAzkar => 'Finish one azkar';

  @override
  String pointsTaskWatchAd(int done, int total) {
    return 'Watch a short ad ($done/$total)';
  }

  @override
  String pointsRedeem(int points) {
    return 'Use $points points · unlock forever';
  }

  @override
  String pointsNeedMore(int points) {
    return '$points more points needed';
  }

  @override
  String pointsUnlockedToast(String name) {
    return '$name unlocked forever';
  }

  @override
  String pointsEarnedToast(int points) {
    return '+$points points';
  }

  @override
  String get pointsTasksButton => 'Tasks';

  @override
  String get reciterTitle => 'Reciter';

  @override
  String get reciterSubtitle =>
      'Tap play to hear any reciter. Alafasy is free; the others open with a short ad or Premium.';

  @override
  String get reciterStyleMurattal => 'Murattal';

  @override
  String get reciterStyleMujawwad => 'Mujawwad';

  @override
  String get reciterStyleMuallim => 'Muallim (teaching)';

  @override
  String get reciterWordHighlight => 'Word-by-word highlight';

  @override
  String reciterDownloaded(int count) {
    return '$count surahs downloaded';
  }

  @override
  String get reciterPreview => 'Preview';

  @override
  String get reciterChange => 'Change';

  @override
  String reciterChanged(String name) {
    return 'Now reciting: $name';
  }

  @override
  String reciterLockedTitle(String name) {
    return 'Recite with $name';
  }

  @override
  String reciterLockedBody(int hours) {
    return 'Previews are free. Watch a short ad to recite with this reciter for $hours hours, or get Premium for every reciter.';
  }

  @override
  String reciterWatchAd(int hours) {
    return 'Watch an ad · $hours hours';
  }

  @override
  String get reciterUnlockAll => 'Every reciter with Premium';

  @override
  String reciterHoursLeft(int hours) {
    return '$hours h left';
  }

  @override
  String reciterExpired(String name, String free) {
    return 'Your time with $name has ended. Now reciting: $free';
  }

  @override
  String get paywallBenefitReciters => 'Every Quran reciter, no ads to unlock';

  @override
  String get galleryTitle => 'Islamic Gallery';

  @override
  String get galleryTabAll => 'All';

  @override
  String get galleryRamadan => 'Ramadan';

  @override
  String get galleryJumma => 'Jumma';

  @override
  String get galleryHajj => 'Hajj';

  @override
  String get galleryEidAdha => 'Eid Al Adha';

  @override
  String get galleryEidFitr => 'Eid Al Fitr';

  @override
  String get galleryLoadError =>
      'Couldn\'t load cards. Check your connection and try again.';

  @override
  String get galleryEmpty => 'No cards here yet.';

  @override
  String get galleryPremiumHint =>
      'Premium artwork · watch a short ad to download or share it';

  @override
  String get galleryAdSkipped => 'Watch the whole ad to unlock this artwork';

  @override
  String get toolkitKhatm => 'Khatm';

  @override
  String get toolkitZakat => 'Zakat';

  @override
  String get toolkitGuide => 'Wudu & Salah';

  @override
  String get toolkitQada => 'Qada prayers';

  @override
  String get toolkitFasting => 'Fasting';

  @override
  String get fastingTitle => 'Fasting tracker';

  @override
  String get fastingSubtitle => 'Sunnah fasts, make-up days and your log';

  @override
  String get fastingToday => 'Today';

  @override
  String get fastDayEid => 'Eid: fasting is not allowed';

  @override
  String get fastDayTashreeq => 'Days of Tashreeq: fasting is not allowed';

  @override
  String get fastDayRamadan => 'Ramadan: obligatory fast';

  @override
  String get fastDayArafah => 'Day of Arafah';

  @override
  String get fastDayAshura => 'Ashura (10 Muharram)';

  @override
  String get fastDayTasua => 'Tasu\'a (9 Muharram)';

  @override
  String get fastDayDhulHijjah => 'First days of Dhu al-Hijjah';

  @override
  String get fastDayWhiteDays => 'White days (13–15)';

  @override
  String get fastDayMonday => 'Monday fast';

  @override
  String get fastDayThursday => 'Thursday fast';

  @override
  String get fastDayShawwal => 'Six days of Shawwal';

  @override
  String get fastDayOrdinary => 'No special fast today';

  @override
  String get fastingSunnahTag => 'Sunnah';

  @override
  String get fastingMarkToday => 'I\'m fasting today';

  @override
  String get fastingMarkedToday => 'Fasting today';

  @override
  String get fastingQadaTitle => 'Ramadan days to make up';

  @override
  String fastingQadaOwed(int count) {
    return '$count left';
  }

  @override
  String fastingQadaDone(int count) {
    return '$count made up';
  }

  @override
  String get fastingLogAsSunnah => 'Sunnah or voluntary fast';

  @override
  String get fastingLogAsQada => 'Making up a Ramadan day';

  @override
  String get fastingClear => 'Not fasted';

  @override
  String fastingThisMonth(int count) {
    return '$count days fasted this month';
  }

  @override
  String get fastingUpcoming => 'Upcoming Sunnah fasts';

  @override
  String fastingInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'In $days days',
      one: 'Tomorrow',
      zero: 'Today',
    );
    return '$_temp0';
  }

  @override
  String get fastingLegendFasted => 'Fasted';

  @override
  String get fastingLegendForbidden => 'No fasting';

  @override
  String get fastingFutureDay => 'You can log a day once it comes.';

  @override
  String get fastingForbiddenDay => 'Fasting is not allowed on this day.';

  @override
  String get galleryDownload => 'Download';

  @override
  String get galleryShare => 'Share';

  @override
  String galleryDownloading(int percent) {
    return 'Downloading $percent%';
  }

  @override
  String get galleryPreparing => 'Preparing…';

  @override
  String get gallerySaved => 'Saved to Photos';

  @override
  String get gallerySaveFailed => 'Couldn\'t save the image. Try again.';

  @override
  String get galleryShareFailed => 'Couldn\'t share the image. Try again.';

  @override
  String get galleryPermissionTitle => 'Allow photo access';

  @override
  String galleryPermissionBody(String app) {
    return 'To save cards, allow $app to add photos in Settings.';
  }

  @override
  String get galleryOpenSettings => 'Open Settings';

  @override
  String galleryShareText(String app) {
    return 'Sent from $app';
  }

  @override
  String get galleryQuotes => 'Quotes';

  @override
  String get shareImageTitle => 'Share as image';

  @override
  String get shareImageShare => 'Share';

  @override
  String get shareImageTranslation => 'Translation';

  @override
  String get shareImageTransliteration => 'Transliteration';

  @override
  String get shareAsImage => 'Share as image';

  @override
  String get ayahSearchHint => 'Search verses: words, Arabic or 2:255';

  @override
  String get ayahSearchTip =>
      'Search Arabic (harakat optional), transliteration or translation';

  @override
  String ayahSearchCount(int count) {
    return '$count verses';
  }

  @override
  String get ayahSearchEmpty =>
      'No verse matches. Try fewer words or another spelling.';

  @override
  String get ayahSearchAll => 'All';

  @override
  String get ayahSearchOpen => 'Search inside verses';

  @override
  String ayahSearchFor(String query) {
    return 'Search \"$query\" in verses';
  }

  @override
  String get locationPickerTitle => 'Location';

  @override
  String get locationUseDevice => 'Use my current location';

  @override
  String get locationDeviceNow => 'Prayer times follow your device location';

  @override
  String locationManualNow(String place) {
    return 'Now: $place';
  }

  @override
  String get locationManual => 'Location (set manually)';

  @override
  String get locationSearchHint => 'Search a country or city';

  @override
  String get locationSearchCityHint => 'Search a city';

  @override
  String get locationCities => 'Cities';

  @override
  String get locationCountries => 'Countries';

  @override
  String get locationNoMatch => 'No match';

  @override
  String prePrayerTitle(String prayer, int minutes) {
    return '$prayer in $minutes min';
  }

  @override
  String get prePrayerBody =>
      'Time to get ready: make wudu and prepare for prayer.';

  @override
  String get prePrayerSetting => 'Reminder before prayer';

  @override
  String get prePrayerOff => 'Off: no notification before prayer times';

  @override
  String prePrayerOn(int minutes) {
    return '$minutes min before each prayer';
  }

  @override
  String prePrayerMinutes(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get adhanBackgroundTitle => 'Adhan screen background';

  @override
  String get adhanBackgroundSubtitle =>
      'Pick the picture behind the full-screen adhan';

  @override
  String get adhanPreview => 'Preview';

  @override
  String get adhanPreviewQuote =>
      'Pause your work and give this time to Allah.';

  @override
  String get audioSettingsTitle => 'Playback settings';

  @override
  String get audioSeek => 'Seek';

  @override
  String get audioRestartAyah => 'Play this ayah from the start';

  @override
  String get audioSpeed => 'Speed';

  @override
  String get audioRepeat => 'Repeat';

  @override
  String get audioRepeatHifzNote =>
      'Memorisation sets its own repeats while it runs.';

  @override
  String get audioLoopOff => 'Off';

  @override
  String get audioLoopAyah => 'This ayah';

  @override
  String audioLoopSurahTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more times',
      one: '1 more time',
    );
    return 'Surah $_temp0';
  }

  @override
  String get audioLoopInfinite => 'Forever';

  @override
  String audioLoopsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'The surah plays $count more times',
      one: 'The surah plays 1 more time',
      zero: 'Last time through the surah',
    );
    return '$_temp0';
  }

  @override
  String get offlineTranslationAdSkipped =>
      'Watch the whole ad to save the translation for offline reading.';

  @override
  String get alarmDisplayPromptTitle => 'Show the adhan on screen';

  @override
  String get alarmDisplayPromptBody =>
      'So the adhan screen opens by itself at prayer time, even while you use another app or the phone is locked, allow two settings next: full-screen alarms and display over other apps.';

  @override
  String get alarmDisplayPromptAllow => 'Allow';

  @override
  String get alarmDisplayPromptLater => 'Later';

  @override
  String ramadanStartsOn(String date) {
    return 'starts around $date';
  }

  @override
  String get ramadanTimesVoluntary => 'Today\'s times, for a voluntary fast';

  @override
  String get ramadanSuhoorReminderLater =>
      '45 min before Fajr, once Ramadan begins';

  @override
  String ramadanLogLocked(String date) {
    return 'The fasting log opens when Ramadan begins (around $date).';
  }

  @override
  String ramadanDayNotYet(int day) {
    return 'Day $day of Ramadan has not come yet.';
  }

  @override
  String ramadanLastYear(int year, int count, int total) {
    return 'Ramadan $year AH: you fasted $count of $total days';
  }

  @override
  String paywallPerMonth(String price) {
    return '$price/month';
  }

  @override
  String paywallSavePercent(int percent) {
    return 'Save $percent%';
  }

  @override
  String pointsGainToast(int points, int total) {
    return '+$points points · Total $total';
  }

  @override
  String get pointsUnit => 'points';

  @override
  String get pointsCelebrateTitle => 'Points earned!';

  @override
  String pointsCelebrateTotal(int points) {
    return 'Total: $points points';
  }

  @override
  String get pointsCelebrateHint => 'Tap to continue';

  @override
  String get appUpdateTitle => 'A new version is available';

  @override
  String get appUpdateBody =>
      'Update Quran Pro to get the latest features, better performance and a smoother experience.';

  @override
  String get appUpdateNow => 'Update now';

  @override
  String get appUpdateLater => 'Later';

  @override
  String get offlineTitle => 'You\'re offline';

  @override
  String get offlineBody =>
      'This feature needs an internet connection. Turn on Wi-Fi or mobile data and it will open by itself.';

  @override
  String get offlineStillWorks => 'Still available offline';

  @override
  String get offlineDownloadedAudio => 'Downloaded audio';

  @override
  String get offlinePrayerTimes => 'Prayer times & adhan';

  @override
  String get offlineRetry => 'Try again';

  @override
  String get offlineStill => 'Still no connection';

  @override
  String get offlineBanner =>
      'Offline · Only the Quran and prayer times work. Turn on internet for every feature';

  @override
  String get offlineDialogBody =>
      'Without internet only the Quran, downloaded audio and prayer times with the adhan work. Turn on Wi-Fi or mobile data to use Qibla, Tasbih, Azkar and every other feature.';

  @override
  String get offlineContinue => 'Continue offline';

  @override
  String get offlineTurnOn => 'Turn on internet';

  @override
  String get skinsTabAdhan => 'Adhan';

  @override
  String get adOpening => 'Loading ad…';

  @override
  String get skinRamadanFreeLine => '🌙 Free all month during Ramadan';

  @override
  String get skinRamadanFreeNow => '🌙 Free now, all of Ramadan';

  @override
  String get alarmVibrateOnly => 'Samo vibriranje za to molitev';

  @override
  String get prayerAlertQuestion => 'Kako naj vas obveščajo časi molitve?';

  @override
  String get prayerAlertAdhan => 'Ezan';

  @override
  String get prayerAlertChangeLater =>
      'To lahko spremenite za vsako molitev na začetnem zaslonu.';

  @override
  String get inviteFriends => 'Povabi prijatelje';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Prejmi $points točk vsak dan, ko povabiš';
  }

  @override
  String get inviteSheetTitle => 'Povabi prijatelje, zberi točke';

  @override
  String get inviteRewardYou => 'Ti, enkrat na dan';

  @override
  String get inviteRewardFriend => 'Tvoj prijatelj, ob namestitvi';

  @override
  String get inviteDoneToday => 'Danes prejeto, vrni se jutri';

  @override
  String get inviteSheetBody =>
      'Deli Quran Pro, da tvoji prijatelji ne zamudijo nobene molitve. Točke odklenejo teme in jagode za tasbih.';

  @override
  String get inviteShareButton => 'Deli povezavo za povabilo';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Esselamu alejkum! Quran Pro uporabljam za čase namaza z ezanom, kiblo in Koranom. Namesti ga prek moje povezave in prejmi $points brezplačnih točk: $link';
  }

  @override
  String get inviteWelcomeTitle => 'Darilo dobrodošlice od prijatelja';

  @override
  String get pointsTaskInvite => 'Povabi prijatelja';

  @override
  String get appNewsSetting => 'Novice o aplikaciji';

  @override
  String get appNewsSettingSubtitle =>
      'Posodobitve aplikacije in občasni opomniki';

  @override
  String get dailyGiftTitle => 'Daily gift';

  @override
  String get dailyGiftHint => 'Miss a day? You carry on where you left off.';

  @override
  String dailyGiftDay(int day) {
    return 'Day $day';
  }

  @override
  String dailyGiftClaim(int points) {
    return 'Claim +$points';
  }

  @override
  String get giftWheelTitle => 'Gift wheel';

  @override
  String giftWheelSubtitleSpins(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spins ready',
      one: '1 spin ready',
    );
    return '$_temp0';
  }

  @override
  String get giftWheelSubtitleAd => 'Watch an ad for another spin';

  @override
  String get giftWheelDone => 'No spins left today. Come back tomorrow!';

  @override
  String get giftWheelSpin => 'Spin';

  @override
  String giftWheelWatchAd(int points) {
    return 'Watch an ad: +$points points, +1 spin';
  }

  @override
  String giftWheelAdsLeft(int left, int total) {
    return '$left of $total ads left today';
  }

  @override
  String giftWheelAdEarned(int points) {
    return '+$points points and 1 spin added';
  }

  @override
  String giftWheelWon(int points) {
    return 'You got $points points';
  }

  @override
  String get giftWheelOdds => 'Chances on each spin';

  @override
  String giftWheelNote(int points) {
    return 'Every spin wins. The slices look the same size, but the chances are the ones shown here. If every skin or bead is already open, you get $points points instead.';
  }

  @override
  String get discoverMorning =>
      'Start your morning with the remembrance of Allah';

  @override
  String get discoverEvening =>
      'Close your day in peace with the evening azkar';

  @override
  String get discoverSleep => 'A few duas before you sleep';

  @override
  String get discoverLateNight =>
      'The night is quiet: a few verses of the Quran before Fajr';

  @override
  String get discoverFriday => 'It is Friday: take a moment for Surah Al-Kahf';

  @override
  String discoverBeforePrayer(String prayer) {
    return '$prayer is close. Find the Qibla and get ready';
  }

  @override
  String discoverAfterPrayer(String prayer) {
    return 'After $prayer, stay a moment for tasbih';
  }

  @override
  String get discoverRamadan =>
      'Suhoor, iftar and duas: everything for today\'s fast';

  @override
  String get discoverFastMonday =>
      'Tomorrow is Monday, a day many choose to fast';

  @override
  String get discoverFastThursday =>
      'Tomorrow is Thursday, a day many choose to fast';

  @override
  String get discoverQuran =>
      'A page of the Quran a day, with translation and recitation';

  @override
  String get discoverNames => 'Learn the 99 Names of Allah, one at a time';

  @override
  String get discoverTasbih =>
      'Count your dhikr anywhere with the digital tasbih';

  @override
  String get discoverKhatm =>
      'Plan your Khatm and finish the Quran at your own pace';

  @override
  String get discoverGallery =>
      'Beautiful Islamic cards to share with those you love';

  @override
  String get discoverCalendar =>
      'See the Hijri date and the days that matter ahead';

  @override
  String get prayerAlertNotify => 'Notification';

  @override
  String prayerAlertAppliesTo(String prayer) {
    return 'Applies every day at $prayer.';
  }

  @override
  String get prayerAlertVibrate => 'Vibration';

  @override
  String get prayerAlertVibrateNote =>
      'Your phone vibrates when the time comes.';

  @override
  String get prayerAlertModeMute => 'Silent';

  @override
  String get prayerAlertModeDing => 'Ding';

  @override
  String get prayerAlertModeChime => 'Chime';

  @override
  String get prayerAlertModeAdhan => 'Adhan';

  @override
  String get prayerAlertMute => 'No sound';

  @override
  String get prayerAlertDing => 'Default sound';

  @override
  String get prayerAlertDingNote => 'A single short \"ding\".';

  @override
  String get prayerAlertMedina => 'Adhan – Prophet\'s Mosque';

  @override
  String get prayerAlertChime => 'Gentle chime';

  @override
  String get prayerAlertChimeNote =>
      'A soft melody, repeated until you stop it.';

  @override
  String get prayerAlertShort => 'Short adhan, repeated until you stop it.';

  @override
  String prayerAlertFullFajr(String length) {
    return 'Full Fajr adhan · $length';
  }

  @override
  String prayerAlertFull(String length) {
    return 'Full adhan · $length';
  }

  @override
  String get discoverLater => 'Later';

  @override
  String get prayerAlertTitle => 'Prayer alerts';

  @override
  String get sunriseShort => 'Sunrise';

  @override
  String get prayerAlertSunrise => 'Sunrise';

  @override
  String get prayerAlertSunriseTitle => 'The sun has risen';

  @override
  String get prayerAlertSunriseBody => 'The time for Fajr has ended.';

  @override
  String get prayerAlertOn => 'On';

  @override
  String get prayerAlertOff => 'Off';

  @override
  String get giftWheelWelcomeHeading => 'Welcome gift';

  @override
  String giftWheelWelcomeTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You have $count lucky spins',
      one: 'You have 1 lucky spin',
    );
    return '$_temp0';
  }

  @override
  String get giftWheelWelcomeBody =>
      'Every spin wins something: points, skins or tasbih beads. These spins are for today.';

  @override
  String get giftWheelDailyHeading => 'Today\'s gift';

  @override
  String giftWheelDailyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You got $count more spins',
      one: 'You got 1 more spin',
    );
    return '$_temp0';
  }

  @override
  String get giftWheelDailyBody => 'Open the app each day for a free spin.';

  @override
  String get giftWheelOpen => 'Spin now';

  @override
  String get giftWheelLater => 'Later';

  @override
  String giftWheelSpinUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'spins',
      one: 'spin',
    );
    return '$_temp0';
  }

  @override
  String get giftWheelMoreSpins => 'Spin again!';

  @override
  String giftWheelPrizePoints(int count) {
    return '$count points';
  }

  @override
  String giftWheelPrizeSpins(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more spins',
      one: '1 more spin',
    );
    return '$_temp0';
  }

  @override
  String giftWheelPrizeSkin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A premium skin, free for $count days',
      one: 'A premium skin, free for 1 day',
    );
    return '$_temp0';
  }

  @override
  String giftWheelPrizeBead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Premium beads, free for $count days',
      one: 'Premium beads, free for 1 day',
    );
    return '$_temp0';
  }

  @override
  String giftWheelWonItem(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'free for $count days',
      one: 'free for 1 day',
    );
    return '$name: $_temp0';
  }

  @override
  String get giftWheelSkinWon => 'A new skin for your app';

  @override
  String get giftWheelBeadWon => 'New beads for your tasbih';

  @override
  String get giftWheelItemBody =>
      'Open now. You can also switch later in Skins.';

  @override
  String get giftWheelUseNow => 'Use now';

  @override
  String get troubleshootTitle => 'Troubleshooting';

  @override
  String get troubleshootSubtitle => 'Check that the adhan rings on time';

  @override
  String troubleshootIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problems to fix',
      one: '1 problem to fix',
    );
    return '$_temp0';
  }

  @override
  String get troubleshootIssuesBody => 'The adhan may come late or not show.';

  @override
  String get troubleshootAllGood => 'All good';

  @override
  String get troubleshootAllGoodBody =>
      'Nothing on this phone is holding the adhan back.';

  @override
  String get troubleshootTurnOn => 'Turn on';

  @override
  String get troubleshootFix => 'Fix now';

  @override
  String get troubleshootAdhanOk => 'Adhan alerts are on';

  @override
  String get troubleshootAdhanIssue => 'Adhan alerts are off';

  @override
  String get troubleshootAdhanWhy =>
      'All five prayers are turned off, so nothing will ring.';

  @override
  String get troubleshootTimesOk => 'Prayer times are loaded';

  @override
  String get troubleshootTimesIssue => 'Prayer times are missing';

  @override
  String get troubleshootTimesWhy =>
      'The app needs your location to work out prayer times.';

  @override
  String get troubleshootNotificationsOk => 'Notifications are allowed';

  @override
  String get troubleshootNotificationsIssue => 'Notifications are blocked';

  @override
  String get troubleshootNotificationsWhy =>
      'Without them you won\'t see adhan alerts and reminders.';

  @override
  String get troubleshootExactOk => 'Rings at the exact minute';

  @override
  String get troubleshootExactIssue => 'Exact alarms are off';

  @override
  String get troubleshootExactWhy =>
      'The phone may delay the adhan by up to an hour.';

  @override
  String get troubleshootFullScreenOk => 'Adhan shows full screen when locked';

  @override
  String get troubleshootFullScreenIssue => 'Full-screen adhan is off';

  @override
  String get troubleshootFullScreenWhy =>
      'When the phone is locked, the adhan screen won\'t open by itself.';

  @override
  String get troubleshootOverlayOk => 'Adhan shows over other apps';

  @override
  String get troubleshootOverlayIssue => 'Adhan can\'t show over other apps';

  @override
  String get troubleshootOverlayWhy =>
      'While you use another app, the adhan screen won\'t open by itself.';

  @override
  String get troubleshootBatteryOk => 'Battery saving won\'t stop the adhan';

  @override
  String get troubleshootBatteryIssue => 'Battery saving may stop the adhan';

  @override
  String get troubleshootBatteryWhy =>
      'Let the app run in the background so the phone doesn\'t close it.';
}
