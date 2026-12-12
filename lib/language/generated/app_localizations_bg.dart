// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class AppLocalizationsBg extends AppLocalizations {
  AppLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get week => 'Седмица';

  @override
  String get month => 'Месец';

  @override
  String get lifetime => 'За цялото време';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Направете пауза от работата и отделете време за Аллах.';

  @override
  String get prayerAlarmDefaultName => 'Намаз';

  @override
  String productUnavailable(Object id) {
    return 'Продуктът $id не е достъпен за покупка.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'Покупката на $productId е успешна!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'Покупката на $productId е възстановена!';
  }

  @override
  String daysCount(Object count) {
    return '$count дни';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'СЛЕДВА: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Разстояние до Мека: $distance км';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Напомни ми след $minutes минути';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'Настъпи времето за $prayerName намаз';
  }

  @override
  String roundValue(Object round) {
    return 'Кръг: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return 'Избран е $language';
  }

  @override
  String juzNumber(Object juz) {
    return 'Джуз $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Страница $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Хизб $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: аят $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count аята';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Номер на аят: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current от $total аята';
  }

  @override
  String get selectSurah => 'Изберете сура';

  @override
  String get meccan => 'МЕККАНСКА';

  @override
  String get medinan => 'МЕДИНСКА';

  @override
  String levelNumber(Object level) {
    return 'НИВО $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Сура Ел-Бакара 2:238)';

  @override
  String get text1juz => '1 джуз';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 страници';

  @override
  String get text100dhikr => '100 зикра';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 страници';

  @override
  String get text28cclearsky => '28°C - Ясно небе';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 страници';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'За приложението';

  @override
  String get aboutQuranPro => 'За Quran Pro';

  @override
  String get activity => 'Активност';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Рекламата се зарежда. Опитайте отново скоро.';

  @override
  String get addCustomDhikr => 'Добави собствен зикр';

  @override
  String get addCustomDhikr2 => 'Добави собствен зикр';

  @override
  String get addDhikr => 'Добави зикр';

  @override
  String get adjustPosition => 'НАГЛАСЕТЕ ПОЛОЖЕНИЕТО';

  @override
  String get afternoon => 'СЛЕДОБЕД';

  @override
  String get alMasjidAlHaram => 'Ел-Месджид ел-Харам';

  @override
  String get alhamdulillahiRabbilAlamin => 'Елхамдулиллахи Раббил алемин';

  @override
  String get alignedToQibla => 'НАСОЧЕНО КЪМ КИБЛАТА';

  @override
  String get allPraiseIsDueToAllah => 'Всяка възхвала е за Аллах';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Всички премиум функции на намалена цена';

  @override
  String get allInOneQuranApp => 'Всичко в едно приложение за Корана';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Аллах ми е достатъчен; няма друг бог освен Него';

  @override
  String get allahIsTheGreatest => 'Аллах е Най-велик';

  @override
  String get allahuAkbar => 'Аллаху екбер';

  @override
  String get allahummaSalliAlaMuhammad => 'Аллахумме салли аля Мухаммед';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Разрешете достъп до местоположението или докоснете „Опитай отново“, за да използвате резервния график.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Разрешете известията, за да получавате времената за намаз и ежедневните напомняния.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Разрешете на приложението да работи във фонов режим';

  @override
  String get app => 'Приложение';

  @override
  String get arabic => 'Арабски';

  @override
  String get asr => 'Икиндия';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Еузу билляхи минеш-шейтанир-раджим';

  @override
  String get avg => 'Средно';

  @override
  String get ayah => 'Аят';

  @override
  String get batteryOptimization => 'Оптимизация на батерията';

  @override
  String get beautifulWidgets => 'Красиви джаджи';

  @override
  String get bestValue => 'НАЙ-ИЗГОДНО';

  @override
  String get blackOnyx => 'Черен оникс';

  @override
  String get bookmarks => 'Отметки';

  @override
  String get brightIvoryInterface => 'Светъл интерфейс в цвят слонова кост';

  @override
  String get calculatingDistance => 'Изчисляване на разстоянието...';

  @override
  String get calibrateYourDirection => 'Калибрирайте посоката';

  @override
  String get cancel => 'Отказ';

  @override
  String get change => 'Промени';

  @override
  String get changeTasbihMode => 'Да сменим ли режима на тесбиха?';

  @override
  String get chooseDhikr => 'Изберете зикр';

  @override
  String get chooseDisplayLanguage => 'Изберете език на интерфейса';

  @override
  String get chooseTheme => 'Изберете тема';

  @override
  String get chooseYourPreferredLanguage =>
      'Изберете предпочитания от вас език';

  @override
  String get clickOrSwipeToCount => 'Натиснете или плъзнете за броене';

  @override
  String get close => 'Затвори';

  @override
  String get closeCustomGoal => 'Затвори собствената цел';

  @override
  String get completeAtLeast33Dhikr => 'Направете поне 33 зикра';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Свържете сърцето си със Свещения Коран.';

  @override
  String get continueReading => 'Продължи четенето';

  @override
  String get countsPerRound => 'Броения на кръг';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Създайте колекция от майсторски изработени духовни скъпоценности.';

  @override
  String get current => 'ТЕКУЩО';

  @override
  String get current2 => 'Текущо';

  @override
  String get currentLocationToMecca => 'От текущото местоположение до Мека';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Текущият напредък ще се нулира за новия режим.';

  @override
  String get currentStreak => 'Текуща серия';

  @override
  String get custom => 'Собствено';

  @override
  String get customDhikr => 'Собствен зикр';

  @override
  String get customGoal => 'Собствена цел';

  @override
  String get customPrayerSounds => 'Собствени звуци за намаз';

  @override
  String get dailyGoal => 'Дневна цел';

  @override
  String get dailyQuests => 'Ежедневни задачи';

  @override
  String get dailyQuranReminder => 'Ежедневно напомняне за Корана';

  @override
  String get dailyReminders => 'Ежедневни напомняния';

  @override
  String get dailyTasbih => 'Ежедневен тесбих';

  @override
  String get dark => 'Тъмна';

  @override
  String get dawn => 'ЗОРА';

  @override
  String get debug => 'Дебъг';

  @override
  String get dhikr => 'Зикр';

  @override
  String get dhikrActivity => 'Активност на зикр';

  @override
  String get dhuAlHijjah => 'Зулхидже';

  @override
  String get dhuAlQadah => 'Зулкаде';

  @override
  String get dhuhr => 'Обед';

  @override
  String get direction => 'ПОСОКА';

  @override
  String get disableBatteryOptimization => 'Изключи оптимизацията на батерията';

  @override
  String get disableOptimization => 'ИЗКЛЮЧИ ОПТИМИЗАЦИЯТА';

  @override
  String get distance => 'РАЗСТОЯНИЕ';

  @override
  String get e => 'И';

  @override
  String get eGHasbunallah => 'напр. ХасбунАллах';

  @override
  String get east => 'Изток';

  @override
  String get enableAutoStart => 'Включи автостартирането';

  @override
  String get enableNotifications => 'Включи известията';

  @override
  String get notificationsEnabled => 'Известията са включени';

  @override
  String get enableReminders => 'Включи напомнянията';

  @override
  String get english => 'Английски';

  @override
  String get enterYourName => 'Въведете името си';

  @override
  String get equipped => 'ИЗБРАНО';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Всичко необходимо за по-добро изживяване с Корана.';

  @override
  String get fajr => 'Сабах';

  @override
  String get feedback => 'Мнение';

  @override
  String get first => 'Първи';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'За най-точни резултати дръжте телефона хоризонтално и далеч от магнитни предмети.';

  @override
  String get free => 'Безплатно';

  @override
  String get fullBundle => 'Пълен пакет';

  @override
  String get getAnAdFreeExperienceForever => 'Завинаги без реклами';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Получавайте напомняния за четене и бъдете постоянни.';

  @override
  String get getStarted => 'Да започнем';

  @override
  String get gloryAndPraiseBeToAllah => 'Пречист е Аллах и Нему е възхвалата';

  @override
  String get gloryBeToAllah => 'Пречист е Аллах';

  @override
  String get gloryBeToAllahTheMagnificent => 'Пречист е Аллах, Превеликият';

  @override
  String get goToHome => 'Към началото';

  @override
  String get goldenEngraved => 'Златна гравюра';

  @override
  String get greenJade => 'Зелен нефрит';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Ханой, Виетнам';

  @override
  String get haptic => 'Вибрация';

  @override
  String get hasanatHub => 'Център за хасанат';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Хасбияллаху ля иляхе илля Хуве';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Начало';

  @override
  String get howYourDataIsHandled => 'Как се обработват вашите данни';

  @override
  String get iSeekForgivenessFromAllah => 'Моля Аллах за опрощение';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Търся убежище при Аллах от прокудения шейтан';

  @override
  String get immediateAlerts => 'Незабавни известия';

  @override
  String get inTheNameOfAllah => 'В името на Аллах';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Наистина, ние сме на Аллах и при Него се завръщаме';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'Инна лилляхи ве инна илейхи раджиун';

  @override
  String get isha => 'Ятсия';

  @override
  String get jumadaAlAwwal => 'Джумазиел-еввел';

  @override
  String get jumadaAlThani => 'Джумазиел-ахир';

  @override
  String get juz => 'ДЖУЗ';

  @override
  String get juz2 => 'Джуз';

  @override
  String get keepAdhanAlarmsReliable => 'Езанът да звучи навреме';

  @override
  String get keepItUpYouReDoingGreat =>
      'Продължавайте така! Справяте се отлично.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Езанът звучи навреме дори когато приложението е затворено.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'Ля хавле ве ля кувете илля биллях';

  @override
  String get laIlahaIllallah => 'Ля иляхе илляллах';

  @override
  String get language => 'Език';

  @override
  String get lapisLazuli => 'Лазурит';

  @override
  String get last7Days => 'Последните 7 дни';

  @override
  String get later => 'ПО-КЪСНО';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Нека започнем прекрасното ви пътуване с Корана.';

  @override
  String get letSPersonalizeYourExperience =>
      'Нека персонализираме\nвашето изживяване';

  @override
  String get light => 'Светла';

  @override
  String get lightMode => 'Светъл режим';

  @override
  String get listenToOrReadAnyAyahToday => 'Чуйте или прочетете аят днес';

  @override
  String get locating => 'Определяне на местоположението...';

  @override
  String get location => 'Местоположение';

  @override
  String get locationPermissionsAreDenied =>
      'Достъпът до местоположението е отказан';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Достъпът до местоположението е отказан завинаги.';

  @override
  String get locationServicesAreDisabled =>
      'Услугите за местоположение са изключени.';

  @override
  String get longestStreak => 'Най-дълга серия';

  @override
  String get maghrib => 'Акшам';

  @override
  String get maybeLater => 'Може би по-късно';

  @override
  String get meccaSaudiArabia => 'Мека, Саудитска Арабия';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'Господи мой, опрости и помилвай';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Господи мой, нуждая се от всяко добро, което ми низпослеш';

  @override
  String get myLordIncreaseMeInKnowledge => 'Господи мой, увеличи знанието ми';

  @override
  String get myLordMakeItEasyAndDoNot => 'Господи мой, улесни и не затруднявай';

  @override
  String get n => 'С';

  @override
  String get nameOptional => 'Име (по избор)';

  @override
  String get next => 'Напред';

  @override
  String get nextDhikr => 'Следващ зикр';

  @override
  String get nextPrayer => 'СЛЕДВАЩ НАМАЗ';

  @override
  String get night => 'НОЩ';

  @override
  String get nightEmeraldInterface => 'Нощен изумруден интерфейс';

  @override
  String get noBookmarksYet => 'Все още няма отметки';

  @override
  String get noon => 'ПЛАДНЕ';

  @override
  String get north => 'Север';

  @override
  String get northeast => 'Североизток';

  @override
  String get northwest => 'Северозапад';

  @override
  String get notificationsAlarm => 'Известия и будилник';

  @override
  String get notificationsForPrayerTimes => 'Известия за времената за намаз';

  @override
  String get oAllahSendBlessingsUponMuhammad => 'О, Аллах, благослови Мухаммед';

  @override
  String get oEverLivingOSustainer => 'О, Вечноживи, О, Вседържителю';

  @override
  String get openAutoStart => 'ОТВОРИ АВТОСТАРТИРАНЕТО';

  @override
  String get optimizeAdhanPerformance => 'Оптимизирай работата на езана';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Господи наш, дай ни добрина на този свят';

  @override
  String get page => 'СТРАНИЦА';

  @override
  String get pearl => 'Перла';

  @override
  String get personalizeYourAdhanNotifications =>
      'Персонализирайте известията за езан';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Възхвала на Аллах, Господаря на световете';

  @override
  String get prayerAlarms => 'Будилници за намаз';

  @override
  String get prayerSchedule => 'График на намазите';

  @override
  String get prayerTimeNotifications => 'Известия за време за намаз';

  @override
  String get prayerTimesAreLoading => 'Времената за намаз се зареждат';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Времена за намаз, кибла, четене на Корана и тесбих в един ежедневен спътник.';

  @override
  String get prayerQuranQibla => 'НАМАЗ • КОРАН • КИБЛА';

  @override
  String get premiumThemes => 'Премиум теми';

  @override
  String get preparingYourSpiritualJourney =>
      'Подготвяме вашето духовно пътуване...';

  @override
  String get previousDhikr => 'Предишен зикр';

  @override
  String get privacyChoices => 'Избори за поверителност';

  @override
  String get privacyPolicy => 'Политика за поверителност';

  @override
  String get qibla => 'Кибла';

  @override
  String get qiblaFinder => 'Намиране на кибла';

  @override
  String get qiblaMap => 'Карта на Кибла';

  @override
  String get quran => 'Коран';

  @override
  String get quranPlayback => 'Възпроизвеждане на Корана';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro обединява времената за намаз, киблата, четенето на Корана и тесбиха в един прост ежедневен спътник.';

  @override
  String get quranProPreferences => 'Настройки на Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro съхранява настройките от въведението и напредъка локално на това устройство. Анализите може да се използват за подобряване на стабилността и качеството.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro съхранява напредъка ви с тесбиха локално на това устройство. Анализите може да се използват за подобряване на стабилността на приложението и качеството на продукта.';

  @override
  String get quranRecitation => 'Рецитация на Корана';

  @override
  String get rabbanaAtinaFidDunyaHasanah => 'Раббена атина фид-дуня хасене';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'Рабби инни лима ензелте илейе мин хайрин факир';

  @override
  String get rabbiYassirWaLaTuassir => 'Рабби йессир ве ля туассир';

  @override
  String get rabbiZidniIlma => 'Рабби зидни илма';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'Раббигфир верхам ве енте хайрур-рахимин';

  @override
  String get rabiAlAwwal => 'Ребиул-еввел';

  @override
  String get rabiAlThani => 'Ребиул-ахир';

  @override
  String get rateApp => 'Оцени приложението';

  @override
  String get rateQuranPro => 'Оценете Quran Pro';

  @override
  String get readListen => 'Четене и слушане';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Четете Корана с прекрасни рецитации.';

  @override
  String get recent => 'Скорошни';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Препоръчва се за Xiaomi, Oppo, Vivo и Huawei';

  @override
  String get redCarnelian => 'Червен карнеол';

  @override
  String get remindMeAt => 'Напомни ми в';

  @override
  String get removeAds => 'Премахни рекламите';

  @override
  String get requestingLocationPermission =>
      'Заявка за достъп до местоположението...';

  @override
  String get reset => 'Нулирай';

  @override
  String get retry => 'Опитай отново';

  @override
  String get returnToCompass => 'Обратно към компаса';

  @override
  String get s => 'Ю';

  @override
  String get save => 'Запази';

  @override
  String get saveGoal => 'Запази целта';

  @override
  String get searchSurahNumberArabic => 'Търси сура, номер, арабски...';

  @override
  String get searchSurah => 'Търси сура...';

  @override
  String get selectLanguage => 'Изберете език';

  @override
  String get selectTheThemeYouLike => 'Изберете темата, която харесвате';

  @override
  String get selectYourBead => 'Изберете зърно';

  @override
  String get shop => 'Магазин';

  @override
  String get shopCustomization => 'Магазин и персонализация';

  @override
  String get sound => 'Звук';

  @override
  String get south => 'Юг';

  @override
  String get southeast => 'Югоизток';

  @override
  String get southwest => 'Югозапад';

  @override
  String get specialOccasionsAndMore => 'Специални поводи и още';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Оценяването в магазина ще бъде активирано, когато официалната страница е готова.';

  @override
  String get subhanallahiWaBihamdihi => 'Субханаллахи ве бихамдихи';

  @override
  String get subhanallahilAzim => 'Субханаллахил азим';

  @override
  String get sunset => 'ЗАЛЕЗ';

  @override
  String get supportQuranProOnTheStore => 'Подкрепете Quran Pro в магазина';

  @override
  String get surah => 'Сура';

  @override
  String get tasbih => 'Тесбих';

  @override
  String get tasbihSettings => 'Настройки на тесбиха';

  @override
  String get tellUsWhatToImprove => 'Кажете ни какво да подобрим';

  @override
  String get termsOfUse => 'Условия за ползване';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Благодарим ви, че използвате Quran Pro. Оценяването в магазина ще бъде активирано, когато официалната страница е готова.';

  @override
  String get thereIsNoDeityExceptAllah => 'Няма друг бог освен Аллах';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Няма сила и мощ освен от Аллах';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Това ни помага да персонализираме напомнянията и да следим напредъка ви.';

  @override
  String get tigerSEye => 'Тигрово око';

  @override
  String get today => 'Днес';

  @override
  String get total => 'Общо';

  @override
  String get totalHasanat => 'ОБЩО ХАСАНАТ';

  @override
  String get trackProgress => 'Проследяване на напредъка';

  @override
  String get trackYourReadingAndAchievements =>
      'Следете четенето и постиженията си.';

  @override
  String get tryAgain => 'Опитайте отново';

  @override
  String get undo => 'Отмени';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Отключете всички теми и персонализации';

  @override
  String get usageGuidelines => 'Указания за ползване';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Използвайте Quran Pro с уважение — за личен ибадет, учене и ежедневни ислямски навици.';

  @override
  String get viewAll => 'Виж всички';

  @override
  String get w => 'З';

  @override
  String get welcome => 'Добре дошли';

  @override
  String get west => 'Запад';

  @override
  String get yaHayyuYaQayyum => 'Я Хаййу я Каййум';

  @override
  String get youReAllSet => 'Всичко е готово!';

  @override
  String get yourProgress => 'Вашият напредък';

  @override
  String get continueLabel => 'Продължи';

  @override
  String get amethyst => 'Аметист';

  @override
  String get indonesian => 'Индонезийски';

  @override
  String get turkish => 'Турски';

  @override
  String get vietnamese => 'Виетнамски';

  @override
  String get turquoise => 'Тюркоаз';

  @override
  String get wood => 'Дърво';

  @override
  String get left => 'остава';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Останете вдъхновени на началния екран.';

  @override
  String get settings => 'Настройки';

  @override
  String get rounds => 'Кръгове';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Напомняния за молитва и аларма на цял екран';

  @override
  String get holyMessage => 'Ежедневно напомняне';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace =>
      'Всички настройки на приложението на едно място';

  @override
  String get aboutQuranProDescription =>
      'Часове за молитва, Кибла, четене на Quran и Тасбих в един ежедневен спътник.';

  @override
  String get feedbackDescription =>
      'Изпратете отзив на support@quranpro.app. Вашите предложения помагат за подобряването на Молитва, Quran, Кибла и Тасбих.';

  @override
  String get stopAudio => 'Спри звука';

  @override
  String get previousAyah => 'Предишен аят';

  @override
  String get nextAyah => 'Следващ аят';

  @override
  String get reminderRing => 'Звукът е включен';

  @override
  String get reminderVibrate => 'Само вибрация';

  @override
  String get reminderSilent => 'Изключено';

  @override
  String get darkMode => 'Тъмен режим';

  @override
  String get unlimited => 'Неограничено';

  @override
  String get skip => 'Пропусни';

  @override
  String get productUnavailableFriendly =>
      'Този артикул не е наличен в момента. Моля, опитайте отново по-късно.';

  @override
  String get restorePurchases => 'Възстановяване на покупки';

  @override
  String get calibratingCompass =>
      'Калибриране… движете телефона във формата на осмица';

  @override
  String get estimatedLocation => 'Приблизително местоположение';

  @override
  String get exploreMore => 'Разгледай';

  @override
  String get dailyToolkit => 'Ежедневни ислямски инструменти';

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
  String get namesOfAllah => '99-те имена на Аллах';

  @override
  String get asmaUlHusna => 'Асма ул-Хусна';

  @override
  String get searchNames => 'Търсене на имена или значения';

  @override
  String get noNamesFound => 'Няма намерени имена';

  @override
  String get islamicCalendar => 'Ислямски календар';

  @override
  String get hijriCalendarSubtitle => 'Дати по хиджра и ислямски събития';

  @override
  String get upcomingIslamicEvents => 'Предстоящи събития';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'След $count дни',
      one: 'Утре',
      zero: 'Днес',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Ислямска Нова година';

  @override
  String get eventAshura => 'Ден на Ашура';

  @override
  String get eventMawlid => 'Маулид ан-Наби';

  @override
  String get eventIsraMiraj => 'Исра и Мирадж';

  @override
  String get eventMidShaban => 'Средата на Шаабан';

  @override
  String get eventRamadanStart => 'Начало на Рамадан';

  @override
  String get eventLaylatAlQadr => 'Лайлят ал-Кадр';

  @override
  String get eventEidAlFitr => 'Ид ал-Фитр';

  @override
  String get eventArafah => 'Ден на Арафа';

  @override
  String get eventEidAlAdha => 'Ид ал-Адха';

  @override
  String get hijriDateNote =>
      'Датите по хиджра са изчислени (Умм ал-Кура) и може да се различават с един ден от местното наблюдение на луната.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'Най-добрите от вас са тези с най-добро поведение и характер. (Сахих ал-Бухари)';

  @override
  String get holyMessageText2 =>
      'Аллах не гледа вашия вид и имоти, а гледа вашите сърца и дела. (Муслим)';

  @override
  String get holyMessageText3 =>
      'Най-любимите на Аллах дела са най-постоянните, дори да са малки. (Бухари)';

  @override
  String get holyMessageText4 =>
      'Добротата е белег на вярата и който няма доброта, няма вяра. (Муслим)';

  @override
  String get holyMessageText5 => 'Кажи добра дума или мълчи. (Бухари)';

  @override
  String get aboutTagline =>
      'Вашият ежедневен спътник за молитвата, Quran и споменаването на Аллах.';

  @override
  String get aboutFeaturesTitle => 'Какво има вътре';

  @override
  String get aboutFeaturePrayerTitle => 'Часове за молитва и Адхан';

  @override
  String get aboutFeaturePrayerBody =>
      'Точни часове за вашето местоположение, с аларми за Адхан на цял екран.';

  @override
  String get aboutFeatureQiblaTitle => 'Посока на Кибла';

  @override
  String get aboutFeatureQiblaBody =>
      'Компас, сочещ към Кааба, където и да сте.';

  @override
  String get aboutFeatureQuranTitle => 'Четете Quran';

  @override
  String get aboutFeatureQuranBody =>
      'Всичките 114 сури, с отметки, за да продължите оттам, където сте спрели.';

  @override
  String get aboutFeatureTasbihTitle => 'Дигитален Тасбих';

  @override
  String get aboutFeatureTasbihBody => 'Броете вашия зикр с едно докосване.';

  @override
  String get aboutFeatureNamesTitle => '99 имена и ислямски календар';

  @override
  String get aboutFeatureNamesBody =>
      'Асма ул-Хусна, дати по хиджра и ислямски празници.';

  @override
  String get aboutFeatureReminderTitle => 'Ежедневни напомняния и серии';

  @override
  String get aboutFeatureReminderBody =>
      'Хадис всеки ден и серии, които ви помагат да бъдете последователни.';

  @override
  String get prayerTracker => 'Проследяване на молитвите';

  @override
  String get prayerTrackerSubtitle =>
      'Отбелязвайте молитвите, когато ги извършите';

  @override
  String prayedToday(int count) {
    return '$count/5 извършени днес';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'Отбележи $prayer като извършена';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer още не е започнала';
  }

  @override
  String get tapTimelineToMark =>
      'Докоснете време за молитва, за да го отбележите';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer е отбелязана като извършена (+10 хасанат)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Серия от $count дни',
      one: 'Серия от 1 ден',
      zero: 'Още няма серия',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Изпълнение';

  @override
  String get totalPrayersLogged => 'Записани молитви';

  @override
  String get todayPrayers => 'Днес';

  @override
  String get fullDayStreakHint =>
      'Серията отчита дните, в които са отбелязани всичките пет молитви.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Съсредоточете се напълно върху поклонението си, без реклами.';

  @override
  String get paywallChoosePlan => 'Изберете план';

  @override
  String paywallContinue(String price) {
    return 'Продължи · $price';
  }

  @override
  String get paywallOneTimeNote => 'Еднократно плащане. Не е абонамент.';

  @override
  String get paywallBenefitNoAds => 'Без реклами на всички екрани';

  @override
  String get paywallBenefitFocus => 'Четете Quran и се молете без прекъсвания';

  @override
  String get paywallBenefitLifetime => 'Платете веднъж, притежавайте завинаги';

  @override
  String get paywallBenefitSupport =>
      'Подкрепете бъдещите актуализации на Quran Pro';

  @override
  String get paywallLifetime => 'Доживотно';

  @override
  String get periodModeTitle => 'Режим менструация';

  @override
  String get periodModeOff =>
      'Спрете проследяването в дните, когато не се молите. Серията се запазва.';

  @override
  String periodModeOn(String date) {
    return 'Включен от $date. Тези дни не прекъсват серията ви.';
  }

  @override
  String get periodExcusedDay => 'Извинен';

  @override
  String get periodLongPressHint =>
      'Задръжте дата, за да я отбележите като извинен ден.';

  @override
  String get fridayReminderTitle => 'Джумуа Мубарак';

  @override
  String get fridayReminderBody =>
      'Петък е: подгответе се за Джумуа и прочетете сура Ал-Кахф.';

  @override
  String get fridayReminderSetting => 'Напомняне за петък';

  @override
  String get fridayReminderSettingSubtitle =>
      'Джумуа и сура Ал-Кахф, петък 10:00';

  @override
  String get azkarMorning => 'Сутрешен Азкар';

  @override
  String get azkarEvening => 'Вечерен Азкар';

  @override
  String get azkarMorningReminderBody => 'Започнете деня със сутрешния зикр.';

  @override
  String get azkarEveningReminderBody => 'Време е за вечерния зикр.';

  @override
  String get azkarReminderSetting => 'Напомняния за Азкар';

  @override
  String get azkarReminderSettingSubtitle => 'Сутрин 7:00 и вечер 17:00';

  @override
  String get islamicRemindersChannel => 'Ислямски напомняния';

  @override
  String get addHomeWidget => 'Добави приспособление на началния екран';

  @override
  String get addHomeWidgetSubtitle =>
      'Следващата молитва и обратно броене с един поглед';

  @override
  String get addHomeWidgetUnsupported =>
      'Вашият лаунчър не може да добавя приспособления от приложението. Задръжте началния екран, отворете Приспособления и изберете Quran Pro.';

  @override
  String get countdownNotification => 'Обратно броене в известията';

  @override
  String get countdownNotificationSubtitle =>
      'Показвайте следващата молитва и оставащото време в лентата за известия';

  @override
  String get azkarTitle => 'Дуа и Азкар';

  @override
  String get azkarSubtitle => 'Ежедневен зикр от Хисн ал-Муслим';

  @override
  String azkarCount(int count) {
    return '$count Азкар';
  }

  @override
  String azkarRepeat(int count) {
    return 'Повтори $count×';
  }

  @override
  String get azkarTapToCount => 'Докоснете картата, за да броите';

  @override
  String get azkarDone => 'Готово';

  @override
  String get azkarAllDone => 'Всичко е готово. Аллах да го приеме от вас.';

  @override
  String get azkarReset => 'Започни отначало';

  @override
  String azkarSource(String source) {
    return 'Източник: $source';
  }

  @override
  String get azkarCatMorning => 'Сутрин';

  @override
  String get azkarCatEvening => 'Вечер';

  @override
  String get azkarCatAfterPrayer => 'След молитва';

  @override
  String get azkarCatSleep => 'Преди сън';

  @override
  String get azkarCatWaking => 'При събуждане';

  @override
  String get azkarCatAdhan => 'Адхан';

  @override
  String get azkarCatWudu => 'Вуду';

  @override
  String get azkarCatMosque => 'Джамия';

  @override
  String get azkarCatHome => 'Излизане и влизане у дома';

  @override
  String get azkarCatFood => 'Хранене';

  @override
  String get azkarCatTravel => 'Пътуване';

  @override
  String get azkarCatDistress => 'Тревога и притеснение';

  @override
  String get azkarCatForgiveness => 'Търсене на прошка';

  @override
  String get azkarCatPraise => 'Възхвала на Аллах';

  @override
  String get widgetPromptTitle => 'Часове за молитва на началния екран';

  @override
  String get widgetPromptBody =>
      'Вижте следващата молитва и обратно броене на живо, без да отваряте приложението.';

  @override
  String get widgetPromptAdd => 'Добави приспособление';

  @override
  String get widgetPromptLater => 'Може би по-късно';

  @override
  String get khatmTitle => 'Планиране на хатм';

  @override
  String get khatmSubtitle => 'Завършете целия Quran по график';

  @override
  String get khatmChoosePlan => 'Завършете Quran за';

  @override
  String khatmDays(int days) {
    return '$days дни';
  }

  @override
  String get khatmStart => 'Започни план';

  @override
  String get khatmToday => 'Четене за днес';

  @override
  String khatmPages(int from, int to) {
    return 'Страници $from – $to';
  }

  @override
  String get khatmMarkDone => 'Прочетох днешната част';

  @override
  String get khatmTodayDone => 'Днешната част е готова';

  @override
  String khatmProgress(int page) {
    return '$page / 604 страници';
  }

  @override
  String khatmDaysLeft(int days) {
    return 'Остават $days дни';
  }

  @override
  String get khatmCurrentPage => 'Прочетени страници';

  @override
  String get khatmFinished => 'Завършихте Quran! Аллах да го приеме.';

  @override
  String get khatmStartAgain => 'Започни нов хатм';

  @override
  String khatmCompleted(int count) {
    return 'Завършени хатми: $count';
  }

  @override
  String get khatmChangePlan => 'Промени плана';

  @override
  String get qadaTitle => 'Молитви Када';

  @override
  String get qadaSubtitle => 'Следете пропуснатите молитви за наваксване';

  @override
  String qadaOwedTotal(int count) {
    return '$count молитви за наваксване';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count наваксани';
  }

  @override
  String get qadaMakeUp => 'Навакса една';

  @override
  String get qadaEstimate => 'Добави пропуснати дни';

  @override
  String get qadaEstimateHint => 'Добавя по една от всяка молитва за ден';

  @override
  String get qadaDaysField => 'Дни';

  @override
  String get qadaAdd => 'Добави';

  @override
  String khatmPerDay(int pages) {
    return 'Около $pages страници на ден';
  }

  @override
  String get zakatTitle => 'Калкулатор за Закят';

  @override
  String get zakatSubtitle => '2.5% от спестяванията над нисаб';

  @override
  String get zakatAssets => 'Какво притежавате';

  @override
  String get zakatCash => 'Пари в брой и банкови салда';

  @override
  String get zakatGoldGrams => 'Злато (грамове)';

  @override
  String get zakatSilverGrams => 'Сребро (грамове)';

  @override
  String get zakatInvestments => 'Инвестиции и стоки за търговия';

  @override
  String get zakatReceivables => 'Пари, които ви дължат';

  @override
  String get zakatDebts => 'Дългове с настъпил падеж';

  @override
  String get zakatPrices => 'Днешни цени (за грам)';

  @override
  String get zakatGoldPrice => 'Цена на златото';

  @override
  String get zakatSilverPrice => 'Цена на среброто';

  @override
  String get zakatNisabBasis => 'Нисаб въз основа на';

  @override
  String get zakatGoldNisab => 'Злато (85 г)';

  @override
  String get zakatSilverNisab => 'Сребро (595 г)';

  @override
  String get zakatNetWealth => 'Облагаемо със закят богатство';

  @override
  String get zakatNisab => 'Нисаб';

  @override
  String get zakatDue => 'Дължим закят';

  @override
  String get zakatBelowNisab => 'Под нисаб: не се дължи закят.';

  @override
  String get zakatNeedPrice =>
      'Въведете цената на златото или среброто, за да изчислите нисаба.';

  @override
  String get zakatDisclaimer =>
      'Закят се дължи върху богатство, държано пълна лунна година. За специални случаи попитайте учен.';

  @override
  String get ramadanTitle => 'Рамадан';

  @override
  String get ramadanSubtitle => 'Сухур, ифтар и вашите пости';

  @override
  String ramadanDaysUntil(int days) {
    return '$days дни до Рамадан';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Ден $day от Рамадан';
  }

  @override
  String get ramadanSuhoorEnds => 'Сухурът свършва';

  @override
  String get ramadanIftar => 'Ифтар';

  @override
  String get ramadanUntilIftar => 'До ифтар';

  @override
  String get ramadanUntilSuhoor => 'До края на сухура';

  @override
  String get ramadanFastLog => 'Моите пости';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total дни пост';
  }

  @override
  String get ramadanFastHint => 'Докоснете ден, за да го отбележите като пост.';

  @override
  String get ramadanSuhoorReminder => 'Напомняне за сухур';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      '45 минути преди Фаджр, през Рамадан';

  @override
  String get ramadanSuhoorNotificationTitle => 'Време е за сухур';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Фаджр е в $time. Яжте и пийте преди това.';
  }

  @override
  String get ramadanNeedLocation =>
      'Необходими са часове за молитва за сухур и ифтар.';

  @override
  String get ramadanDuaIftar => 'Дуа за ифтар';

  @override
  String get azkarCatIftar => 'Разговяване';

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
  String get verseOfTheDay => 'Аят на деня';

  @override
  String get shortcutsNow => 'Сега';

  @override
  String get shortcutKhatmToday => 'Четене на Quran за днес';

  @override
  String get shortcutStartKhatm => 'Планирай хатм';

  @override
  String get hifzTitle => 'Заучаване';

  @override
  String get hifzSubtitle => 'Повтаряйте аятите, докато ги запомните';

  @override
  String hifzRange(int from, int to) {
    return 'Аяти $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Повтори всеки аят';

  @override
  String get hifzRounds => 'Повтори целия диапазон';

  @override
  String get hifzEndless => 'Докато не спра';

  @override
  String get hifzHideText => 'Скрий арабския текст';

  @override
  String get hifzHideTextHint => 'Докоснете аят, за да се проверите';

  @override
  String get hifzStart => 'Започни заучаване';

  @override
  String get hifzStop => 'Стоп';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Аят $ayah · $rep/$reps · кръг $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Ръководство за вуду и молитва';

  @override
  String get guideSubtitle => 'Стъпка по стъпка';

  @override
  String get guideWudu => 'Вуду';

  @override
  String get guideSalah => 'Молитва';

  @override
  String get guideNote =>
      'Следва общоприетата сунитска практика. Някои подробности се различават между мезхебите; следвайте наученото.';

  @override
  String guideStep(int n) {
    return 'Стъпка $n';
  }

  @override
  String get wudu1T => 'Намерение и Bismillah';

  @override
  String get wudu1B =>
      'Направете в сърцето си намерение за вуду, след това кажете Bismillah.';

  @override
  String get wudu2T => 'Измийте ръцете';

  @override
  String get wudu2B =>
      'Измийте двете ръце до китките три пъти, и между пръстите.';

  @override
  String get wudu3T => 'Изплакнете устата';

  @override
  String get wudu3B =>
      'Вземете вода в устата, раздвижете я и я изплюйте, три пъти.';

  @override
  String get wudu4T => 'Изплакнете носа';

  @override
  String get wudu4B =>
      'Всмучете вода в носа с дясната ръка и издухайте с лявата, три пъти.';

  @override
  String get wudu5T => 'Измийте лицето';

  @override
  String get wudu5B =>
      'Измийте цялото лице от линията на косата до брадичката и от ухо до ухо, три пъти.';

  @override
  String get wudu6T => 'Измийте ръцете до лактите';

  @override
  String get wudu6B =>
      'Измийте дясната ръка от върховете на пръстите до лакътя включително три пъти, след това лявата.';

  @override
  String get wudu7T => 'Помажете главата';

  @override
  String get wudu7B =>
      'С мокри ръце прекарайте по главата отпред назад и обратно, веднъж.';

  @override
  String get wudu8T => 'Помажете ушите';

  @override
  String get wudu8B =>
      'Избършете вътрешната страна на ушите с показалците, а външната с палците, веднъж.';

  @override
  String get wudu9T => 'Измийте краката';

  @override
  String get wudu9B =>
      'Измийте десния крак до глезена включително три пъти, и между пръстите, след това левия.';

  @override
  String get wudu10T => 'Дуа след вуду';

  @override
  String get wudu10B => 'Засвидетелствайте и помолете Аллах да ви пречисти.';

  @override
  String get salah1T => 'Обърнете се към Кибла';

  @override
  String get salah1B =>
      'Застанете с лице към Кибла с вуду и направете в сърцето си намерение за молитвата.';

  @override
  String get salah2T => 'Встъпителен такбир';

  @override
  String get salah2B => 'Вдигнете ръце и кажете Allahu Akbar, за да започнете.';

  @override
  String get salah3T => 'Изправено стоене и рецитация';

  @override
  String get salah3B =>
      'Поставете дясната ръка върху лявата. Рецитирайте сура Ал-Фатиха, след това друга сура или няколко аята.';

  @override
  String get salah4T => 'Поклон (rukoo)';

  @override
  String get salah4B =>
      'Кажете Allahu Akbar и се наведете с изправен гръб и ръце върху коленете.';

  @override
  String get salah5T => 'Изправяне от rukoo';

  @override
  String get salah5B =>
      'Изправете се, като казвате първата фраза, а втората — когато сте изправени.';

  @override
  String get salah6T => 'Падане по очи (sujood)';

  @override
  String get salah6B =>
      'Кажете Allahu Akbar и паднете по очи с чело и нос, двете длани, двете колене и пръстите на краката.';

  @override
  String get salah7T => 'Седене между двата сюджуда';

  @override
  String get salah7B =>
      'Кажете Allahu Akbar, поседнете за кратко, след това направете втори sujood по същия начин. Така завършва един rak\'ah.';

  @override
  String get salah8T => 'Ташахуд (tashahhud)';

  @override
  String get salah8B =>
      'След всеки втори rak\'ah седнете и рецитирайте tashahhud.';

  @override
  String get salah9T => 'Благослов за Пророка';

  @override
  String get salah9B =>
      'При последното сядане, след tashahhud, изпратете благослов за Пророка ﷺ.';

  @override
  String get salah10T => 'Заключителен salam';

  @override
  String get salah10B =>
      'Обърнете лицето си надясно, а после наляво, като всеки път казвате As-salamu alaykum wa rahmatullah.';

  @override
  String get salahRakahs =>
      'Задължителни rak\'ah: Фаджр 2 · Дхухр 4 · Аср 4 · Магриб 3 · Иша 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer – извършена';
  }

  @override
  String get prayerDoneAccept => 'Нека Аллах приеме молитвата ви';

  @override
  String prayerDoneToday(int count) {
    return 'Днес: $count/5 молитви';
  }

  @override
  String get prayerDoneAllFive => 'Всичките пет молитви са извършени днес!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count хасанат';
  }

  @override
  String get prayerDoneContinue => 'Продължи';

  @override
  String get prayerDoneDouble => 'x2 · Гледай реклама';

  @override
  String get prayerDoneDoubled => 'Удвоено!';

  @override
  String get alarmStop => 'СТОП';

  @override
  String get alarmSwipeHint => 'Плъзнете нагоре или надолу за спиране';

  @override
  String get alarmOpenApp => 'Отвори приложението';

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
  String get splashAdsNotice => 'Това действие може да съдържа реклами';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'След $fajr и след $asr';
  }

  @override
  String get azkarDoneToday => 'Изпълнено днес';

  @override
  String get skinsTitle => 'Теми';

  @override
  String get skinsSettingsSubtitle => 'Теми на приложението и броеници тасбих';

  @override
  String get skinsTabApp => 'Тема на приложението';

  @override
  String get skinsTabBeads => 'Броеници тасбих';

  @override
  String get skinEmerald => 'Смарагд';

  @override
  String get skinEmeraldDesc => 'Наситен смарагд с мек златен нюанс';

  @override
  String get skinDesert => 'Пустинен здрач';

  @override
  String get skinDesertDesc => 'Топъл пясък, кехлибарена светлина, дюни';

  @override
  String get skinMedina => 'Нощ в Медина';

  @override
  String get skinMedinaDesc => 'Полунощно индиго, полумесец и звезди';

  @override
  String get skinAndalus => 'Андалуски рубин';

  @override
  String get skinAndalusDesc => 'Бордо и розово злато под подковообразни арки';

  @override
  String get skinIsfahan => 'Плочки от Исфахан';

  @override
  String get skinIsfahanDesc => 'Тюркоазени плочки с осмолъчни звезди';

  @override
  String get skinAmethyst => 'Аметист';

  @override
  String get skinAmethystDesc => 'Виолетова нощ с преплетени кръгове';

  @override
  String get skinOnyxGold => 'Оникс и злато';

  @override
  String get skinOnyxGoldDesc =>
      'Черно като въглен, чиста златна решетка и рамка';

  @override
  String get skinRamadan => 'Нощ на Рамадан';

  @override
  String get skinRamadanDesc =>
      'Кралско синьо, златни фенери, куполи и полумесец';

  @override
  String get beadWood => 'Агарово дърво';

  @override
  String get beadJade => 'Зелен нефрит';

  @override
  String get beadOnyx => 'Черен оникс';

  @override
  String get beadLapis => 'Лапис лазули';

  @override
  String get beadCarnelian => 'Червен карнеол';

  @override
  String get beadPearl => 'Перла';

  @override
  String get beadAmethyst => 'Аметист';

  @override
  String get beadTurquoise => 'Тюркоаз';

  @override
  String get beadTigersEye => 'Тигрово око';

  @override
  String get beadGolden => 'Златна филиграна';

  @override
  String get skinInUse => 'Използва се';

  @override
  String get skinApply => 'Приложи';

  @override
  String get skinFree => 'Безплатно';

  @override
  String get skinLocked => 'Заключено';

  @override
  String skinUnlockHasanat(String count) {
    return 'Достигнете $count хасанат';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Достигнете $count зикър';
  }

  @override
  String get skinWatchAd => 'Гледайте реклама: пробвайте за 3 дни';

  @override
  String get skinPremiumOnly => 'Само за Premium';

  @override
  String get skinGetPremium => 'Отключете завинаги с Premium';

  @override
  String get skinAdNotReady =>
      'Рекламата още не е готова. Моля, опитайте отново след малко.';

  @override
  String skinUnlockedToast(String name) {
    return '$name е отключена!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Вашите хасанат: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Вашият зикър: $count';
  }

  @override
  String get skinChooseBeads => 'Изберете броеница';

  @override
  String skinTrialLeft(String time) {
    return 'Пробен период · остават $time';
  }

  @override
  String skinTrialToast(String name) {
    return '$name е отключена за 3 дни';
  }

  @override
  String get skinRamadanFreeHint => 'Безплатно всеки Рамадан';

  @override
  String get skinsTabFrames => 'Рамки';

  @override
  String get frameHint =>
      'Рамка около заглавието на сурата. Всички са безплатни.';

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
  String get frameNone => 'Без рамка';

  @override
  String get frameCartouche => 'Картуш';

  @override
  String get frameClassic => 'Класическо злато';

  @override
  String get frameMihrab => 'Арка михраб';

  @override
  String get frameOttoman => 'Османска';

  @override
  String get frameStar => 'Звездни краища';

  @override
  String get frameVine => 'Лозова виеща се линия';

  @override
  String get frameBeads => 'Перлена рамка';

  @override
  String get frameRoyal => 'Кралска корона';

  @override
  String get notificationPermissionNeeded =>
      'Разрешете известията в Настройки, за да получавате това напомняне.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Нови теми и мъниста: опитайте всички безплатно 7 дни. Остават $time';
  }

  @override
  String get newBadge => 'НОВО';

  @override
  String get iapSuccessTitle => 'Покупката е завършена';

  @override
  String iapSuccessBody(String product) {
    return '$product вече е ваш. Благодарим, че подкрепяте приложението!';
  }

  @override
  String get iapRestoredTitle => 'Покупката е възстановена';

  @override
  String iapRestoredBody(String product) {
    return '$product отново е активен на това устройство.';
  }

  @override
  String get iapFailedTitle => 'Покупката не бе успешна';

  @override
  String get iapFailedBody =>
      'Не сте таксувани. Проверете връзката и начина на плащане и опитайте отново.';

  @override
  String get iapUnlockSkins => 'Всички теми и зърна за тасбих са отключени';

  @override
  String get iapChooseTheme => 'Изберете тема';

  @override
  String get hifzGuide =>
      'Докоснете тук, за да наизустите: повтаряйте аятите и скрийте текста, за да се проверите';

  @override
  String get gotIt => 'Разбрах';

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
  String get alarmVibrateOnly => 'Само вибрация за тази молитва';

  @override
  String get prayerAlertQuestion =>
      'Как да ви известяват времената за молитва?';

  @override
  String get prayerAlertAdhan => 'Езан';

  @override
  String get prayerAlertChangeLater =>
      'Можете да промените това за всяка молитва от началния екран.';

  @override
  String get inviteFriends => 'Покани приятели';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Получавай $points точки всеки ден, в който каниш';
  }

  @override
  String get inviteSheetTitle => 'Покани приятели, спечели точки';

  @override
  String get inviteRewardYou => 'Ти, веднъж на ден';

  @override
  String get inviteRewardFriend => 'Приятелят ти, когато инсталира';

  @override
  String get inviteDoneToday => 'Получено днес, ела отново утре';

  @override
  String get inviteSheetBody =>
      'Сподели Quran Pro, за да не пропускат приятелите ти намаз. Точките отключват теми и мъниста за тесбих.';

  @override
  String get inviteShareButton => 'Сподели линк за покана';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Ес-селяму алейкум! Използвам Quran Pro за времената за намаз с езан, кибла и Корана. Инсталирай го чрез моя линк и получи $points безплатни точки: $link';
  }

  @override
  String get inviteWelcomeTitle => 'Подарък за добре дошли от приятел';

  @override
  String get pointsTaskInvite => 'Покани приятел';

  @override
  String get appNewsSetting => 'Новини за приложението';

  @override
  String get appNewsSettingSubtitle =>
      'Актуализации и напомняния от време на време';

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
