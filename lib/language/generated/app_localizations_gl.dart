// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Galician (`gl`).
class AppLocalizationsGl extends AppLocalizations {
  AppLocalizationsGl([String locale = 'gl']) : super(locale);

  @override
  String get week => 'Semana';

  @override
  String get month => 'Mes';

  @override
  String get lifetime => 'Sempre';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Fai unha pausa no traballo e dedícalle tempo a Allah.';

  @override
  String get prayerAlarmDefaultName => 'Oración';

  @override
  String productUnavailable(Object id) {
    return 'O produto $id non está dispoñible para a compra.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'Compra de $productId realizada!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'Compra de $productId restaurada!';
  }

  @override
  String daysCount(Object count) {
    return '$count días';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'PRÓXIMA: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Distancia á Meca: $distance km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Lémbramo dentro de $minutes minutos';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'É a hora da oración de $prayerName';
  }

  @override
  String roundValue(Object round) {
    return 'Rolda: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language seleccionado';
  }

  @override
  String juzNumber(Object juz) {
    return 'Xuz $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Páxina $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Hizb $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: aleya $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count aleyas';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Ayah n.º: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current de $total Ayahs';
  }

  @override
  String get selectSurah => 'Seleccionar Surah';

  @override
  String get meccan => 'MECANA';

  @override
  String get medinan => 'MEDINESA';

