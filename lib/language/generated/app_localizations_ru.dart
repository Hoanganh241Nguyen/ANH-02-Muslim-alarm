// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get week => 'Неделя';

  @override
  String get month => 'Месяц';

  @override
  String get lifetime => 'За всё время';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Сделайте паузу в делах и найдите время для Аллаха.';

  @override
  String get prayerAlarmDefaultName => 'Намаз';

  @override
  String productUnavailable(Object id) {
    return 'Товар $id недоступен для покупки.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'Покупка $productId завершена!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'Покупка $productId восстановлена!';
  }

  @override
  String daysCount(Object count) {
    return '$count дней';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'СКОРО: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Расстояние до Мекки: $distance км';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Напомнить через $minutes мин.';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'Наступило время намаза $prayerName';
  }

  @override
  String roundValue(Object round) {
    return 'Круг: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return 'Выбран язык: $language';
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
    return '$count аятов';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Аят №: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current из $total аятов';
  }

  @override
  String get selectSurah => 'Выберите суру';

  @override
  String get meccan => 'МЕККАНСКАЯ';

  @override
  String get medinan => 'МЕДИНСКАЯ';

  @override
  String levelNumber(Object level) {
    return 'УРОВЕНЬ $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Сура Аль-Бакара 2:238)';

  @override
  String get text1juz => '1 джуз';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 страниц';

  @override
  String get text100dhikr => '100 зикров';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 страниц';

  @override
  String get text28cclearsky => '28°C - Ясное небо';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 страниц';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'О приложении';

  @override
  String get aboutQuranPro => 'О Quran Pro';

  @override
  String get activity => 'Активность';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Реклама загружается. Повторите попытку чуть позже.';

  @override
  String get addCustomDhikr => 'Добавить свой зикр';

  @override
  String get addCustomDhikr2 => 'Добавить свой зикр';

  @override
  String get addDhikr => 'Добавить зикр';

  @override
  String get adjustPosition => 'НАСТРОИТЬ ПОЛОЖЕНИЕ';

  @override
  String get afternoon => 'ДЕНЬ';

  @override
  String get alMasjidAlHaram => 'Аль-Масджид аль-Харам';

  @override
  String get alhamdulillahiRabbilAlamin => 'Альхамдулиллахи Раббиль Алямин';

  @override
  String get alignedToQibla => 'НАПРАВЛЕНО НА КИБЛУ';

  @override
  String get allPraiseIsDueToAllah => 'Вся хвала принадлежит Аллаху';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Все премиум-функции по сниженной цене';

  @override
  String get allInOneQuranApp => 'Всё для Корана в одном приложении';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Мне достаточно Аллаха; нет божества, кроме Него';

  @override
  String get allahIsTheGreatest => 'Аллах Величайший';

  @override
  String get allahuAkbar => 'Аллаху Акбар';

  @override
  String get allahummaSalliAlaMuhammad => 'Аллахумма салли аля Мухаммад';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Разрешите доступ к геолокации или нажмите «Повторить», чтобы использовать резервное расписание.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Разрешите уведомления, чтобы получать время намазов и ежедневные напоминания.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Разрешите приложению работать в фоне';

  @override
  String get app => 'Приложение';

  @override
  String get arabic => 'Арабский';

  @override
  String get asr => 'Аср';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Аузу билляхи мин аш-шайтани р-раджим';

  @override
  String get avg => 'Сред.';

  @override
  String get ayah => 'Аят';

  @override
  String get batteryOptimization => 'Оптимизация батареи';

  @override
  String get beautifulWidgets => 'Красивые виджеты';

  @override
  String get bestValue => 'ЛУЧШАЯ ЦЕНА';

  @override
  String get blackOnyx => 'Чёрный оникс';

  @override
  String get bookmarks => 'Закладки';

  @override
  String get brightIvoryInterface => 'Светлый интерфейс цвета слоновой кости';

  @override
  String get calculatingDistance => 'Вычисление расстояния...';

  @override
  String get calibrateYourDirection => 'Откалибруйте направление';

  @override
  String get cancel => 'Отмена';

  @override
  String get change => 'Изменить';

  @override
  String get changeTasbihMode => 'Сменить режим тасбиха?';

  @override
  String get chooseDhikr => 'Выберите зикр';

  @override
  String get chooseDisplayLanguage => 'Выберите язык интерфейса';

  @override
  String get chooseTheme => 'Выберите тему';

  @override
  String get chooseYourPreferredLanguage => 'Выберите удобный язык';

  @override
  String get clickOrSwipeToCount => 'Нажимайте или проводите для счёта';

  @override
  String get close => 'Закрыть';

  @override
  String get closeCustomGoal => 'Закрыть свою цель';

  @override
  String get completeAtLeast33Dhikr => 'Совершите не менее 33 зикров';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Соедините сердце со Священным Кораном.';

  @override
  String get continueReading => 'Продолжить чтение';

  @override
  String get countsPerRound => 'Повторений в круге';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Соберите коллекцию из искусно созданных духовных самоцветов.';

  @override
  String get current => 'ТЕКУЩИЙ';

  @override
  String get current2 => 'Текущий';

  @override
  String get currentLocationToMecca => 'От вашего местоположения до Мекки';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Текущий прогресс сбросится для нового режима.';

  @override
  String get currentStreak => 'Текущая серия';

  @override
  String get custom => 'Свой';

  @override
  String get customDhikr => 'Свой зикр';

  @override
  String get customGoal => 'Своя цель';

  @override
  String get customPrayerSounds => 'Свои звуки для намазов';

  @override
  String get dailyGoal => 'Ежедневная цель';

  @override
  String get dailyQuests => 'Ежедневные задания';

  @override
  String get dailyQuranReminder => 'Ежедневное напоминание о Коране';

  @override
  String get dailyReminders => 'Ежедневные напоминания';

  @override
  String get dailyTasbih => 'Ежедневный тасбих';

  @override
  String get dark => 'Тёмная';

  @override
  String get dawn => 'РАССВЕТ';

  @override
  String get debug => 'Отладка';

  @override
  String get dhikr => 'Зикр';

  @override
  String get dhikrActivity => 'Активность зикра';

  @override
  String get dhuAlHijjah => 'Зуль-Хиджа';

  @override
  String get dhuAlQadah => 'Зуль-Када';

  @override
  String get dhuhr => 'Зухр';

  @override
  String get direction => 'НАПРАВЛЕНИЕ';

  @override
  String get disableBatteryOptimization => 'Отключить оптимизацию батареи';

  @override
  String get disableOptimization => 'ОТКЛЮЧИТЬ ОПТИМИЗАЦИЮ';

  @override
  String get distance => 'РАССТОЯНИЕ';

  @override
  String get e => 'В';

  @override
  String get eGHasbunallah => 'напр. ХасбунАллах';

  @override
  String get east => 'Восток';

  @override
  String get enableAutoStart => 'Включить автозапуск';

  @override
  String get enableNotifications => 'Включить уведомления';

  @override
  String get notificationsEnabled => 'Уведомления включены';

  @override
  String get enableReminders => 'Включить напоминания';

  @override
  String get english => 'Английский';

  @override
  String get enterYourName => 'Введите имя';

  @override
  String get equipped => 'ВЫБРАНО';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Всё необходимое для удобного чтения Корана.';

  @override
  String get fajr => 'Фаджр';

  @override
  String get feedback => 'Отзыв';

  @override
  String get first => 'Первый';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'Для наибольшей точности держите телефон ровно и вдали от магнитных предметов.';

  @override
  String get free => 'Бесплатно';

  @override
  String get fullBundle => 'Полный набор';

  @override
  String get getAnAdFreeExperienceForever => 'Навсегда уберите рекламу';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Получайте напоминания и читайте регулярно.';

  @override
  String get getStarted => 'Начать';

  @override
  String get gloryAndPraiseBeToAllah => 'Пречист Аллах и хвала Ему';

  @override
  String get gloryBeToAllah => 'Пречист Аллах';

  @override
  String get gloryBeToAllahTheMagnificent => 'Пречист Аллах Великий';

  @override
  String get goToHome => 'На главную';

  @override
  String get goldenEngraved => 'Золотая гравировка';

  @override
  String get greenJade => 'Зелёный нефрит';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Ханой, Вьетнам';

  @override
  String get haptic => 'Вибрация';

  @override
  String get hasanatHub => 'Центр хасанат';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Хасбияллаху ля иляха илля Хува';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Главная';

  @override
  String get howYourDataIsHandled => 'Как обрабатываются ваши данные';

  @override
  String get iSeekForgivenessFromAllah => 'Прошу прощения у Аллаха';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Прибегаю к Аллаху от проклятого шайтана';

  @override
  String get immediateAlerts => 'Мгновенные оповещения';

  @override
  String get inTheNameOfAllah => 'С именем Аллаха';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Поистине, мы принадлежим Аллаху и к Нему возвращаемся';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'Инна лилляхи ва инна иляйхи раджиун';

  @override
  String get isha => 'Иша';

  @override
  String get jumadaAlAwwal => 'Джумада аль-Авваль';

  @override
  String get jumadaAlThani => 'Джумада ас-Сани';

  @override
  String get juz => 'ДЖУЗ';

  @override
  String get juz2 => 'Джуз';

  @override
  String get keepAdhanAlarmsReliable => 'Чтобы азан звучал вовремя';

  @override
  String get keepItUpYouReDoingGreat =>
      'Так держать! У вас отлично получается.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Азан прозвучит вовремя, даже когда приложение закрыто.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'Ля хауля ва ля куввата илля биллях';

  @override
  String get laIlahaIllallah => 'Ля иляха илляллах';

  @override
  String get language => 'Язык';

  @override
  String get lapisLazuli => 'Лазурит';

  @override
  String get last7Days => 'Последние 7 дней';

  @override
  String get later => 'ПОЗЖЕ';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Начнём ваш прекрасный путь с Кораном.';

  @override
  String get letSPersonalizeYourExperience => 'Настроим приложение\nпод вас';

  @override
  String get light => 'Светлая';

  @override
  String get lightMode => 'Светлая тема';

  @override
  String get listenToOrReadAnyAyahToday =>
      'Послушайте или прочитайте любой аят сегодня';

  @override
  String get locating => 'Определение места...';

  @override
  String get location => 'Местоположение';

  @override
  String get locationPermissionsAreDenied => 'Доступ к геолокации запрещён';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Доступ к геолокации запрещён навсегда.';

  @override
  String get locationServicesAreDisabled => 'Службы геолокации отключены.';

  @override
  String get longestStreak => 'Лучшая серия';

  @override
  String get maghrib => 'Магриб';

  @override
  String get maybeLater => 'Может быть, позже';

  @override
  String get meccaSaudiArabia => 'Мекка, Саудовская Аравия';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'Господь мой, прости и помилуй';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Господь мой, я нуждаюсь в любом благе, которое Ты ниспошлёшь';

  @override
  String get myLordIncreaseMeInKnowledge => 'Господь мой, приумножь мои знания';

  @override
  String get myLordMakeItEasyAndDoNot => 'Господь мой, облегчи и не затрудняй';

  @override
  String get n => 'С';

  @override
  String get nameOptional => 'Имя (необязательно)';

  @override
  String get next => 'Далее';

  @override
  String get nextDhikr => 'Следующий зикр';

  @override
  String get nextPrayer => 'СЛЕДУЮЩИЙ НАМАЗ';

  @override
  String get night => 'НОЧЬ';

  @override
  String get nightEmeraldInterface => 'Ночной изумрудный интерфейс';

  @override
  String get noBookmarksYet => 'Закладок пока нет';

  @override
  String get noon => 'ПОЛДЕНЬ';

  @override
  String get north => 'Север';

  @override
  String get northeast => 'Северо-восток';

  @override
  String get northwest => 'Северо-запад';

  @override
  String get notificationsAlarm => 'Уведомления и будильник';

  @override
  String get notificationsForPrayerTimes => 'Уведомления о времени намазов';

  @override
  String get oAllahSendBlessingsUponMuhammad => 'О Аллах, благослови Мухаммада';

  @override
  String get oEverLivingOSustainer => 'О Живой, О Вседержитель';

  @override
  String get openAutoStart => 'ОТКРЫТЬ АВТОЗАПУСК';

  @override
  String get optimizeAdhanPerformance => 'Оптимизировать работу азана';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Господь наш, даруй нам благо в этом мире';

  @override
  String get page => 'СТРАНИЦА';

  @override
  String get pearl => 'Жемчуг';

  @override
  String get personalizeYourAdhanNotifications => 'Настройте уведомления азана';

  @override
  String get praiseBeToAllahLordOfTheWorlds => 'Хвала Аллаху, Господу миров';

  @override
  String get prayerAlarms => 'Будильники намазов';

  @override
  String get prayerSchedule => 'Расписание намазов';

  @override
  String get prayerTimeNotifications => 'Уведомления о времени намазов';

  @override
  String get prayerTimesAreLoading => 'Время намазов загружается';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Время намазов, кибла, чтение Корана и тасбих в одном спутнике на каждый день.';

  @override
  String get prayerQuranQibla => 'НАМАЗ • КОРАН • КИБЛА';

  @override
  String get premiumThemes => 'Премиум-темы';

  @override
  String get preparingYourSpiritualJourney => 'Готовим ваш духовный путь...';

  @override
  String get previousDhikr => 'Предыдущий зикр';

  @override
  String get privacyChoices => 'Настройки конфиденциальности';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get qibla => 'Кибла';

  @override
  String get qiblaFinder => 'Поиск киблы';

  @override
  String get qiblaMap => 'Карта Киблы';

  @override
  String get quran => 'Коран';

  @override
  String get quranPlayback => 'Воспроизведение Корана';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro объединяет время намазов, киблу, чтение Корана и тасбих в одном простом спутнике на каждый день.';

  @override
  String get quranProPreferences => 'Настройки Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro хранит настройки знакомства и прогресса локально на этом устройстве. Аналитика может использоваться для повышения стабильности и качества.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro хранит ваш прогресс тасбиха локально на этом устройстве. Аналитика может использоваться для повышения стабильности приложения и качества продукта.';

  @override
  String get quranRecitation => 'Рецитация Корана';

  @override
  String get rabbanaAtinaFidDunyaHasanah => 'Раббана атина фид-дунья хасана';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'Рабби инни лима анзальта иляйя мин хайрин факир';

  @override
  String get rabbiYassirWaLaTuassir => 'Рабби яссир ва ля туассир';

  @override
  String get rabbiZidniIlma => 'Рабби зидни ильма';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'Раббигфир вархам ва анта хайрур-рахимин';

  @override
  String get rabiAlAwwal => 'Раби аль-Авваль';

  @override
  String get rabiAlThani => 'Раби ас-Сани';

  @override
  String get rateApp => 'Оценить приложение';

  @override
  String get rateQuranPro => 'Оценить Quran Pro';

  @override
  String get readListen => 'Чтение и аудио';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Читайте Коран в прекрасном исполнении чтецов.';

  @override
  String get recent => 'Недавние';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Рекомендуется для Xiaomi, Oppo, Vivo и Huawei';

  @override
  String get redCarnelian => 'Красный сердолик';

  @override
  String get remindMeAt => 'Напомнить в';

  @override
  String get removeAds => 'Убрать рекламу';

  @override
  String get requestingLocationPermission => 'Запрос доступа к геолокации...';

  @override
  String get reset => 'Сбросить';

  @override
  String get retry => 'Повторить';

  @override
  String get returnToCompass => 'Вернуться к компасу';

  @override
  String get s => 'Ю';

  @override
  String get save => 'Сохранить';

  @override
  String get saveGoal => 'Сохранить цель';

  @override
  String get searchSurahNumberArabic => 'Поиск: сура, номер, арабский...';

  @override
  String get searchSurah => 'Поиск суры...';

  @override
  String get selectLanguage => 'Выберите язык';

  @override
  String get selectTheThemeYouLike => 'Выберите понравившуюся тему';

  @override
  String get selectYourBead => 'Выберите чётки';

  @override
  String get shop => 'Магазин';

  @override
  String get shopCustomization => 'Магазин и оформление';

  @override
  String get sound => 'Звук';

  @override
  String get south => 'Юг';

  @override
  String get southeast => 'Юго-восток';

  @override
  String get southwest => 'Юго-запад';

  @override
  String get specialOccasionsAndMore => 'Особые даты и не только';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Оценка в магазине станет доступна, когда страница приложения будет опубликована.';

  @override
  String get subhanallahiWaBihamdihi => 'СубханАллахи ва бихамдихи';

  @override
  String get subhanallahilAzim => 'СубханАллахиль Азым';

  @override
  String get sunset => 'ЗАКАТ';

  @override
  String get supportQuranProOnTheStore => 'Поддержите Quran Pro в магазине';

  @override
  String get surah => 'Сура';

  @override
  String get tasbih => 'Тасбих';

  @override
  String get tasbihSettings => 'Настройки тасбиха';

  @override
  String get tellUsWhatToImprove => 'Расскажите, что улучшить';

  @override
  String get termsOfUse => 'Условия использования';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Спасибо, что пользуетесь Quran Pro. Оценка в магазине станет доступна, когда страница приложения будет опубликована.';

  @override
  String get thereIsNoDeityExceptAllah => 'Нет божества, кроме Аллаха';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Нет мощи и силы ни у кого, кроме Аллаха';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Это поможет настроить напоминания и следить за вашим прогрессом.';

  @override
  String get tigerSEye => 'Тигровый глаз';

  @override
  String get today => 'Сегодня';

  @override
  String get total => 'Всего';

  @override
  String get totalHasanat => 'ВСЕГО ХАСАНАТ';

  @override
  String get trackProgress => 'Отслеживание прогресса';

  @override
  String get trackYourReadingAndAchievements =>
      'Следите за чтением и достижениями.';

  @override
  String get tryAgain => 'Повторить';

  @override
  String get undo => 'Отменить';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Откройте все темы и настройки оформления';

  @override
  String get usageGuidelines => 'Правила использования';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Используйте Quran Pro с уважением — для личного поклонения, обучения и ежедневных исламских практик.';

  @override
  String get viewAll => 'Показать все';

  @override
  String get w => 'З';

  @override
  String get welcome => 'Добро пожаловать';

  @override
  String get west => 'Запад';

  @override
  String get yaHayyuYaQayyum => 'Я Хайю Я Каюм';

  @override
  String get youReAllSet => 'Всё готово!';

  @override
  String get yourProgress => 'Ваш прогресс';

  @override
  String get continueLabel => 'Продолжить';

  @override
  String get amethyst => 'Аметист';

  @override
  String get indonesian => 'Индонезийский';

  @override
  String get turkish => 'Турецкий';

  @override
  String get vietnamese => 'Вьетнамский';

  @override
  String get turquoise => 'Бирюза';

  @override
  String get wood => 'Дерево';

  @override
  String get left => 'осталось';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Вдохновение прямо на главном экране.';

  @override
  String get settings => 'Настройки';

  @override
  String get rounds => 'Круги';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Напоминания о намазе и полноэкранный будильник';

  @override
  String get holyMessage => 'Ежедневное напоминание';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'Все настройки приложения в одном месте';

  @override
  String get aboutQuranProDescription =>
      'Время намаза, Кибла, чтение Корана и тасбих в одном ежедневном помощнике.';

  @override
  String get feedbackDescription =>
      'Отправьте отзыв на support@quranpro.app. Ваши предложения помогают улучшать разделы намаза, Корана, Киблы и тасбиха.';

  @override
  String get stopAudio => 'Остановить аудио';

  @override
  String get previousAyah => 'Предыдущий аят';

  @override
  String get nextAyah => 'Следующий аят';

  @override
  String get reminderRing => 'Со звуком';

  @override
  String get reminderVibrate => 'Только вибрация';

  @override
  String get reminderSilent => 'Выкл.';

  @override
  String get darkMode => 'Тёмная тема';

  @override
  String get unlimited => 'Без ограничений';

  @override
  String get skip => 'Пропустить';

  @override
  String get productUnavailableFriendly =>
      'Этот товар сейчас недоступен. Повторите попытку позже.';

  @override
  String get restorePurchases => 'Восстановить покупки';

  @override
  String get calibratingCompass => 'Калибровка… двигайте телефон восьмёркой';

  @override
  String get estimatedLocation => 'Примерное местоположение';

  @override
  String get exploreMore => 'Обзор';

  @override
  String get dailyToolkit => 'Ежедневные исламские инструменты';

  @override
  String get toolkitMore => 'Ещё';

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
  String get namesOfAllah => '99 имён Аллаха';

  @override
  String get asmaUlHusna => 'Асма уль-Хусна';

  @override
  String get searchNames => 'Поиск по именам или значениям';

  @override
  String get noNamesFound => 'Имена не найдены';

  @override
  String get islamicCalendar => 'Исламский календарь';

  @override
  String get hijriCalendarSubtitle => 'Даты хиджры и исламские события';

  @override
  String get upcomingIslamicEvents => 'Ближайшие события';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Через $count дня',
      many: 'Через $count дней',
      few: 'Через $count дня',
      one: 'Завтра',
      zero: 'Сегодня',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Исламский Новый год';

  @override
  String get eventAshura => 'День Ашура';

  @override
  String get eventMawlid => 'Маулид ан-Наби';

  @override
  String get eventIsraMiraj => 'Исра и Мирадж';

  @override
  String get eventMidShaban => 'Середина Шаабана';

  @override
  String get eventRamadanStart => 'Начало Рамадана';

  @override
  String get eventLaylatAlQadr => 'Ляйлят аль-Кадр';

  @override
  String get eventEidAlFitr => 'Ид аль-Фитр';

  @override
  String get eventArafah => 'День Арафа';

  @override
  String get eventEidAlAdha => 'Ид аль-Адха';

  @override
  String get hijriDateNote =>
      'Даты хиджры рассчитаны (Умм аль-Кура) и могут отличаться на день от местного наблюдения луны.';

  @override
  String get calendarHijri => 'Хиджра';

  @override
  String get calendarGregorian => 'Григорианский';

  @override
  String get holyMessageText1 =>
      'Лучшие из вас — те, у кого наилучший нрав и характер. (Сахих аль-Бухари)';

  @override
  String get holyMessageText2 =>
      'Аллах не смотрит на ваш облик и имущество, но смотрит на ваши сердца и деяния. (Муслим)';

  @override
  String get holyMessageText3 =>
      'Самые любимые Аллахом деяния — самые постоянные, даже если они малы. (аль-Бухари)';

  @override
  String get holyMessageText4 =>
      'Доброта — признак веры, и у кого нет доброты, у того нет веры. (Муслим)';

  @override
  String get holyMessageText5 => 'Говори благое или молчи. (аль-Бухари)';

  @override
  String get aboutTagline =>
      'Ваш ежедневный спутник в намазе, Коране и поминании Аллаха.';

  @override
  String get aboutFeaturesTitle => 'Что внутри';

  @override
  String get aboutFeaturePrayerTitle => 'Время намаза и Адхан';

  @override
  String get aboutFeaturePrayerBody =>
      'Точное время для вашего места и полноэкранные будильники Адхана.';

  @override
  String get aboutFeatureQiblaTitle => 'Направление Киблы';

  @override
  String get aboutFeatureQiblaBody =>
      'Компас, указывающий на Каабу, где бы вы ни были.';

  @override
  String get aboutFeatureQuranTitle => 'Чтение Корана';

  @override
  String get aboutFeatureQuranBody =>
      'Все 114 сур и закладки, чтобы продолжить с того же места.';

  @override
  String get aboutFeatureTasbihTitle => 'Цифровой тасбих';

  @override
  String get aboutFeatureTasbihBody => 'Считайте зикр одним касанием.';

  @override
  String get aboutFeatureNamesTitle => '99 имён и исламский календарь';

  @override
  String get aboutFeatureNamesBody =>
      'Асма уль-Хусна, даты хиджры и исламские праздники.';

  @override
  String get aboutFeatureReminderTitle => 'Ежедневные напоминания и серии';

  @override
  String get aboutFeatureReminderBody =>
      'Хадис каждый день и серии, помогающие быть постоянным.';

  @override
  String get prayerTracker => 'Трекер намазов';

  @override
  String get prayerTrackerSubtitle => 'Отмечайте совершённые намазы';

  @override
  String prayedToday(int count) {
    return 'Сегодня совершено: $count/5';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'Отметить $prayer как совершённый';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer ещё не наступил';
  }

  @override
  String get tapTimelineToMark => 'Нажмите на время молитвы, чтобы отметить';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer отмечен как совершённый (+10 хасанатов)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Серия: $count дня',
      many: 'Серия: $count дней',
      few: 'Серия: $count дня',
      one: 'Серия: $count день',
      zero: 'Серии пока нет',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Выполнение';

  @override
  String get totalPrayersLogged => 'Отмечено намазов';

  @override
  String get todayPrayers => 'Сегодня';

  @override
  String get fullDayStreakHint =>
      'В серию засчитываются дни, когда отмечены все пять намазов.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle => 'Сосредоточьтесь на поклонении, без рекламы.';

  @override
  String get paywallChoosePlan => 'Выберите план';

  @override
  String paywallContinue(String price) {
    return 'Продолжить · $price';
  }

  @override
  String get paywallOneTimeNote => 'Разовый платёж. Не подписка.';

  @override
  String get paywallBenefitNoAds => 'Без рекламы на всех экранах';

  @override
  String get paywallBenefitFocus =>
      'Читайте Коран и совершайте намаз без помех';

  @override
  String get paywallBenefitLifetime =>
      'Заплатите один раз и пользуйтесь всегда';

  @override
  String get paywallBenefitSupport => 'Поддержите будущие обновления Quran Pro';

  @override
  String get paywallLifetime => 'Навсегда';

  @override
  String get periodModeTitle => 'Режим месячных';

  @override
  String get periodModeOff =>
      'Приостановите учёт в дни, когда вы не совершаете намаз. Ваша серия сохранится.';

  @override
  String periodModeOn(String date) {
    return 'Включён с $date. Эти дни не прерывают вашу серию.';
  }

  @override
  String get periodExcusedDay => 'Освобождена';

  @override
  String get periodLongPressHint =>
      'Нажмите и удерживайте дату, чтобы отметить день освобождения.';

  @override
  String get fridayReminderTitle => 'Джума Мубарак';

  @override
  String get fridayReminderBody =>
      'Сегодня пятница: приготовьтесь к Джуме и прочитайте суру Аль-Кахф.';

  @override
  String get fridayReminderSetting => 'Напоминание о пятнице';

  @override
  String get fridayReminderSettingSubtitle =>
      'Джума и сура Аль-Кахф, пятница, 10:00';

  @override
  String get azkarMorning => 'Утренние азкар';

  @override
  String get azkarEvening => 'Вечерние азкар';

  @override
  String get azkarMorningReminderBody => 'Начните день с утреннего поминания.';

  @override
  String get azkarEveningReminderBody => 'Время вечернего поминания.';

  @override
  String get azkarReminderSetting => 'Напоминания об азкар';

  @override
  String get azkarReminderSettingSubtitle => 'Утром в 7:00 и вечером в 17:00';

  @override
  String get islamicRemindersChannel => 'Исламские напоминания';

  @override
  String get addHomeWidget => 'Добавить виджет на главный экран';

  @override
  String get addHomeWidgetSubtitle =>
      'Следующий намаз и отсчёт времени на виду';

  @override
  String get addHomeWidgetUnsupported =>
      'Ваш лаунчер не позволяет добавлять виджеты из приложения. Долго нажмите на главный экран, откройте «Виджеты» и выберите Quran Pro.';

  @override
  String get countdownNotification => 'Отсчёт в уведомлениях';

  @override
  String get countdownNotificationSubtitle =>
      'Показывать следующий намаз и оставшееся время в панели уведомлений';

  @override
  String get azkarTitle => 'Дуа и азкар';

  @override
  String get azkarSubtitle => 'Ежедневное поминание из Хисн аль-Муслим';

  @override
  String azkarCount(int count) {
    return 'Азкар: $count';
  }

  @override
  String azkarRepeat(int count) {
    return 'Повторить $count×';
  }

  @override
  String get azkarTapToCount => 'Нажимайте на карточку для счёта';

  @override
  String get azkarDone => 'Готово';

  @override
  String get azkarAllDone => 'Всё завершено. Да примет Аллах это от вас.';

  @override
  String get azkarReset => 'Начать заново';

  @override
  String azkarSource(String source) {
    return 'Источник: $source';
  }

  @override
  String get azkarCatMorning => 'Утро';

  @override
  String get azkarCatEvening => 'Вечер';

  @override
  String get azkarCatAfterPrayer => 'После намаза';

  @override
  String get azkarCatSleep => 'Перед сном';

  @override
  String get azkarCatWaking => 'После пробуждения';

  @override
  String get azkarCatAdhan => 'Адхан';

  @override
  String get azkarCatWudu => 'Вуду';

  @override
  String get azkarCatMosque => 'Мечеть';

  @override
  String get azkarCatHome => 'Выход из дома и вход';

  @override
  String get azkarCatFood => 'Еда';

  @override
  String get azkarCatTravel => 'Путешествие';

  @override
  String get azkarCatDistress => 'Тревога и беда';

  @override
  String get azkarCatForgiveness => 'Мольба о прощении';

  @override
  String get azkarCatPraise => 'Восхваление Аллаха';

  @override
  String get widgetPromptTitle => 'Время намаза на главном экране';

  @override
  String get widgetPromptBody =>
      'Смотрите следующий намаз и живой отсчёт, не открывая приложение.';

  @override
  String get widgetPromptAdd => 'Добавить виджет';

  @override
  String get widgetPromptLater => 'Позже';

  @override
  String get khatmTitle => 'План хатма';

  @override
  String get khatmSubtitle => 'Завершите чтение всего Корана по плану';

  @override
  String get khatmChoosePlan => 'Завершить Коран за';

  @override
  String khatmDays(int days) {
    return '$days дн.';
  }

  @override
  String get khatmStart => 'Начать план';

  @override
  String get khatmToday => 'Чтение на сегодня';

  @override
  String khatmPages(int from, int to) {
    return 'Страницы $from – $to';
  }

  @override
  String get khatmMarkDone => 'Я прочитал(а) сегодняшнюю часть';

  @override
  String get khatmTodayDone => 'Сегодняшняя часть прочитана';

  @override
  String khatmProgress(int page) {
    return '$page / 604 стр.';
  }

  @override
  String khatmDaysLeft(int days) {
    return 'Осталось дней: $days';
  }

  @override
  String get khatmCurrentPage => 'Прочитано страниц';

  @override
  String get khatmFinished => 'Вы завершили Коран! Да примет Аллах это от вас.';

  @override
  String get khatmStartAgain => 'Начать новый хатм';

  @override
  String khatmCompleted(int count) {
    return 'Завершённых хатмов: $count';
  }

  @override
  String get khatmChangePlan => 'Изменить план';

  @override
  String get qadaTitle => 'Намазы Када';

  @override
  String get qadaSubtitle => 'Учёт пропущенных намазов для восполнения';

  @override
  String qadaOwedTotal(int count) {
    return 'К восполнению намазов: $count';
  }

  @override
  String qadaMadeUp(int count) {
    return 'Восполнено: $count';
  }

  @override
  String get qadaMakeUp => 'Восполнен один';

  @override
  String get qadaEstimate => 'Добавить пропущенные дни';

  @override
  String get qadaEstimateHint =>
      'Добавляет по одному намазу каждого вида за день';

  @override
  String get qadaDaysField => 'Дни';

  @override
  String get qadaAdd => 'Добавить';

  @override
  String khatmPerDay(int pages) {
    return 'Около $pages стр. в день';
  }

  @override
  String get zakatTitle => 'Калькулятор закята';

  @override
  String get zakatSubtitle => '2,5% от сбережений сверх нисаба';

  @override
  String get zakatAssets => 'Ваше имущество';

  @override
  String get zakatCash => 'Наличные и счета в банке';

  @override
  String get zakatGoldGrams => 'Золото (граммы)';

  @override
  String get zakatSilverGrams => 'Серебро (граммы)';

  @override
  String get zakatInvestments => 'Инвестиции и товары для торговли';

  @override
  String get zakatReceivables => 'Долги, которые вам должны';

  @override
  String get zakatDebts => 'Долги к немедленной выплате';

  @override
  String get zakatPrices => 'Сегодняшние цены (за грамм)';

  @override
  String get zakatGoldPrice => 'Цена золота';

  @override
  String get zakatSilverPrice => 'Цена серебра';

  @override
  String get zakatNisabBasis => 'Нисаб рассчитан по';

  @override
  String get zakatGoldNisab => 'Золото (85 г)';

  @override
  String get zakatSilverNisab => 'Серебро (595 г)';

  @override
  String get zakatNetWealth => 'Облагаемое имущество';

  @override
  String get zakatNisab => 'Нисаб';

  @override
  String get zakatDue => 'Закят к уплате';

  @override
  String get zakatBelowNisab => 'Ниже нисаба: закят не обязателен.';

  @override
  String get zakatNeedPrice =>
      'Введите цену золота или серебра, чтобы рассчитать нисаб.';

  @override
  String get zakatDisclaimer =>
      'Закят обязателен с имущества, которым владели полный лунный год. В особых случаях спросите учёного.';

  @override
  String get ramadanTitle => 'Рамадан';

  @override
  String get ramadanSubtitle => 'Сухур, ифтар и ваши посты';

  @override
  String ramadanDaysUntil(int days) {
    return 'До Рамадана дней: $days';
  }

  @override
  String ramadanDayOf(int day) {
    return 'День $day Рамадана';
  }

  @override
  String get ramadanSuhoorEnds => 'Конец сухура';

  @override
  String get ramadanIftar => 'Ифтар';

  @override
  String get ramadanUntilIftar => 'До ифтара';

  @override
  String get ramadanUntilSuhoor => 'До конца сухура';

  @override
  String get ramadanFastLog => 'Мои посты';

  @override
  String ramadanFastCount(int count, int total) {
    return 'Дней поста: $count / $total';
  }

  @override
  String get ramadanFastHint => 'Нажмите на день, чтобы отметить пост.';

  @override
  String get ramadanSuhoorReminder => 'Напоминание о сухуре';

  @override
  String get ramadanSuhoorReminderSubtitle => 'За 45 минут до Фаджра в Рамадан';

  @override
  String get ramadanSuhoorNotificationTitle => 'Время сухура';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Фаджр в $time. Поешьте и попейте до этого времени.';
  }

  @override
  String get ramadanNeedLocation => 'Для сухура и ифтара нужно время намаза.';

  @override
  String get ramadanDuaIftar => 'Дуа на ифтаре';

  @override
  String get azkarCatIftar => 'Разговение';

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
  String get verseOfTheDay => 'Аят дня';

  @override
  String get shortcutsNow => 'Сейчас';

  @override
  String get shortcutKhatmToday => 'Чтение Корана на сегодня';

  @override
  String get shortcutStartKhatm => 'Запланировать хатм';

  @override
  String get hifzTitle => 'Заучивание';

  @override
  String get hifzSubtitle => 'Повторяйте аяты, пока они не запомнятся';

  @override
  String hifzRange(int from, int to) {
    return 'Аяты $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Повторять каждый аят';

  @override
  String get hifzRounds => 'Повторить весь диапазон';

  @override
  String get hifzEndless => 'Пока не остановлю';

  @override
  String get hifzHideText => 'Скрыть арабский текст';

  @override
  String get hifzHideTextHint => 'Нажмите на аят, чтобы проверить себя';

  @override
  String get hifzStart => 'Начать заучивание';

  @override
  String get hifzStop => 'Стоп';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Аят $ayah · $rep/$reps · круг $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Руководство по вуду и намазу';

  @override
  String get guideSubtitle => 'Шаг за шагом';

  @override
  String get guideWudu => 'Вуду';

  @override
  String get guideSalah => 'Намаз';

  @override
  String get guideNote =>
      'Соответствует распространённой суннитской практике. Некоторые детали различаются между мазхабами; следуйте тому, чему вас учили.';

  @override
  String guideStep(int n) {
    return 'Шаг $n';
  }

  @override
  String get wudu1T => 'Намерение и Бисмиллях';

  @override
  String get wudu1B =>
      'Сделайте в сердце намерение совершить вуду, затем скажите «Бисмиллях».';

  @override
  String get wudu2T => 'Омойте руки';

  @override
  String get wudu2B =>
      'Омойте обе руки до запястий три раза, в том числе между пальцами.';

  @override
  String get wudu3T => 'Прополощите рот';

  @override
  String get wudu3B => 'Наберите воды в рот, пополощите и выплюньте, три раза.';

  @override
  String get wudu4T => 'Промойте нос';

  @override
  String get wudu4B =>
      'Втяните воду в нос правой рукой и высморкайте левой, три раза.';

  @override
  String get wudu5T => 'Омойте лицо';

  @override
  String get wudu5B =>
      'Омойте всё лицо от линии волос до подбородка и от уха до уха, три раза.';

  @override
  String get wudu6T => 'Омойте руки до локтей';

  @override
  String get wudu6B =>
      'Омойте правую руку от кончиков пальцев до локтя включительно три раза, затем левую.';

  @override
  String get wudu7T => 'Оботрите голову';

  @override
  String get wudu7B =>
      'Мокрыми руками проведите по голове от лба к затылку и обратно, один раз.';

  @override
  String get wudu8T => 'Оботрите уши';

  @override
  String get wudu8B =>
      'Оботрите внутреннюю часть ушей указательными пальцами, а заднюю — большими, один раз.';

  @override
  String get wudu9T => 'Омойте ноги';

  @override
  String get wudu9B =>
      'Омойте правую ногу до щиколотки включительно три раза, в том числе между пальцами, затем левую.';

  @override
  String get wudu10T => 'Дуа после вуду';

  @override
  String get wudu10B =>
      'Произнесите свидетельство и попросите Аллаха очистить вас.';

  @override
  String get salah1T => 'Обратитесь к Кибле';

  @override
  String get salah1B =>
      'Встаньте лицом к Кибле в состоянии вуду и сделайте в сердце намерение для намаза.';

  @override
  String get salah2T => 'Вступительный такбир';

  @override
  String get salah2B =>
      'Поднимите руки и скажите «Аллаху Акбар», чтобы начать.';

  @override
  String get salah3T => 'Стояние и чтение';

  @override
  String get salah3B =>
      'Положите правую руку на левую. Прочитайте суру Аль-Фатиха, затем другую суру или несколько аятов.';

  @override
  String get salah4T => 'Поясной поклон (рукуъ)';

  @override
  String get salah4B =>
      'Скажите «Аллаху Акбар» и поклонитесь, держа спину прямо, а руки на коленях.';

  @override
  String get salah5T => 'Выпрямление после рукуъ';

  @override
  String get salah5B =>
      'Выпрямитесь, произнося первую фразу, а затем вторую, встав прямо.';

  @override
  String get salah6T => 'Земной поклон (суджуд)';

  @override
  String get salah6B =>
      'Скажите «Аллаху Акбар» и совершите земной поклон: лоб и нос, обе ладони, оба колена и пальцы ног касаются земли.';

  @override
  String get salah7T => 'Сидение между поклонами';

  @override
  String get salah7B =>
      'Скажите «Аллаху Акбар», ненадолго сядьте, затем совершите второй суджуд так же. Так завершается один ракаат.';

  @override
  String get salah8T => 'Ташаххуд';

  @override
  String get salah8B =>
      'После каждого второго ракаата сядьте и прочитайте ташаххуд.';

  @override
  String get salah9T => 'Салават Пророку';

  @override
  String get salah9B =>
      'В последнем сидении после ташаххуда произнесите салават Пророку ﷺ.';

  @override
  String get salah10T => 'Заключительный салам';

  @override
  String get salah10B =>
      'Поверните лицо вправо, затем влево, каждый раз говоря «Ас-саляму алейкум ва рахматуллах».';

  @override
  String get salahRakahs =>
      'Обязательные ракааты: Фаджр 2 · Зухр 4 · Аср 4 · Магриб 3 · Иша 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer совершён';
  }

  @override
  String get prayerDoneAccept => 'Да примет Аллах ваш намаз';

  @override
  String prayerDoneToday(int count) {
    return 'Сегодня: $count/5 намазов';
  }

  @override
  String get prayerDoneAllFive => 'Все пять намазов сегодня совершены!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count хасанат';
  }

  @override
  String get prayerDoneContinue => 'Продолжить';

  @override
  String get prayerDoneDouble => 'x2 · Смотреть рекламу';

  @override
  String get prayerDoneDoubled => 'Удвоено!';

  @override
  String get alarmStop => 'СТОП';

  @override
  String get alarmSwipeHint => 'Проведите вверх или вниз, чтобы остановить';

  @override
  String get alarmOpenApp => 'Открыть приложение';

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
  String get splashAdsNotice => 'Это действие может содержать рекламу';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'После $fajr и после $asr';
  }

  @override
  String get azkarDoneToday => 'Выполнено сегодня';

  @override
  String get skinsTitle => 'Темы';

  @override
  String get skinsSettingsSubtitle => 'Темы приложения и чётки тасбих';

  @override
  String get skinsTabApp => 'Тема приложения';

  @override
  String get skinsTabBeads => 'Чётки тасбих';

  @override
  String get skinEmerald => 'Изумруд';

  @override
  String get skinEmeraldDesc => 'Глубокий изумруд с мягким золотом';

  @override
  String get skinDesert => 'Закат в пустыне';

  @override
  String get skinDesertDesc => 'Тёплый песок, янтарный свет, дюны';

  @override
  String get skinMedina => 'Ночь в Медине';

  @override
  String get skinMedinaDesc => 'Полуночный индиго, полумесяц и звёзды';

  @override
  String get skinAndalus => 'Андалусский рубин';

  @override
  String get skinAndalusDesc =>
      'Бордовый и розовое золото под подковообразными арками';

  @override
  String get skinIsfahan => 'Плитка Исфахана';

  @override
  String get skinIsfahanDesc => 'Бирюзовая плитка с восьмиконечными звёздами';

  @override
  String get skinAmethyst => 'Аметист';

  @override
  String get skinAmethystDesc => 'Фиолетовая ночь с переплетёнными кругами';

  @override
  String get skinOnyxGold => 'Оникс и золото';

  @override
  String get skinOnyxGoldDesc =>
      'Чёрный как смоль, чистая золотая решётка и рамка';

  @override
  String get skinRamadan => 'Ночь Рамадана';

  @override
  String get skinRamadanDesc =>
      'Королевский синий, золотые фонари, купола и полумесяц';

  @override
  String get beadWood => 'Алойное дерево';

  @override
  String get beadJade => 'Зелёный нефрит';

  @override
  String get beadOnyx => 'Чёрный оникс';

  @override
  String get beadLapis => 'Лазурит';

  @override
  String get beadCarnelian => 'Красный сердолик';

  @override
  String get beadPearl => 'Жемчуг';

  @override
  String get beadAmethyst => 'Аметист';

  @override
  String get beadTurquoise => 'Бирюза';

  @override
  String get beadTigersEye => 'Тигровый глаз';

  @override
  String get beadGolden => 'Золотая филигрань';

  @override
  String get skinInUse => 'Используется';

  @override
  String get skinApply => 'Применить';

  @override
  String get skinFree => 'Бесплатно';

  @override
  String get skinLocked => 'Закрыто';

  @override
  String skinUnlockHasanat(String count) {
    return 'Наберите $count Хасанат';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Совершите $count зикров';
  }

  @override
  String get skinWatchAd => 'Посмотрите рекламу: попробуйте 3 дня';

  @override
  String get skinPremiumOnly => 'Только Premium';

  @override
  String get skinGetPremium => 'Откройте навсегда с Premium';

  @override
  String get skinAdNotReady => 'Реклама ещё не готова. Попробуйте чуть позже.';

  @override
  String skinUnlockedToast(String name) {
    return '$name открыто!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Ваши Хасанат: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Ваши зикры: $count';
  }

  @override
  String get skinChooseBeads => 'Выберите чётки';

  @override
  String skinTrialLeft(String time) {
    return 'Пробный период · осталось $time';
  }

  @override
  String skinTrialToast(String name) {
    return '$name открыто на 3 дня';
  }

  @override
  String get skinRamadanFreeHint => 'Бесплатно каждый Рамадан';

  @override
  String get skinsTabFrames => 'Рамки';

  @override
  String get frameHint => 'Рамка вокруг названия суры. Все бесплатно.';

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
  String get frameNone => 'Без рамки';

  @override
  String get frameCartouche => 'Картуш';

  @override
  String get frameClassic => 'Классическое золото';

  @override
  String get frameMihrab => 'Арка михраба';

  @override
  String get frameOttoman => 'Османский';

  @override
  String get frameStar => 'Звёздные края';

  @override
  String get frameVine => 'Виноградная лоза';

  @override
  String get frameBeads => 'Жемчужная кайма';

  @override
  String get frameRoyal => 'Королевская корона';

  @override
  String get notificationPermissionNeeded =>
      'Разрешите уведомления в настройках, чтобы получать это напоминание.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Новые темы и бусины: попробуйте все бесплатно 7 дней. Осталось $time';
  }

  @override
  String get newBadge => 'НОВОЕ';

  @override
  String get iapSuccessTitle => 'Покупка завершена';

  @override
  String iapSuccessBody(String product) {
    return '$product теперь ваш. Спасибо, что поддерживаете приложение!';
  }

  @override
  String get iapRestoredTitle => 'Покупка восстановлена';

  @override
  String iapRestoredBody(String product) {
    return '$product снова активен на этом устройстве.';
  }

  @override
  String get iapFailedTitle => 'Покупка не удалась';

  @override
  String get iapFailedBody =>
      'Средства не списаны. Проверьте подключение и способ оплаты, затем повторите попытку.';

  @override
  String get iapUnlockSkins => 'Все темы и бусины тасбиха разблокированы';

  @override
  String get iapChooseTheme => 'Выбрать тему';

  @override
  String get hifzGuide =>
      'Нажмите здесь, чтобы заучивать: повторяйте аяты и скрывайте текст, чтобы проверить себя';

  @override
  String get gotIt => 'Понятно';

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
  String get alarmVibrateOnly => 'Только вибрация для этого намаза';

  @override
  String get prayerAlertQuestion => 'Как оповещать о времени намаза?';

  @override
  String get prayerAlertAdhan => 'Азан';

  @override
  String get prayerAlertChangeLater =>
      'Это можно изменить для каждого намаза на главном экране.';

  @override
  String get inviteFriends => 'Пригласить друзей';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Получайте $points баллов в каждый день, когда приглашаете';
  }

  @override
  String get inviteSheetTitle => 'Приглашайте друзей, получайте баллы';

  @override
  String get inviteRewardYou => 'Вы — раз в день';

  @override
  String get inviteRewardFriend => 'Ваш друг — после установки';

  @override
  String get inviteDoneToday => 'Сегодня получено, возвращайтесь завтра';

  @override
  String get inviteSheetBody =>
      'Поделитесь Quran Pro, чтобы ваши друзья не пропускали намаз. Баллы открывают темы и бусины для тасбиха.';

  @override
  String get inviteShareButton => 'Поделиться ссылкой';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Ассаляму алейкум! Я пользуюсь Quran Pro для времени намазов с азаном, киблой и Кораном. Установи по моей ссылке и получи $points бесплатных баллов: $link';
  }

  @override
  String get inviteWelcomeTitle => 'Приветственный подарок от друга';

  @override
  String get pointsTaskInvite => 'Пригласить друга';

  @override
  String get appNewsSetting => 'Новости приложения';

  @override
  String get appNewsSettingSubtitle =>
      'Обновления приложения и редкие напоминания';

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