  @override
  String levelNumber(Object level) {
    return 'NIVEL $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Sura Al-Baqara 2:238)';

  @override
  String get text1juz => '1 xuz';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 páxinas';

  @override
  String get text100dhikr => '100 dhikr';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 páxinas';

  @override
  String get text28cclearsky => '28°C - Ceo despexado';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 páxinas';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'Sobre';

  @override
  String get aboutQuranPro => 'Sobre Quran Pro';

  @override
  String get activity => 'Actividade';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'O anuncio estase a cargar. Téntao de novo axiña.';

  @override
  String get addCustomDhikr => 'Engade un dhikr personalizado';

  @override
  String get addCustomDhikr2 => 'Engadir dhikr personalizado';

  @override
  String get addDhikr => 'Engadir dhikr';

  @override
  String get adjustPosition => 'AXUSTAR A POSICIÓN';

  @override
  String get afternoon => 'TARDE';

  @override
  String get alMasjidAlHaram => 'Al-Masjid al-Haram';

  @override
  String get alhamdulillahiRabbilAlamin => 'Alhamdulillahi Rabbil Alamin';

  @override
  String get alignedToQibla => 'ALIÑADO COA ALQUIBLA';

  @override
  String get allPraiseIsDueToAllah => 'Todo o loubor é para Allah';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Todas as funcións premium a un prezo reducido';

  @override
  String get allInOneQuranApp => 'A app do Corán todo en un';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Allah abóndame; non hai divindade agás El';

  @override
  String get allahIsTheGreatest => 'Allah é o máis grande';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get allahummaSalliAlaMuhammad => 'Allahumma salli ala Muhammad';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Permite o acceso á localización ou toca Tentar de novo para usar o horario alternativo.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Permite as notificacións para recibir os horarios de oración e os recordatorios diarios.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Permite que a app se execute en segundo plano';

  @override
  String get app => 'Aplicación';

  @override
  String get arabic => 'Árabe';

  @override
  String get asr => 'Asr';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Auzu billahi min ash-shaytanir rajim';

  @override
  String get avg => 'Med.';

  @override
  String get ayah => 'Aleya';

  @override
  String get batteryOptimization => 'Optimización da batería';

  @override
  String get beautifulWidgets => 'Widgets elegantes';

  @override
  String get bestValue => 'MELLOR OFERTA';

  @override
  String get blackOnyx => 'Ónice negro';

  @override
  String get bookmarks => 'Marcadores';

  @override
  String get brightIvoryInterface => 'Interface marfil luminosa';

  @override
  String get calculatingDistance => 'Calculando a distancia...';

  @override
  String get calibrateYourDirection => 'Calibra a túa dirección';

  @override
  String get cancel => 'Cancelar';

  @override
  String get change => 'Cambiar';

  @override
  String get changeTasbihMode => 'Queres cambiar o modo de tasbih?';

  @override
  String get chooseDhikr => 'Escolle un dhikr';

  @override
  String get chooseDisplayLanguage => 'Escolle o idioma da interface';

  @override
  String get chooseTheme => 'Escoller tema';

  @override
  String get chooseYourPreferredLanguage => 'Escolle o teu idioma preferido';

  @override
  String get clickOrSwipeToCount => 'Toca ou desliza para contar';

  @override
  String get close => 'Pechar';

  @override
  String get closeCustomGoal => 'Pechar o obxectivo personalizado';

  @override
  String get completeAtLeast33Dhikr => 'Completa polo menos 33 dhikr';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Conecta o teu corazón co sagrado Corán.';

  @override
  String get continueReading => 'Continuar a lectura';

  @override
  String get countsPerRound => 'Repeticións por rolda';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Crea a túa colección con xoias espirituais feitas con mestría.';

  @override
  String get current => 'ACTUAL';

  @override
  String get current2 => 'Actual';

  @override
  String get currentLocationToMecca => 'Da localización actual á Meca';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'O progreso actual reiniciarase para o novo modo.';

  @override
  String get currentStreak => 'Racha actual';

  @override
  String get custom => 'Personalizado';

  @override
  String get customDhikr => 'Dhikr personalizado';

  @override
  String get customGoal => 'Obxectivo personalizado';

  @override
  String get customPrayerSounds => 'Sons de oración personalizados';

  @override
  String get dailyGoal => 'Obxectivo diario';

  @override
  String get dailyQuests => 'Retos diarios';

  @override
  String get dailyQuranReminder => 'Recordatorio diario do Corán';

  @override
  String get dailyReminders => 'Recordatorios diarios';

  @override
  String get dailyTasbih => 'Tasbih diario';

  @override
  String get dark => 'Escuro';

  @override
  String get dawn => 'AMENCER';

  @override
  String get debug => 'Depuración';

  @override
  String get dhikr => 'Dhikr';

  @override
  String get dhikrActivity => 'Actividade de dhikr';

  @override
  String get dhuAlHijjah => 'Dhu Al-Hijjah';

  @override
  String get dhuAlQadah => 'Dhu Al-Qadah';

  @override
  String get dhuhr => 'Dhuhr';

  @override
  String get direction => 'DIRECCIÓN';

  @override
  String get disableBatteryOptimization =>
      'Desactivar a optimización da batería';

  @override
  String get disableOptimization => 'DESACTIVAR A OPTIMIZACIÓN';

  @override
  String get distance => 'DISTANCIA';

  @override
  String get e => 'L';

  @override
  String get eGHasbunallah => 'p. ex. HasbunAllah';

  @override
  String get east => 'Leste';

  @override
  String get enableAutoStart => 'Activar o inicio automático';

  @override
  String get enableNotifications => 'Activar as notificacións';

  @override
  String get notificationsEnabled => 'Notificacións activadas';

  @override
  String get enableReminders => 'Activar os recordatorios';

  @override
  String get english => 'Inglés';

  @override
  String get enterYourName => 'Escribe o teu nome';

  @override
  String get equipped => 'EQUIPADO';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Todo o que precisas para vivir mellor o Corán.';

  @override
  String get fajr => 'Fajr';

  @override
  String get feedback => 'Comentarios';

  @override
  String get first => 'Primeiro';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'Para obter os resultados máis precisos, mantén o móbil plano e lonxe de obxectos magnéticos.';

  @override
  String get free => 'Gratis';

  @override
  String get fullBundle => 'Paquete completo';

  @override
  String get getAnAdFreeExperienceForever =>
      'Goza da app sen anuncios para sempre';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Recibe recordatorios para ler e manter a constancia.';

  @override
  String get getStarted => 'Comezar';

  @override
  String get gloryAndPraiseBeToAllah => 'Gloria e loubor a Allah';

  @override
  String get gloryBeToAllah => 'Gloria a Allah';

  @override
  String get gloryBeToAllahTheMagnificent => 'Gloria a Allah, o Magnífico';

  @override
  String get goToHome => 'Ir ao inicio';

  @override
  String get goldenEngraved => 'Gravado dourado';

  @override
  String get greenJade => 'Xade verde';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Hanoi, Vietnam';

  @override
  String get haptic => 'Vibración';

  @override
  String get hasanatHub => 'Centro de hasanat';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Hasbiyallahu la ilaha illa Huwa';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Inicio';

  @override
  String get howYourDataIsHandled => 'Como tratamos os teus datos';

  @override
  String get iSeekForgivenessFromAllah => 'Pido perdón a Allah';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Refúxiome en Allah do Satanás maldito';

  @override
  String get immediateAlerts => 'Avisos inmediatos';

  @override
  String get inTheNameOfAllah => 'No nome de Allah';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Certamente, pertencemos a Allah e a El regresamos';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'Inna lillahi wa inna ilayhi rajiun';

  @override
  String get isha => 'Isha';

  @override
  String get jumadaAlAwwal => 'Jumada Al-Awwal';

  @override
  String get jumadaAlThani => 'Jumada Al-Thani';

  @override
  String get juz => 'XUZ';

  @override
  String get juz2 => 'Xuz';

  @override
  String get keepAdhanAlarmsReliable => 'Mantén fiables as alarmas do adhan';

  @override
  String get keepItUpYouReDoingGreat => 'Segue así! Estalo facendo moi ben.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Mantén fiables as chamadas á oración mesmo coa app pechada.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'La hawla wa la quwwata illa billah';

  @override
  String get laIlahaIllallah => 'La ilaha illallah';

  @override
  String get language => 'Idioma';

  @override
  String get lapisLazuli => 'Lapislázuli';

  @override
  String get last7Days => 'Últimos 7 días';

  @override
  String get later => 'MÁIS TARDE';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Comecemos a túa fermosa viaxe co Corán.';

  @override
  String get letSPersonalizeYourExperience =>
      'Personalicemos\na túa experiencia';

  @override
  String get light => 'Claro';

  @override
  String get lightMode => 'Modo claro';

  @override
  String get listenToOrReadAnyAyahToday => 'Escoita ou le calquera aleya hoxe';

  @override
  String get locating => 'Localizando...';

  @override
  String get location => 'Localización';

  @override
  String get locationPermissionsAreDenied =>
      'Denegáronse os permisos de localización';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Os permisos de localización están denegados permanentemente.';

  @override
  String get locationServicesAreDisabled =>
      'Os servizos de localización están desactivados.';

  @override
  String get longestStreak => 'Racha máis longa';

  @override
  String get maghrib => 'Magrib';

  @override
  String get maybeLater => 'Quizais máis tarde';

  @override
  String get meccaSaudiArabia => 'A Meca, Arabia Saudita';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy =>
      'Señor meu, perdoa e ten misericordia';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Señor meu, necesito calquera ben que fagas descender sobre min';

  @override
  String get myLordIncreaseMeInKnowledge =>
      'Señor meu, aumenta o meu coñecemento';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'Señor meu, faino doado e non o fagas difícil';

  @override
  String get n => 'N';

  @override
  String get nameOptional => 'Nome (opcional)';

  @override
  String get next => 'Seguinte';

  @override
  String get nextDhikr => 'Dhikr seguinte';

  @override
  String get nextPrayer => 'PRÓXIMA ORACIÓN';

  @override
  String get night => 'NOITE';

  @override
  String get nightEmeraldInterface => 'Interface esmeralda nocturna';

  @override
  String get noBookmarksYet => 'Aínda non hai marcadores';

  @override
  String get noon => 'MEDIODÍA';

  @override
  String get north => 'Norte';

  @override
  String get northeast => 'Nordeste';

  @override
  String get northwest => 'Noroeste';

  @override
  String get notificationsAlarm => 'Notificacións e alarma';

  @override
  String get notificationsForPrayerTimes =>
      'Notificacións dos horarios de oración';

  @override
  String get oAllahSendBlessingsUponMuhammad => 'Oh Allah, bendice a Muhammad';

  @override
  String get oEverLivingOSustainer => 'Oh Vivente, oh Sustentador';

  @override
  String get openAutoStart => 'ABRIR O INICIO AUTOMÁTICO';

  @override
  String get optimizeAdhanPerformance => 'Optimizar o rendemento do adhan';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Señor noso, concédenos o ben neste mundo';

  @override
  String get page => 'PÁXINA';

  @override
  String get pearl => 'Perla';

  @override
  String get personalizeYourAdhanNotifications =>
      'Personaliza as notificacións do adhan';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Loado sexa Allah, Señor dos mundos';

  @override
  String get prayerAlarms => 'Alarmas de oración';

  @override
  String get prayerSchedule => 'Horario de oracións';

  @override
  String get prayerTimeNotifications => 'Notificacións dos horarios de oración';

  @override
  String get prayerTimesAreLoading => 'Estanse a cargar os horarios de oración';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Horarios de oración, alquibla, lectura do Corán e tasbih nun só compañeiro diario.';

  @override
  String get prayerQuranQibla => 'ORACIÓN • CORÁN • ALQUIBLA';

  @override
  String get premiumThemes => 'Temas premium';

  @override
  String get preparingYourSpiritualJourney =>
      'Preparando a túa viaxe espiritual...';

  @override
  String get previousDhikr => 'Dhikr anterior';

  @override
  String get privacyChoices => 'Opcións de privacidade';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get qibla => 'Alquibla';

  @override
  String get qiblaFinder => 'Buscador da alquibla';

  @override
  String get qiblaMap => 'Mapa da Qibla';

  @override
  String get quran => 'Corán';

  @override
  String get quranPlayback => 'Reprodución do Corán';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro reúne os horarios de oración, a alquibla, a lectura do Corán e o tasbih nun sinxelo compañeiro diario.';

  @override
  String get quranProPreferences => 'Preferencias de Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro garda as preferencias de inicio e de progreso localmente neste dispositivo. Pódense usar analíticas para mellorar a estabilidade e a calidade.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro garda o teu progreso de tasbih localmente neste dispositivo. Pódense usar analíticas para mellorar a estabilidade da app e a calidade do produto.';

  @override
  String get quranRecitation => 'Recitación do Corán';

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
  String get rabiAlAwwal => 'Rabi Al-Awwal';

  @override
  String get rabiAlThani => 'Rabi Al-Thani';

  @override
  String get rateApp => 'Valorar a app';

  @override
  String get rateQuranPro => 'Valorar Quran Pro';

  @override
  String get readListen => 'Ler e escoitar';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Le o Corán con fermosas recitacións.';

  @override
  String get recent => 'Recentes';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Recomendado para Xiaomi, Oppo, Vivo e Huawei';

  @override
  String get redCarnelian => 'Cornalina vermella';

  @override
  String get remindMeAt => 'Lémbramo ás';

  @override
  String get removeAds => 'Quitar os anuncios';

  @override
  String get requestingLocationPermission =>
      'Solicitando o permiso de localización...';

  @override
  String get reset => 'Reiniciar';

  @override
  String get retry => 'Tentar de novo';

  @override
  String get returnToCompass => 'Volver á brúxula';

  @override
  String get s => 'S';

  @override
  String get save => 'Gardar';

  @override
  String get saveGoal => 'Gardar o obxectivo';

  @override
  String get searchSurahNumberArabic => 'Buscar sura, número, árabe...';

  @override
  String get searchSurah => 'Buscar sura...';

  @override
  String get selectLanguage => 'Seleccionar idioma';

  @override
  String get selectTheThemeYouLike => 'Selecciona o tema que che guste';

  @override
  String get selectYourBead => 'Escolle a túa conta de tasbih';

  @override
  String get shop => 'Tenda';

  @override
  String get shopCustomization => 'Tenda e personalización';

  @override
  String get sound => 'Son';

  @override
  String get south => 'Sur';

  @override
  String get southeast => 'Sueste';

  @override
  String get southwest => 'Suroeste';

  @override
  String get specialOccasionsAndMore => 'Ocasións especiais e moito máis';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'A valoración na tenda activarase cando a ficha de produción estea lista.';

  @override
  String get subhanallahiWaBihamdihi => 'SubhanAllahi wa bihamdihi';

  @override
  String get subhanallahilAzim => 'SubhanAllahil Azim';

  @override
  String get sunset => 'SOLPOR';

  @override
  String get supportQuranProOnTheStore => 'Apoia Quran Pro na tenda';

  @override
  String get surah => 'Sura';

  @override
  String get tasbih => 'Tasbih';

  @override
  String get tasbihSettings => 'Axustes do tasbih';

  @override
  String get tellUsWhatToImprove => 'Dinos que podemos mellorar';

  @override
  String get termsOfUse => 'Condicións de uso';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Grazas por usar Quran Pro. A valoración na tenda activarase cando a ficha da tenda de produción estea lista.';

  @override
  String get thereIsNoDeityExceptAllah => 'Non hai divindade agás Allah';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Non hai poder nin forza agás por Allah';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Isto axúdanos a personalizar os recordatorios e a seguir o teu progreso.';

  @override
  String get tigerSEye => 'Ollo de tigre';

  @override
  String get today => 'Hoxe';

  @override
  String get total => 'Total';

  @override
  String get totalHasanat => 'HASANAT TOTAIS';

  @override
  String get trackProgress => 'Seguir o progreso';

  @override
  String get trackYourReadingAndAchievements =>
      'Fai o seguimento da túa lectura e dos teus logros.';

  @override
  String get tryAgain => 'Téntao de novo';

  @override
  String get undo => 'Desfacer';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Desbloquea todos os temas e personalizacións da app';

  @override
  String get usageGuidelines => 'Normas de uso';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Usa Quran Pro con respecto para a adoración persoal, a aprendizaxe e as rutinas islámicas diarias.';

  @override
  String get viewAll => 'Ver todo';

  @override
  String get w => 'O';

  @override
  String get welcome => 'Benvido/a';

  @override
  String get west => 'Oeste';

  @override
  String get yaHayyuYaQayyum => 'Ya Hayyu Ya Qayyum';

  @override
  String get youReAllSet => 'Xa está todo listo!';

  @override
  String get yourProgress => 'O teu progreso';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get amethyst => 'Amatista';

  @override
  String get indonesian => 'Indonesio';

  @override
  String get turkish => 'Turco';

  @override
  String get vietnamese => 'Vietnamita';

  @override
  String get turquoise => 'Turquesa';

  @override
  String get wood => 'Madeira';

  @override
  String get left => 'restante';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Mantente inspirado na túa pantalla de inicio.';

  @override
  String get settings => 'Axustes';

  @override
  String get rounds => 'Roldas';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Recordatorios de oración e alarma a pantalla completa';

  @override
  String get holyMessage => 'Recordatorio diario';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'Todos os axustes da app nun só lugar';

  @override
  String get aboutQuranProDescription =>
      'Horarios de oración, Qibla, lectura do Quran e Tasbih nun só compañeiro diario.';

  @override
  String get feedbackDescription =>
      'Envía os teus comentarios a support@quranpro.app. As túas suxestións axudan a mellorar Oración, Quran, Qibla e Tasbih.';

  @override
  String get stopAudio => 'Deter o audio';

  @override
  String get previousAyah => 'Ayah anterior';

  @override
  String get nextAyah => 'Ayah seguinte';

  @override
  String get reminderRing => 'Son activado';

  @override
  String get reminderVibrate => 'Só vibración';

  @override
  String get reminderSilent => 'Desactivado';

  @override
  String get darkMode => 'Modo escuro';

  @override
  String get unlimited => 'Ilimitado';

  @override
  String get skip => 'Omitir';

  @override
  String get productUnavailableFriendly =>
      'Este elemento non está dispoñible agora mesmo. Téntao de novo máis tarde.';

  @override
  String get restorePurchases => 'Restaurar compras';

  @override
  String get calibratingCompass =>
      'Calibrando… move o teu teléfono formando un 8';

  @override
  String get estimatedLocation => 'Localización estimada';

  @override
  String get exploreMore => 'Explorar';

  @override
  String get dailyToolkit => 'Ferramentas islámicas diarias';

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
  String get namesOfAllah => 'Os 99 nomes de Allah';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Buscar nomes ou significados';

  @override
  String get noNamesFound => 'Non se atoparon nomes';

  @override
  String get islamicCalendar => 'Calendario islámico';

  @override
  String get hijriCalendarSubtitle => 'Datas Hijri e eventos islámicos';

  @override
  String get upcomingIslamicEvents => 'Próximos eventos';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En $count días',
      one: 'Mañá',
      zero: 'Hoxe',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Ano Novo islámico';

  @override
  String get eventAshura => 'Día de Ashura';

  @override
  String get eventMawlid => 'Mawlid an-Nabi';

  @override
  String get eventIsraMiraj => 'Isra e Mi\'raj';

  @override
  String get eventMidShaban => 'Mediados de Sha\'ban';

  @override
  String get eventRamadanStart => 'Comezo do Ramadan';

  @override
  String get eventLaylatAlQadr => 'Laylat al-Qadr';

  @override
  String get eventEidAlFitr => 'Eid al-Fitr';

  @override
  String get eventArafah => 'Día de Arafah';

  @override
  String get eventEidAlAdha => 'Eid al-Adha';

  @override
  String get hijriDateNote =>
      'As datas Hijri calcúlanse (Umm al-Qura) e poden diferir nun día da observación lunar local.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'Os mellores de vós son os que teñen mellores maneiras e mellor carácter. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'Allah non mira o voso aspecto nin os vosos bens, senón que mira os vosos corazóns e as vosas obras. (Muslim)';

  @override
  String get holyMessageText3 =>
      'As obras máis amadas por Allah son as máis constantes, aínda que sexan pequenas. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'A amabilidade é un sinal de fe, e quen non é amable non ten fe. (Muslim)';

  @override
  String get holyMessageText5 =>
      'Di unha boa palabra ou garda silencio. (Bukhari)';

  @override
  String get aboutTagline =>
      'O teu compañeiro diario para a oración, o Quran e o recordo de Allah.';

  @override
  String get aboutFeaturesTitle => 'Que hai dentro';

  @override
  String get aboutFeaturePrayerTitle => 'Horarios de oración e Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Horarios precisos para a túa localización, con alarmas Adhan a pantalla completa.';

  @override
  String get aboutFeatureQiblaTitle => 'Dirección da Qibla';

  @override
  String get aboutFeatureQiblaBody =>
      'Unha bóla que apunta á Kaaba esteas onde esteas.';

  @override
  String get aboutFeatureQuranTitle => 'Le o Quran';

  @override
  String get aboutFeatureQuranBody =>
      'As 114 surahs, con marcadores para continuar onde o deixaches.';

  @override
  String get aboutFeatureTasbihTitle => 'Tasbih dixital';

  @override
  String get aboutFeatureTasbihBody => 'Conta o teu dhikr cun só toque.';

  @override
  String get aboutFeatureNamesTitle => '99 Nomes e calendario islámico';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, datas Hijri e festividades islámicas.';

  @override
  String get aboutFeatureReminderTitle => 'Recordatorios diarios e rachas';

  @override
  String get aboutFeatureReminderBody =>
      'Un hadith cada día e rachas que che axudan a ser constante.';

  @override
  String get prayerTracker => 'Seguimento de oracións';

  @override
  String get prayerTrackerSubtitle => 'Marca as oracións unha vez feitas';

  @override
  String prayedToday(int count) {
    return '$count/5 oracións feitas hoxe';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'Marcar $prayer como rezada';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer aínda non comezou';
  }

  @override
  String get tapTimelineToMark => 'Toca unha hora de oración para marcala';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer marcada como rezada (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Racha de $count días',
      one: 'Racha de 1 día',
      zero: 'Aínda sen racha',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Cumprimento';

  @override
  String get totalPrayersLogged => 'Oracións rexistradas';

  @override
  String get todayPrayers => 'Hoxe';

  @override
  String get fullDayStreakHint =>
      'Unha racha conta os días con as cinco oracións marcadas.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Concéntrate plenamente na túa adoración, sen anuncios polo medio.';

  @override
  String get paywallChoosePlan => 'Escolle o teu plan';

  @override
  String paywallContinue(String price) {
    return 'Continuar · $price';
  }

  @override
  String get paywallOneTimeNote => 'Pago único. Non é unha subscrición.';

  @override
  String get paywallBenefitNoAds => 'Sen anuncios en ningunha pantalla';

  @override
  String get paywallBenefitFocus => 'Le o Quran e reza sen interrupcións';

  @override
  String get paywallBenefitLifetime => 'Paga unha vez, consérvao para sempre';

  @override
  String get paywallBenefitSupport =>
      'Apoia as futuras actualizacións de Quran Pro';

  @override
  String get paywallLifetime => 'De por vida';

  @override
  String get periodModeTitle => 'Modo menstrual';

  @override
  String get periodModeOff =>
      'Pausa o seguimento nos días nos que non rezas. A túa racha consérvase.';

  @override
  String periodModeOn(String date) {
    return 'Activado desde o $date. Estes días non rompen a túa racha.';
  }

  @override
  String get periodExcusedDay => 'Dispensado';

  @override
  String get periodLongPressHint =>
      'Mantén premida unha data para marcala como día de dispensa.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'É venres: prepárate para Jumu\'ah e le Surah Al-Kahf.';

  @override
  String get fridayReminderSetting => 'Recordatorio do venres';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah e Surah Al-Kahf, venres ás 10:00';

  @override
  String get azkarMorning => 'Azkar da mañá';

  @override
  String get azkarEvening => 'Azkar da tarde';

  @override
  String get azkarMorningReminderBody => 'Comeza o día co recordo da mañá.';

  @override
  String get azkarEveningReminderBody => 'Hora do recordo da tarde.';

  @override
  String get azkarReminderSetting => 'Recordatorios de Azkar';

  @override
  String get azkarReminderSettingSubtitle => 'Mañá 7:00 e tarde 17:00';

  @override
  String get islamicRemindersChannel => 'Recordatorios islámicos';

  @override
  String get addHomeWidget => 'Engadir widget á pantalla de inicio';

  @override
  String get addHomeWidgetSubtitle =>
      'Próxima oración e conta atrás dunha ollada';

  @override
  String get addHomeWidgetUnsupported =>
      'O teu launcher non pode engadir widgets desde a app. Mantén premida a pantalla de inicio, abre Widgets e escolle Quran Pro.';

  @override
  String get countdownNotification => 'Conta atrás nas notificacións';

  @override
  String get countdownNotificationSubtitle =>
      'Mantén a próxima oración e o tempo restante na barra de notificacións';

  @override
  String get azkarTitle => 'Duas e Azkar';

  @override
  String get azkarSubtitle => 'Recordo diario de Hisn al-Muslim';

  @override
  String azkarCount(int count) {
    return '$count azkar';
  }

  @override
  String azkarRepeat(int count) {
    return 'Repetir $count×';
  }

  @override
  String get azkarTapToCount => 'Toca a tarxeta para contar';

  @override
  String get azkarDone => 'Feito';

  @override
  String get azkarAllDone => 'Todo feito. Que Allah o acepte de ti.';

  @override
  String get azkarReset => 'Comezar de novo';

  @override
  String azkarSource(String source) {
    return 'Fonte: $source';
  }

  @override
  String get azkarCatMorning => 'Mañá';

  @override
  String get azkarCatEvening => 'Tarde';

  @override
  String get azkarCatAfterPrayer => 'Despois da oración';

  @override
  String get azkarCatSleep => 'Antes de durmir';

  @override
  String get azkarCatWaking => 'Ao espertar';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Mezquita';

  @override
  String get azkarCatHome => 'Saír e entrar na casa';

  @override
  String get azkarCatFood => 'Comer';

  @override
  String get azkarCatTravel => 'Viaxe';

  @override
  String get azkarCatDistress => 'Ansiedade e angustia';

  @override
  String get azkarCatForgiveness => 'Pedir perdón';

  @override
  String get azkarCatPraise => 'Glorificar a Allah';

  @override
  String get widgetPromptTitle =>
      'Horarios de oración na túa pantalla de inicio';

  @override
  String get widgetPromptBody =>
      'Ve a próxima oración e unha conta atrás en directo sen abrir a app.';

  @override
  String get widgetPromptAdd => 'Engadir widget';

  @override
  String get widgetPromptLater => 'Quizais máis tarde';

  @override
  String get khatmTitle => 'Planificador de Khatm';

  @override
  String get khatmSubtitle => 'Remata todo o Quran segundo o previsto';

  @override
  String get khatmChoosePlan => 'Rematar o Quran en';

  @override
  String khatmDays(int days) {
    return '$days días';
  }

  @override
  String get khatmStart => 'Iniciar plan';

  @override
  String get khatmToday => 'Lectura de hoxe';

  @override
  String khatmPages(int from, int to) {
    return 'Páxinas $from – $to';
  }

  @override
  String get khatmMarkDone => 'Lin a porción de hoxe';

  @override
  String get khatmTodayDone => 'A porción de hoxe está feita';

  @override
  String khatmProgress(int page) {
    return '$page / 604 páxinas';
  }

  @override
  String khatmDaysLeft(int days) {
    return 'Quedan $days días';
  }

  @override
  String get khatmCurrentPage => 'Páxinas lidas';

  @override
  String get khatmFinished => 'Remataches o Quran! Que Allah o acepte.';

  @override
  String get khatmStartAgain => 'Comezar un novo Khatm';

  @override
  String khatmCompleted(int count) {
    return 'Khatms completados: $count';
  }

  @override
  String get khatmChangePlan => 'Cambiar de plan';

  @override
  String get qadaTitle => 'Oracións Qada';

  @override
  String get qadaSubtitle => 'Rexistra as oracións perdidas para recuperalas';

  @override
  String qadaOwedTotal(int count) {
    return '$count oracións por recuperar';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count recuperadas';
  }

  @override
  String get qadaMakeUp => 'Recuperei unha';

  @override
  String get qadaEstimate => 'Engadir días perdidos';

  @override
  String get qadaEstimateHint => 'Engade unha de cada oración por día';

  @override
  String get qadaDaysField => 'Días';

  @override
  String get qadaAdd => 'Engadir';

  @override
  String khatmPerDay(int pages) {
    return 'Preto de $pages páxinas ao día';
  }

  @override
  String get zakatTitle => 'Calculadora de Zakat';

  @override
  String get zakatSubtitle => '2,5 % dos aforros por riba do nisab';

  @override
  String get zakatAssets => 'O que posúes';

  @override
  String get zakatCash => 'Efectivo e saldos bancarios';

  @override
  String get zakatGoldGrams => 'Ouro (gramos)';

  @override
  String get zakatSilverGrams => 'Prata (gramos)';

  @override
  String get zakatInvestments => 'Investimentos e mercadorías';

  @override
  String get zakatReceivables => 'Diñeiro que che deben';

  @override
  String get zakatDebts => 'Débedas vencidas';

  @override
  String get zakatPrices => 'Prezos de hoxe (por gramo)';

  @override
  String get zakatGoldPrice => 'Prezo do ouro';

  @override
  String get zakatSilverPrice => 'Prezo da prata';

  @override
  String get zakatNisabBasis => 'Nisab baseado en';

  @override
  String get zakatGoldNisab => 'Ouro (85 g)';

  @override
  String get zakatSilverNisab => 'Prata (595 g)';

  @override
  String get zakatNetWealth => 'Riqueza suxeita a Zakat';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Zakat debida';

  @override
  String get zakatBelowNisab => 'Por debaixo do nisab: non se debe Zakat.';

  @override
  String get zakatNeedPrice =>
      'Introduce o prezo do ouro ou da prata para calcular o nisab.';

  @override
  String get zakatDisclaimer =>
      'A Zakat é debida sobre a riqueza mantida durante un ano lunar completo. Para casos especiais, consulta a un erudito.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar e os teus xaxúns';

  @override
  String ramadanDaysUntil(int days) {
    return '$days días para o Ramadan';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Día $day do Ramadan';
  }

  @override
  String get ramadanSuhoorEnds => 'Fin do Suhoor';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Ata o Iftar';

  @override
  String get ramadanUntilSuhoor => 'Ata o fin do Suhoor';

  @override
  String get ramadanFastLog => 'Os meus xaxúns';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total días de xaxún';
  }

  @override
  String get ramadanFastHint => 'Toca un día para marcalo como xaxunado.';

  @override
  String get ramadanSuhoorReminder => 'Recordatorio do Suhoor';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      '45 minutos antes de Fajr, durante o Ramadan';

  @override
  String get ramadanSuhoorNotificationTitle => 'Hora do Suhoor';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr é ás $time. Come e bebe antes.';
  }

  @override
  String get ramadanNeedLocation =>
      'Necesítanse os horarios de oración para o Suhoor e o Iftar.';

  @override
  String get ramadanDuaIftar => 'Dua do Iftar';

  @override
  String get azkarCatIftar => 'Romper o xaxún';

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
  String get verseOfTheDay => 'Ayah do día';

  @override
  String get shortcutsNow => 'Por agora';

  @override
  String get shortcutKhatmToday => 'Lectura do Quran de hoxe';

  @override
  String get shortcutStartKhatm => 'Planificar un Khatm';

  @override
  String get hifzTitle => 'Memorizar';

  @override
  String get hifzSubtitle => 'Repite as ayahs ata que che queden';

  @override
  String hifzRange(int from, int to) {
    return 'Ayahs $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Repetir cada ayah';

  @override
  String get hifzRounds => 'Repetir todo o rango';

  @override
  String get hifzEndless => 'Ata que pare';

  @override
  String get hifzHideText => 'Ocultar o texto árabe';

  @override
  String get hifzHideTextHint => 'Toca unha ayah para comprobarte';

  @override
  String get hifzStart => 'Comezar a memorizar';

  @override
  String get hifzStop => 'Parar';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Ayah $ayah · $rep/$reps · rolda $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Guía de Wudu e Salah';

  @override
  String get guideSubtitle => 'Paso a paso';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'Segue a práctica sunita habitual. Algúns detalles difiren entre escolas; segue o que che ensinaron.';

  @override
  String guideStep(int n) {
    return 'Paso $n';
  }

  @override
  String get wudu1T => 'Intención e Bismillah';

  @override
  String get wudu1B =>
      'Fai no teu corazón a intención de realizar o wudu e logo di Bismillah.';

  @override
  String get wudu2T => 'Lavar as mans';

  @override
  String get wudu2B =>
      'Lava as dúas mans ata os pulsos tres veces, tamén entre os dedos.';

  @override
  String get wudu3T => 'Enxaguar a boca';

  @override
  String get wudu3B => 'Toma auga na boca, axítaa e cúspea, tres veces.';

  @override
  String get wudu4T => 'Enxaguar o nariz';

  @override
  String get wudu4B =>
      'Aspira auga polo nariz coa man dereita e expúlsaa coa esquerda, tres veces.';

  @override
  String get wudu5T => 'Lavar a cara';

  @override
  String get wudu5B =>
      'Lava toda a cara, desde a liña do cabelo ata o queixo e de orella a orella, tres veces.';

  @override
  String get wudu6T => 'Lavar os brazos';

  @override
  String get wudu6B =>
      'Lava o brazo dereito desde as puntas dos dedos ata o cóbado incluído tres veces, e logo o esquerdo.';

  @override
  String get wudu7T => 'Pasar a man pola cabeza';

  @override
  String get wudu7B =>
      'Coas mans húmidas, pasa as mans pola cabeza de diante cara atrás e de volta, unha vez.';

  @override
  String get wudu8T => 'Pasar a man polas orellas';

  @override
  String get wudu8B =>
      'Pasa os dedos índices polo interior das orellas e os polgares polo detrás, unha vez.';

  @override
  String get wudu9T => 'Lavar os pés';

  @override
  String get wudu9B =>
      'Lava o pé dereito ata o nocello incluído tres veces, tamén entre os dedos, e logo o esquerdo.';

  @override
  String get wudu10T => 'Dua despois do wudu';

  @override
  String get wudu10B => 'Dá testemuño e pídelle a Allah que te purifique.';

  @override
  String get salah1T => 'Mirar cara á Qibla';

  @override
  String get salah1B =>
      'Ponte de pé cara á Qibla con wudu e fai no teu corazón a intención da oración.';

  @override
  String get salah2T => 'Takbir de apertura';

  @override
  String get salah2B => 'Levanta as mans e di Allahu Akbar para comezar.';

  @override
  String get salah3T => 'De pé e recitación';

  @override
  String get salah3B =>
      'Pon a man dereita sobre a esquerda. Recita Surah Al-Fatiha, e logo outra surah ou algunhas ayahs.';

  @override
  String get salah4T => 'Inclinación (rukoo)';

  @override
  String get salah4B =>
      'Di Allahu Akbar e inclínate coas costas rectas e as mans nos xeonllos.';

  @override
  String get salah5T => 'Erguerse do rukoo';

  @override
  String get salah5B =>
      'Érguete dicindo a primeira frase e logo a segunda xa de pé.';

  @override
  String get salah6T => 'Prosternación (sujood)';

  @override
  String get salah6B =>
      'Di Allahu Akbar e prostérnate sobre a fronte e o nariz, as dúas palmas, os dous xeonllos e os dedos dos pés.';

  @override
  String get salah7T => 'Sentar entre as prosternacións';

  @override
  String get salah7B =>
      'Di Allahu Akbar, senta un momento e fai un segundo sujood do mesmo modo. Isto completa unha rak\'ah.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B =>
      'Despois de cada segunda rak\'ah, senta e recita o tashahhud.';

  @override
  String get salah9T => 'Bendicións sobre o Profeta';

  @override
  String get salah9B =>
      'Na última sentada, despois do tashahhud, envía bendicións sobre o Profeta ﷺ.';

  @override
  String get salah10T => 'Salam final';

  @override
  String get salah10B =>
      'Xira a cara á dereita e logo á esquerda, dicindo As-salamu alaykum wa rahmatullah cada vez.';

  @override
  String get salahRakahs =>
      'Rak\'ahs obrigatorias: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer completada';
  }

  @override
  String get prayerDoneAccept => 'Que Alá acepte a túa oración';

  @override
  String prayerDoneToday(int count) {
    return 'Hoxe: $count/5 oracións';
  }

  @override
  String get prayerDoneAllFive => 'As cinco oracións de hoxe completadas!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count hasanat';
  }

  @override
  String get prayerDoneContinue => 'Continuar';

  @override
  String get prayerDoneDouble => 'x2 · Ver un anuncio';

  @override
  String get prayerDoneDoubled => 'Duplicado!';

  @override
  String get alarmStop => 'DETER';

  @override
  String get alarmSwipeHint => 'Pasa o dedo cara arriba ou abaixo para deter';

  @override
  String get alarmOpenApp => 'Abrir a app';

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
  String get splashAdsNotice => 'Esta acción pode conter anuncios';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'Despois de $fajr e despois de $asr';
  }

  @override
  String get azkarDoneToday => 'Feito hoxe';

  @override
  String get skinsTitle => 'Temas';

  @override
  String get skinsSettingsSubtitle => 'Temas da app e contas de tasbih';

  @override
  String get skinsTabApp => 'Tema da app';

  @override
  String get skinsTabBeads => 'Contas de tasbih';

  @override
  String get skinEmerald => 'Esmeralda';

  @override
  String get skinEmeraldDesc => 'Esmeralda profundo con ouro suave';

  @override
  String get skinDesert => 'Solpor do deserto';

  @override
  String get skinDesertDesc => 'Area cálida, luz ámbar, dunas';

  @override
  String get skinMedina => 'Noite de Medina';

  @override
  String get skinMedinaDesc => 'Índigo de medianoite, crecente e estrelas';

  @override
  String get skinAndalus => 'Rubí de Al-Andalus';

  @override
  String get skinAndalusDesc => 'Burdeos e ouro rosa baixo arcos de ferradura';

  @override
  String get skinIsfahan => 'Azulexos de Isfahán';

  @override
  String get skinIsfahanDesc => 'Azulexos turquesa con estrelas de oito puntas';

  @override
  String get skinAmethyst => 'Ametista';

  @override
  String get skinAmethystDesc => 'Noite violeta con círculos entrelazados';

  @override
  String get skinOnyxGold => 'Ónix e ouro';

  @override
  String get skinOnyxGoldDesc => 'Negro azabache, reixa e marco de ouro puro';

  @override
  String get skinRamadan => 'Noite de Ramadán';

  @override
  String get skinRamadanDesc =>
      'Azul real, lanternas douradas, cúpulas e crecente';

  @override
  String get beadWood => 'Agáloco';

  @override
  String get beadJade => 'Xade verde';

  @override
  String get beadOnyx => 'Ónix negro';

  @override
  String get beadLapis => 'Lapislázuli';

  @override
  String get beadCarnelian => 'Cornalina vermella';

  @override
  String get beadPearl => 'Perla';

  @override
  String get beadAmethyst => 'Ametista';

  @override
  String get beadTurquoise => 'Turquesa';

  @override
  String get beadTigersEye => 'Ollo de tigre';

  @override
  String get beadGolden => 'Filigrana dourada';

  @override
  String get skinInUse => 'En uso';

  @override
  String get skinApply => 'Aplicar';

  @override
  String get skinFree => 'Gratis';

  @override
  String get skinLocked => 'Bloqueado';

  @override
  String skinUnlockHasanat(String count) {
    return 'Alcanza $count Hasanat';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Alcanza $count dhikr';
  }

  @override
  String get skinWatchAd => 'Mira un anuncio: proba durante 3 días';

  @override
  String get skinPremiumOnly => 'Só Premium';

  @override
  String get skinGetPremium => 'Desbloquea para sempre con Premium';

  @override
  String get skinAdNotReady =>
      'O anuncio aínda non está listo. Téntao de novo nun momento.';

  @override
  String skinUnlockedToast(String name) {
    return '$name desbloqueado!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Os teus Hasanat: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'O teu dhikr: $count';
  }

  @override
  String get skinChooseBeads => 'Elixir contas';

  @override
  String skinTrialLeft(String time) {
    return 'Proba · quedan $time';
  }

  @override
  String skinTrialToast(String name) {
    return '$name desbloqueado durante 3 días';
  }

  @override
  String get skinRamadanFreeHint => 'Gratis cada Ramadán';

  @override
  String get skinsTabFrames => 'Marcos';

  @override
  String get frameHint => 'Marco arredor do título da sura. Todos gratis.';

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
  String get frameNone => 'Sen marco';

  @override
  String get frameCartouche => 'Cartela';

  @override
  String get frameClassic => 'Ouro clásico';

  @override
  String get frameMihrab => 'Arco de mihrab';

  @override
  String get frameOttoman => 'Otomán';

  @override
  String get frameStar => 'Extremos de estrela';

  @override
  String get frameVine => 'Voluta de vide';

  @override
  String get frameBeads => 'Bordo de perlas';

  @override
  String get frameRoyal => 'Coroa real';

  @override
  String get notificationPermissionNeeded =>
      'Permite as notificacións en Axustes para recibir este recordatorio.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Novos temas e contas: próbaos todos gratis durante 7 días. Quedan $time';
  }

  @override
  String get newBadge => 'NOVO';

  @override
  String get iapSuccessTitle => 'Compra completada';

  @override
  String iapSuccessBody(String product) {
    return '$product xa é teu. Grazas por apoiar a aplicación!';
  }

  @override
  String get iapRestoredTitle => 'Compra restaurada';

  @override
  String iapRestoredBody(String product) {
    return '$product volve estar activo neste dispositivo.';
  }

  @override
  String get iapFailedTitle => 'Non se puido completar a compra';

  @override
  String get iapFailedBody =>
      'Non se che cobrou nada. Comproba a conexión e o método de pagamento e téntao de novo.';

  @override
  String get iapUnlockSkins =>
      'Todos os temas e contas de tasbih desbloqueados';

  @override
  String get iapChooseTheme => 'Escolle un tema';

  @override
  String get hifzGuide =>
      'Toca aquí para memorizar: repite as aleas e oculta o texto para pórte a proba';

  @override
  String get gotIt => 'Entendido';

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
  String get alarmVibrateOnly => 'Só vibración para esta oración';

  @override
  String get prayerAlertQuestion =>
      'Como queres que te avisen as horas de oración?';

  @override
  String get prayerAlertAdhan => 'Adhan';

  @override
  String get prayerAlertChangeLater =>
      'Podes cambialo para cada oración no Inicio.';

  @override
  String get inviteFriends => 'Convidar amigos';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Consegue $points puntos cada día que convides';
  }

  @override
  String get inviteSheetTitle => 'Convida amigos, gaña puntos';

  @override
  String get inviteRewardYou => 'Ti, unha vez ao día';

  @override
  String get inviteRewardFriend => 'O teu amigo, ao instalala';

  @override
  String get inviteDoneToday => 'Recibido hoxe, volve mañá';

  @override
  String get inviteSheetBody =>
      'Comparte Quran Pro para que os teus amigos nunca perdan unha oración. Os puntos desbloquean temas e contas de tasbih.';

  @override
  String get inviteShareButton => 'Compartir ligazón de convite';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Assalamu alaikum! Uso Quran Pro para os horarios de oración co adhan, a alquibla e o Corán. Instálaa coa miña ligazón e consegue $points puntos de balde: $link';
  }

  @override
  String get inviteWelcomeTitle => 'Un agasallo de benvida do teu amigo';

  @override
  String get pointsTaskInvite => 'Convidar un amigo';

  @override
  String get appNewsSetting => 'Novidades da aplicación';

  @override
  String get appNewsSettingSubtitle =>
      'Actualizacións e recordatorios ocasionais';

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
