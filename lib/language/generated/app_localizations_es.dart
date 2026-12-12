// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get week => 'Semana';

  @override
  String get month => 'Mes';

  @override
  String get lifetime => 'De por vida';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Haz una pausa en tu trabajo y dedica tiempo a Allah.';

  @override
  String get prayerAlarmDefaultName => 'Oración';

  @override
  String productUnavailable(Object id) {
    return 'El producto $id no está disponible para la compra.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return '¡Compra de $productId realizada!';
  }

  @override
  String purchaseRestored(Object productId) {
    return '¡Compra de $productId restaurada!';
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
    return 'Distancia a La Meca: $distance km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Recordármelo en $minutes minutos';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'Es hora de la oración de $prayerName';
  }

  @override
  String roundValue(Object round) {
    return 'Ronda: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language seleccionado';
  }

  @override
  String juzNumber(Object juz) {
    return 'Yuz $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Página $page';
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
    return '$current de $total ayahs';
  }

  @override
  String get selectSurah => 'Seleccionar sura';

  @override
  String get meccan => 'MECANA';

  @override
  String get medinan => 'MEDINENSE';

  @override
  String levelNumber(Object level) {
    return 'NIVEL $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Sura Al-Baqara 2:238)';

  @override
  String get text1juz => '1 yuz';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 páginas';

  @override
  String get text100dhikr => '100 dikr';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 páginas';

  @override
  String get text28cclearsky => '28°C - Cielo despejado';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 páginas';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'Acerca de';

  @override
  String get aboutQuranPro => 'Acerca de Quran Pro';

  @override
  String get activity => 'Actividad';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'El anuncio se está cargando. Inténtalo de nuevo en breve.';

  @override
  String get addCustomDhikr => 'Añadir dikr personalizado';

  @override
  String get addCustomDhikr2 => 'Añadir dikr personalizado';

  @override
  String get addDhikr => 'Añadir dikr';

  @override
  String get adjustPosition => 'AJUSTAR POSICIÓN';

  @override
  String get afternoon => 'TARDE';

  @override
  String get alMasjidAlHaram => 'Al-Masyid al-Haram';

  @override
  String get alhamdulillahiRabbilAlamin => 'Alhamdulillahi Rabbil Alamin';

  @override
  String get alignedToQibla => 'ALINEADO CON LA ALQUIBLA';

  @override
  String get allPraiseIsDueToAllah => 'Toda alabanza es para Allah';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Todas las funciones premium a precio reducido';

  @override
  String get allInOneQuranApp => 'La app del Corán todo en uno';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Allah me basta; no hay más divinidad que Él';

  @override
  String get allahIsTheGreatest => 'Allah es el más Grande';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get allahummaSalliAlaMuhammad => 'Allahumma salli ala Muhammad';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Permite el acceso a la ubicación o pulsa Reintentar para usar el horario alternativo.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Permite las notificaciones para recibir los horarios de oración y los recordatorios diarios.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Permitir que la app funcione en segundo plano';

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
  String get avg => 'Prom.';

  @override
  String get ayah => 'Aleya';

  @override
  String get batteryOptimization => 'Optimización de batería';

  @override
  String get beautifulWidgets => 'Widgets elegantes';

  @override
  String get bestValue => 'MEJOR OFERTA';

  @override
  String get blackOnyx => 'Ónice negro';

  @override
  String get bookmarks => 'Marcadores';

  @override
  String get brightIvoryInterface => 'Interfaz marfil luminosa';

  @override
  String get calculatingDistance => 'Calculando distancia...';

  @override
  String get calibrateYourDirection => 'Calibra tu dirección';

  @override
  String get cancel => 'Cancelar';

  @override
  String get change => 'Cambiar';

  @override
  String get changeTasbihMode => '¿Cambiar el modo Tasbih?';

  @override
  String get chooseDhikr => 'Elegir dikr';

  @override
  String get chooseDisplayLanguage => 'Elige el idioma de visualización';

  @override
  String get chooseTheme => 'Elegir tema';

  @override
  String get chooseYourPreferredLanguage => 'Elige tu idioma preferido';

  @override
  String get clickOrSwipeToCount => 'Pulsa o desliza para contar';

  @override
  String get close => 'Cerrar';

  @override
  String get closeCustomGoal => 'Cerrar objetivo personalizado';

  @override
  String get completeAtLeast33Dhikr => 'Completa al menos 33 dikr';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Conecta tu corazón con el Sagrado Corán.';

  @override
  String get continueReading => 'Seguir leyendo';

  @override
  String get countsPerRound => 'Repeticiones por ronda';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Crea tu colección con joyas espirituales de artesanía maestra.';

  @override
  String get current => 'ACTUAL';

  @override
  String get current2 => 'Actual';

  @override
  String get currentLocationToMecca => 'Ubicación actual a La Meca';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'El progreso actual se reiniciará para el nuevo modo.';

  @override
  String get currentStreak => 'Racha actual';

  @override
  String get custom => 'Personalizado';

  @override
  String get customDhikr => 'Dikr personalizado';

  @override
  String get customGoal => 'Objetivo personalizado';

  @override
  String get customPrayerSounds => 'Sonidos de oración personalizados';

  @override
  String get dailyGoal => 'Objetivo diario';

  @override
  String get dailyQuests => 'Retos diarios';

  @override
  String get dailyQuranReminder => 'Recordatorio diario del Corán';

  @override
  String get dailyReminders => 'Recordatorios diarios';

  @override
  String get dailyTasbih => 'Tasbih diario';

  @override
  String get dark => 'Oscuro';

  @override
  String get dawn => 'ALBA';

  @override
  String get debug => 'Depuración';

  @override
  String get dhikr => 'Dikr';

  @override
  String get dhikrActivity => 'Actividad de dikr';

  @override
  String get dhuAlHijjah => 'Du Al-Hiyya';

  @override
  String get dhuAlQadah => 'Du Al-Qaada';

  @override
  String get dhuhr => 'Duhr';

  @override
  String get direction => 'DIRECCIÓN';

  @override
  String get disableBatteryOptimization =>
      'Desactivar la optimización de batería';

  @override
  String get disableOptimization => 'DESACTIVAR OPTIMIZACIÓN';

  @override
  String get distance => 'DISTANCIA';

  @override
  String get e => 'E';

  @override
  String get eGHasbunallah => 'ej. HasbunAllah';

  @override
  String get east => 'Este';

  @override
  String get enableAutoStart => 'Activar el inicio automático';

  @override
  String get enableNotifications => 'Activar notificaciones';

  @override
  String get notificationsEnabled => 'Notificaciones activadas';

  @override
  String get enableReminders => 'Activar recordatorios';

  @override
  String get english => 'Inglés';

  @override
  String get enterYourName => 'Escribe tu nombre';

  @override
  String get equipped => 'EQUIPADO';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Todo lo que necesitas para vivir mejor el Corán.';

  @override
  String get fajr => 'Fajr';

  @override
  String get feedback => 'Comentarios';

  @override
  String get first => 'Primero';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'Para mayor precisión, mantén el teléfono plano y lejos de objetos magnéticos.';

  @override
  String get free => 'Gratis';

  @override
  String get fullBundle => 'Pack completo';

  @override
  String get getAnAdFreeExperienceForever =>
      'Disfruta de una experiencia sin anuncios para siempre';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Recibe recordatorios para leer y mantener la constancia.';

  @override
  String get getStarted => 'Empezar';

  @override
  String get gloryAndPraiseBeToAllah => 'Gloria y alabanza a Allah';

  @override
  String get gloryBeToAllah => 'Gloria a Allah';

  @override
  String get gloryBeToAllahTheMagnificent => 'Gloria a Allah, el Magnífico';

  @override
  String get goToHome => 'Ir al inicio';

  @override
  String get goldenEngraved => 'Grabado dorado';

  @override
  String get greenJade => 'Jade verde';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Hanói, Vietnam';

  @override
  String get haptic => 'Vibración';

  @override
  String get hasanatHub => 'Centro de Hasanat';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Hasbiyallahu la ilaha illa Huwa';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Inicio';

  @override
  String get howYourDataIsHandled => 'Cómo se tratan tus datos';

  @override
  String get iSeekForgivenessFromAllah => 'Pido perdón a Allah';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Me refugio en Allah del maldito Shaytán';

  @override
  String get immediateAlerts => 'Alertas inmediatas';

  @override
  String get inTheNameOfAllah => 'En el nombre de Allah';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Ciertamente pertenecemos a Allah y a Él retornamos';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'Inna lillahi wa inna ilayhi rajiun';

  @override
  String get isha => 'Isha';

  @override
  String get jumadaAlAwwal => 'Yumada Al-Awwal';

  @override
  String get jumadaAlThani => 'Yumada Al-Zani';

  @override
  String get juz => 'YUZ';

  @override
  String get juz2 => 'Yuz';

  @override
  String get keepAdhanAlarmsReliable => 'Mantén fiables las alarmas del adhan';

  @override
  String get keepItUpYouReDoingGreat => '¡Sigue así! Lo estás haciendo genial.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Mantén fiables las llamadas a la oración incluso con la app cerrada.';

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
  String get later => 'MÁS TARDE';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Comencemos tu hermoso viaje con el Corán.';

  @override
  String get letSPersonalizeYourExperience => 'Personalicemos\ntu experiencia';

  @override
  String get light => 'Claro';

  @override
  String get lightMode => 'Modo claro';

  @override
  String get listenToOrReadAnyAyahToday => 'Escucha o lee una aleya hoy';

  @override
  String get locating => 'Localizando...';

  @override
  String get location => 'Ubicación';

  @override
  String get locationPermissionsAreDenied =>
      'Se ha denegado el acceso a la ubicación';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'El acceso a la ubicación está denegado permanentemente.';

  @override
  String get locationServicesAreDisabled =>
      'Los servicios de ubicación están desactivados.';

  @override
  String get longestStreak => 'Mejor racha';

  @override
  String get maghrib => 'Magrib';

  @override
  String get maybeLater => 'Quizá más tarde';

  @override
  String get meccaSaudiArabia => 'La Meca, Arabia Saudí';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy =>
      'Señor mío, perdona y ten misericordia';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Señor mío, necesito todo bien que hagas descender sobre mí';

  @override
  String get myLordIncreaseMeInKnowledge =>
      'Señor mío, auméntame en conocimiento';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'Señor mío, facilítamelo y no me lo hagas difícil';

  @override
  String get n => 'N';

  @override
  String get nameOptional => 'Nombre (opcional)';

  @override
  String get next => 'Siguiente';

  @override
  String get nextDhikr => 'Dikr siguiente';

  @override
  String get nextPrayer => 'PRÓXIMA ORACIÓN';

  @override
  String get night => 'NOCHE';

  @override
  String get nightEmeraldInterface => 'Interfaz esmeralda nocturna';

  @override
  String get noBookmarksYet => 'Aún no hay marcadores';

  @override
  String get noon => 'MEDIODÍA';

  @override
  String get north => 'Norte';

  @override
  String get northeast => 'Noreste';

  @override
  String get northwest => 'Noroeste';

  @override
  String get notificationsAlarm => 'Notificaciones y alarma';

  @override
  String get notificationsForPrayerTimes =>
      'Notificaciones de los horarios de oración';

  @override
  String get oAllahSendBlessingsUponMuhammad => 'Oh Allah, bendice a Muhammad';

  @override
  String get oEverLivingOSustainer => 'Oh Viviente, oh Sustentador';

  @override
  String get openAutoStart => 'ABRIR INICIO AUTOMÁTICO';

  @override
  String get optimizeAdhanPerformance => 'Optimizar el rendimiento del adhan';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Señor nuestro, concédenos bien en esta vida';

  @override
  String get page => 'PÁGINA';

  @override
  String get pearl => 'Perla';

  @override
  String get personalizeYourAdhanNotifications =>
      'Personaliza tus notificaciones del adhan';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Alabado sea Allah, Señor de los mundos';

  @override
  String get prayerAlarms => 'Alarmas de oración';

  @override
  String get prayerSchedule => 'Horario de oraciones';

  @override
  String get prayerTimeNotifications => 'Notificaciones de horas de oración';

  @override
  String get prayerTimesAreLoading => 'Cargando los horarios de oración';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Horarios de oración, alquibla, lectura del Corán y tasbih en un solo compañero diario.';

  @override
  String get prayerQuranQibla => 'ORACIÓN • CORÁN • ALQUIBLA';

  @override
  String get premiumThemes => 'Temas premium';

  @override
  String get preparingYourSpiritualJourney =>
      'Preparando tu viaje espiritual...';

  @override
  String get previousDhikr => 'Dikr anterior';

  @override
  String get privacyChoices => 'Opciones de privacidad';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get qibla => 'Alquibla';

  @override
  String get qiblaFinder => 'Brújula de la alquibla';

  @override
  String get qiblaMap => 'Mapa de la Qibla';

  @override
  String get quran => 'Corán';

  @override
  String get quranPlayback => 'Reproducción del Corán';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro reúne los horarios de oración, la alquibla, la lectura del Corán y el tasbih en un sencillo compañero diario.';

  @override
  String get quranProPreferences => 'Preferencias de Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro guarda las preferencias de bienvenida y de progreso localmente en este dispositivo. Se pueden usar datos analíticos para mejorar la estabilidad y la calidad.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro guarda tu progreso de tasbih localmente en este dispositivo. Se pueden usar datos analíticos para mejorar la estabilidad de la app y la calidad del producto.';

  @override
  String get quranRecitation => 'Recitación del Corán';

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
  String get rabiAlThani => 'Rabi Al-Zani';

  @override
  String get rateApp => 'Valorar la app';

  @override
  String get rateQuranPro => 'Valorar Quran Pro';

  @override
  String get readListen => 'Leer y escuchar';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Lee el Corán con hermosas recitaciones.';

  @override
  String get recent => 'Reciente';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Recomendado para Xiaomi, Oppo, Vivo y Huawei';

  @override
  String get redCarnelian => 'Cornalina roja';

  @override
  String get remindMeAt => 'Recordármelo a las';

  @override
  String get removeAds => 'Quitar anuncios';

  @override
  String get requestingLocationPermission =>
      'Solicitando acceso a la ubicación...';

  @override
  String get reset => 'Reiniciar';

  @override
  String get retry => 'Reintentar';

  @override
  String get returnToCompass => 'Volver a la brújula';

  @override
  String get s => 'S';

  @override
  String get save => 'Guardar';

  @override
  String get saveGoal => 'Guardar objetivo';

  @override
  String get searchSurahNumberArabic => 'Buscar sura, número, árabe...';

  @override
  String get searchSurah => 'Buscar sura...';

  @override
  String get selectLanguage => 'Seleccionar idioma';

  @override
  String get selectTheThemeYouLike => 'Selecciona el tema que prefieras';

  @override
  String get selectYourBead => 'Elige tu cuenta de tasbih';

  @override
  String get shop => 'Tienda';

  @override
  String get shopCustomization => 'Tienda y personalización';

  @override
  String get sound => 'Sonido';

  @override
  String get south => 'Sur';

  @override
  String get southeast => 'Sureste';

  @override
  String get southwest => 'Suroeste';

  @override
  String get specialOccasionsAndMore => 'Ocasiones especiales y mucho más';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'La valoración en la tienda se activará cuando la ficha de producción esté lista.';

  @override
  String get subhanallahiWaBihamdihi => 'SubhanAllahi wa bihamdihi';

  @override
  String get subhanallahilAzim => 'SubhanAllahil Azim';

  @override
  String get sunset => 'OCASO';

  @override
  String get supportQuranProOnTheStore => 'Apoya a Quran Pro en la tienda';

  @override
  String get surah => 'Sura';

  @override
  String get tasbih => 'Tasbih';

  @override
  String get tasbihSettings => 'Ajustes del tasbih';

  @override
  String get tellUsWhatToImprove => 'Cuéntanos qué mejorar';

  @override
  String get termsOfUse => 'Condiciones de uso';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Gracias por usar Quran Pro. La valoración en la tienda se activará cuando la ficha de producción esté lista.';

  @override
  String get thereIsNoDeityExceptAllah => 'No hay más divinidad que Allah';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'No hay poder ni fuerza sino en Allah';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Esto nos ayuda a personalizar los recordatorios y seguir tu progreso.';

  @override
  String get tigerSEye => 'Ojo de tigre';

  @override
  String get today => 'Hoy';

  @override
  String get total => 'Total';

  @override
  String get totalHasanat => 'HASANAT TOTALES';

  @override
  String get trackProgress => 'Seguir el progreso';

  @override
  String get trackYourReadingAndAchievements =>
      'Sigue tu lectura y tus logros.';

  @override
  String get tryAgain => 'Reintentar';

  @override
  String get undo => 'Deshacer';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Desbloquea todos los temas y personalizaciones';

  @override
  String get usageGuidelines => 'Normas de uso';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Usa Quran Pro con respeto para tu adoración personal, tu aprendizaje y tus rutinas islámicas diarias.';

  @override
  String get viewAll => 'Ver todo';

  @override
  String get w => 'O';

  @override
  String get welcome => 'Bienvenido';

  @override
  String get west => 'Oeste';

  @override
  String get yaHayyuYaQayyum => 'Ya Hayyu Ya Qayyum';

  @override
  String get youReAllSet => '¡Todo listo!';

  @override
  String get yourProgress => 'Tu progreso';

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
  String get wood => 'Madera';

  @override
  String get left => 'restante';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Mantente inspirado en tu pantalla de inicio.';

  @override
  String get settings => 'Ajustes';

  @override
  String get rounds => 'Rondas';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Recordatorios de oración y alarma a pantalla completa';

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
  String get allSettingsInOnePlace =>
      'Todos los ajustes de la app en un solo lugar';

  @override
  String get aboutQuranProDescription =>
      'Horarios de oración, Qibla, lectura del Quran y Tasbih en un compañero diario.';

  @override
  String get feedbackDescription =>
      'Envía tus comentarios a support@quranpro.app. Tus sugerencias ayudan a mejorar la oración, el Quran, la Qibla y el Tasbih.';

  @override
  String get stopAudio => 'Detener audio';

  @override
  String get previousAyah => 'Ayah anterior';

  @override
  String get nextAyah => 'Ayah siguiente';

  @override
  String get reminderRing => 'Sonido activado';

  @override
  String get reminderVibrate => 'Solo vibración';

  @override
  String get reminderSilent => 'Desactivado';

  @override
  String get darkMode => 'Modo oscuro';

  @override
  String get unlimited => 'Ilimitado';

  @override
  String get skip => 'Omitir';

  @override
  String get productUnavailableFriendly =>
      'Este artículo no está disponible ahora. Inténtalo de nuevo más tarde.';

  @override
  String get restorePurchases => 'Restaurar compras';

  @override
  String get calibratingCompass =>
      'Calibrando… mueve el teléfono dibujando un 8';

  @override
  String get estimatedLocation => 'Ubicación estimada';

  @override
  String get exploreMore => 'Explorar';

  @override
  String get dailyToolkit => 'Herramientas islámicas diarias';

  @override
  String get toolkitMore => 'Más';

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
  String get namesOfAllah => 'Los 99 Nombres de Allah';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Buscar nombres o significados';

  @override
  String get noNamesFound => 'No se encontraron nombres';

  @override
  String get islamicCalendar => 'Calendario islámico';

  @override
  String get hijriCalendarSubtitle => 'Fechas Hijri y eventos islámicos';

  @override
  String get upcomingIslamicEvents => 'Próximos eventos';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En $count días',
      one: 'Mañana',
      zero: 'Hoy',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Año Nuevo islámico';

  @override
  String get eventAshura => 'Día de Ashura';

  @override
  String get eventMawlid => 'Mawlid an-Nabi';

  @override
  String get eventIsraMiraj => 'Isra y Mi\'raj';

  @override
  String get eventMidShaban => 'Mediados de Sha\'ban';

  @override
  String get eventRamadanStart => 'Inicio de Ramadan';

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
      'Las fechas Hijri se calculan (Umm al-Qura) y pueden diferir en un día del avistamiento lunar local.';

  @override
  String get calendarHijri => 'Hégira';

  @override
  String get calendarGregorian => 'Gregoriano';

  @override
  String get holyMessageText1 =>
      'Los mejores de ustedes son quienes tienen los mejores modales y carácter. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'Allah no mira vuestras apariencias ni vuestras posesiones, sino que mira vuestros corazones y vuestras obras. (Muslim)';

  @override
  String get holyMessageText3 =>
      'Las obras más amadas por Allah son las más constantes, aunque sean pequeñas. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'La amabilidad es una señal de fe, y quien no es amable no tiene fe. (Muslim)';

  @override
  String get holyMessageText5 =>
      'Di una buena palabra o guarda silencio. (Bukhari)';

  @override
  String get aboutTagline =>
      'Tu compañero diario para la oración, el Quran y el recuerdo de Allah.';

  @override
  String get aboutFeaturesTitle => 'Qué incluye';

  @override
  String get aboutFeaturePrayerTitle => 'Horarios de oración y Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Horarios precisos para tu ubicación, con alarmas de Adhan a pantalla completa.';

  @override
  String get aboutFeatureQiblaTitle => 'Dirección de la Qibla';

  @override
  String get aboutFeatureQiblaBody =>
      'Una brújula que apunta a la Kaaba estés donde estés.';

  @override
  String get aboutFeatureQuranTitle => 'Lee el Quran';

  @override
  String get aboutFeatureQuranBody =>
      'Las 114 suras, con marcadores para retomar donde lo dejaste.';

  @override
  String get aboutFeatureTasbihTitle => 'Tasbih digital';

  @override
  String get aboutFeatureTasbihBody => 'Cuenta tu dhikr con un solo toque.';

  @override
  String get aboutFeatureNamesTitle => '99 Nombres y calendario islámico';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, fechas Hijri y festividades islámicas.';

  @override
  String get aboutFeatureReminderTitle => 'Recordatorios diarios y rachas';

  @override
  String get aboutFeatureReminderBody =>
      'Un hadiz cada día y rachas que te ayudan a ser constante.';

  @override
  String get prayerTracker => 'Seguimiento de oraciones';

  @override
  String get prayerTrackerSubtitle => 'Marca las oraciones una vez realizadas';

  @override
  String prayedToday(int count) {
    return '$count/5 oraciones hoy';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'Marcar $prayer como realizada';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer aún no ha comenzado';
  }

  @override
  String get tapTimelineToMark => 'Toca una hora de oración para marcarla';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer marcada como realizada (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Racha de $count días',
      one: 'Racha de 1 día',
      zero: 'Aún sin racha',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Cumplimiento';

  @override
  String get totalPrayersLogged => 'Oraciones registradas';

  @override
  String get todayPrayers => 'Hoy';

  @override
  String get fullDayStreakHint =>
      'La racha cuenta los días con las cinco oraciones marcadas.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Concéntrate por completo en tu adoración, sin anuncios de por medio.';

  @override
  String get paywallChoosePlan => 'Elige tu plan';

  @override
  String paywallContinue(String price) {
    return 'Continuar · $price';
  }

  @override
  String get paywallOneTimeNote => 'Pago único. No es una suscripción.';

  @override
  String get paywallBenefitNoAds => 'Sin anuncios en ninguna pantalla';

  @override
  String get paywallBenefitFocus => 'Lee el Quran y ora sin interrupciones';

  @override
  String get paywallBenefitLifetime => 'Paga una vez, consérvalo para siempre';

  @override
  String get paywallBenefitSupport =>
      'Apoya las futuras actualizaciones de Quran Pro';

  @override
  String get paywallLifetime => 'De por vida';

  @override
  String get periodModeTitle => 'Modo menstruación';

  @override
  String get periodModeOff =>
      'Pausa el seguimiento los días en que no oras. Tu racha se conserva.';

  @override
  String periodModeOn(String date) {
    return 'Activo desde $date. Estos días no rompen tu racha.';
  }

  @override
  String get periodExcusedDay => 'Exento';

  @override
  String get periodLongPressHint =>
      'Mantén pulsada una fecha para marcarla como día exento.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'Es viernes: prepárate para Jumu\'ah y lee Surah Al-Kahf.';

  @override
  String get fridayReminderSetting => 'Recordatorio del viernes';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah y Surah Al-Kahf, viernes 10:00';

  @override
  String get azkarMorning => 'Azkar de la mañana';

  @override
  String get azkarEvening => 'Azkar de la tarde';

  @override
  String get azkarMorningReminderBody =>
      'Comienza tu día con el recuerdo de la mañana.';

  @override
  String get azkarEveningReminderBody => 'Es hora del recuerdo de la tarde.';

  @override
  String get azkarReminderSetting => 'Recordatorios de Azkar';

  @override
  String get azkarReminderSettingSubtitle => 'Mañana 7:00 y tarde 17:00';

  @override
  String get islamicRemindersChannel => 'Recordatorios islámicos';

  @override
  String get addHomeWidget => 'Añadir widget a la pantalla de inicio';

  @override
  String get addHomeWidgetSubtitle =>
      'Próxima oración y cuenta atrás de un vistazo';

  @override
  String get addHomeWidgetUnsupported =>
      'Tu launcher no puede añadir widgets desde la app. Mantén pulsada la pantalla de inicio, abre Widgets y elige Quran Pro.';

  @override
  String get countdownNotification => 'Cuenta atrás en notificaciones';

  @override
  String get countdownNotificationSubtitle =>
      'Mantén la próxima oración y el tiempo restante en la barra de notificaciones';

  @override
  String get azkarTitle => 'Duas y Azkar';

  @override
  String get azkarSubtitle => 'Recuerdo diario de Hisn al-Muslim';

  @override
  String azkarCount(int count) {
    return '$count Azkar';
  }

  @override
  String azkarRepeat(int count) {
    return 'Repetir $count×';
  }

  @override
  String get azkarTapToCount => 'Toca la tarjeta para contar';

  @override
  String get azkarDone => 'Hecho';

  @override
  String get azkarAllDone => 'Todo hecho. Que Allah lo acepte de ti.';

  @override
  String get azkarReset => 'Empezar de nuevo';

  @override
  String azkarSource(String source) {
    return 'Fuente: $source';
  }

  @override
  String get azkarCatMorning => 'Mañana';

  @override
  String get azkarCatEvening => 'Tarde';

  @override
  String get azkarCatAfterPrayer => 'Después de la oración';

  @override
  String get azkarCatSleep => 'Antes de dormir';

  @override
  String get azkarCatWaking => 'Al despertar';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Mezquita';

  @override
  String get azkarCatHome => 'Salir y entrar de casa';

  @override
  String get azkarCatFood => 'Comida';

  @override
  String get azkarCatTravel => 'Viaje';

  @override
  String get azkarCatDistress => 'Ansiedad y angustia';

  @override
  String get azkarCatForgiveness => 'Pedir perdón';

  @override
  String get azkarCatPraise => 'Glorificar a Allah';

  @override
  String get widgetPromptTitle =>
      'Horarios de oración en tu pantalla de inicio';

  @override
  String get widgetPromptBody =>
      'Mira la próxima oración y una cuenta atrás en vivo sin abrir la app.';

  @override
  String get widgetPromptAdd => 'Añadir widget';

  @override
  String get widgetPromptLater => 'Quizá más tarde';

  @override
  String get khatmTitle => 'Planificador de Khatm';

  @override
  String get khatmSubtitle => 'Termina todo el Quran según lo previsto';

  @override
  String get khatmChoosePlan => 'Terminar el Quran en';

  @override
  String khatmDays(int days) {
    return '$days días';
  }

  @override
  String get khatmStart => 'Iniciar plan';

  @override
  String get khatmToday => 'Lectura de hoy';

  @override
  String khatmPages(int from, int to) {
    return 'Páginas $from – $to';
  }

  @override
  String get khatmMarkDone => 'He leído la parte de hoy';

  @override
  String get khatmTodayDone => 'La parte de hoy está completa';

  @override
  String khatmProgress(int page) {
    return '$page / 604 páginas';
  }

  @override
  String khatmDaysLeft(int days) {
    return 'Quedan $days días';
  }

  @override
  String get khatmCurrentPage => 'Páginas leídas';

  @override
  String get khatmFinished => '¡Has terminado el Quran! Que Allah lo acepte.';

  @override
  String get khatmStartAgain => 'Iniciar un nuevo Khatm';

  @override
  String khatmCompleted(int count) {
    return 'Khatm completados: $count';
  }

  @override
  String get khatmChangePlan => 'Cambiar plan';

  @override
  String get qadaTitle => 'Oraciones Qada';

  @override
  String get qadaSubtitle =>
      'Registra las oraciones perdidas para recuperarlas';

  @override
  String qadaOwedTotal(int count) {
    return '$count oraciones por recuperar';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count recuperadas';
  }

  @override
  String get qadaMakeUp => 'Recuperé una';

  @override
  String get qadaEstimate => 'Añadir días perdidos';

  @override
  String get qadaEstimateHint => 'Añade una de cada oración por día';

  @override
  String get qadaDaysField => 'Días';

  @override
  String get qadaAdd => 'Añadir';

  @override
  String khatmPerDay(int pages) {
    return 'Unas $pages páginas al día';
  }

  @override
  String get zakatTitle => 'Calculadora de Zakat';

  @override
  String get zakatSubtitle => '2,5 % de los ahorros por encima del nisab';

  @override
  String get zakatAssets => 'Lo que posees';

  @override
  String get zakatCash => 'Efectivo y saldos bancarios';

  @override
  String get zakatGoldGrams => 'Oro (gramos)';

  @override
  String get zakatSilverGrams => 'Plata (gramos)';

  @override
  String get zakatInvestments => 'Inversiones y mercancías';

  @override
  String get zakatReceivables => 'Dinero que te deben';

  @override
  String get zakatDebts => 'Deudas exigibles ahora';

  @override
  String get zakatPrices => 'Precios de hoy (por gramo)';

  @override
  String get zakatGoldPrice => 'Precio del oro';

  @override
  String get zakatSilverPrice => 'Precio de la plata';

  @override
  String get zakatNisabBasis => 'Nisab basado en';

  @override
  String get zakatGoldNisab => 'Oro (85 g)';

  @override
  String get zakatSilverNisab => 'Plata (595 g)';

  @override
  String get zakatNetWealth => 'Riqueza sujeta a Zakat';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Zakat a pagar';

  @override
  String get zakatBelowNisab => 'Por debajo del nisab: no se debe Zakat.';

  @override
  String get zakatNeedPrice =>
      'Introduce el precio del oro o la plata para calcular el nisab.';

  @override
  String get zakatDisclaimer =>
      'La Zakat se debe sobre la riqueza mantenida durante un año lunar completo. Para casos especiales, consulta a un erudito.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar y tus ayunos';

  @override
  String ramadanDaysUntil(int days) {
    return 'Faltan $days días para Ramadan';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Día $day de Ramadan';
  }

  @override
  String get ramadanSuhoorEnds => 'Fin del Suhoor';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Hasta el Iftar';

  @override
  String get ramadanUntilSuhoor => 'Hasta el fin del Suhoor';

  @override
  String get ramadanFastLog => 'Mis ayunos';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total días ayunados';
  }

  @override
  String get ramadanFastHint => 'Toca un día para marcarlo como ayunado.';

  @override
  String get ramadanSuhoorReminder => 'Recordatorio de Suhoor';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      '45 minutos antes de Fajr, durante Ramadan';

  @override
  String get ramadanSuhoorNotificationTitle => 'Hora del Suhoor';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr es a las $time. Come y bebe antes.';
  }

  @override
  String get ramadanNeedLocation =>
      'Se necesitan los horarios de oración para el Suhoor y el Iftar.';

  @override
  String get ramadanDuaIftar => 'Dua en el Iftar';

  @override
  String get azkarCatIftar => 'Romper el ayuno';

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
  String get verseOfTheDay => 'Ayah del día';

  @override
  String get shortcutsNow => 'Ahora';

  @override
  String get shortcutKhatmToday => 'Lectura del Quran de hoy';

  @override
  String get shortcutStartKhatm => 'Planificar un Khatm';

  @override
  String get hifzTitle => 'Memorizar';

  @override
  String get hifzSubtitle => 'Repite los ayahs hasta que se queden contigo';

  @override
  String hifzRange(int from, int to) {
    return 'Ayahs $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Repetir cada ayah';

  @override
  String get hifzRounds => 'Repetir todo el rango';

  @override
  String get hifzEndless => 'Hasta que pare';

  @override
  String get hifzHideText => 'Ocultar el texto árabe';

  @override
  String get hifzHideTextHint => 'Toca un ayah para comprobarte';

  @override
  String get hifzStart => 'Empezar a memorizar';

  @override
  String get hifzStop => 'Detener';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Ayah $ayah · $rep/$reps · ronda $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Guía de Wudu y Salah';

  @override
  String get guideSubtitle => 'Paso a paso';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'Sigue la práctica sunita común. Algunos detalles difieren entre las escuelas; sigue lo que te enseñaron.';

  @override
  String guideStep(int n) {
    return 'Paso $n';
  }

  @override
  String get wudu1T => 'Intención y Bismillah';

  @override
  String get wudu1B =>
      'Haz en tu corazón la intención de realizar el wudu y luego di Bismillah.';

  @override
  String get wudu2T => 'Lavar las manos';

  @override
  String get wudu2B =>
      'Lava ambas manos hasta las muñecas tres veces, también entre los dedos.';

  @override
  String get wudu3T => 'Enjuagar la boca';

  @override
  String get wudu3B => 'Toma agua en la boca, agítala y escúpela, tres veces.';

  @override
  String get wudu4T => 'Enjuagar la nariz';

  @override
  String get wudu4B =>
      'Aspira agua por la nariz con la mano derecha y expúlsala con la izquierda, tres veces.';

  @override
  String get wudu5T => 'Lavar el rostro';

  @override
  String get wudu5B =>
      'Lava todo el rostro, desde la línea del cabello hasta la barbilla y de oreja a oreja, tres veces.';

  @override
  String get wudu6T => 'Lavar los brazos';

  @override
  String get wudu6B =>
      'Lava el brazo derecho desde la punta de los dedos hasta el codo incluido tres veces, luego el izquierdo.';

  @override
  String get wudu7T => 'Pasar la mano por la cabeza';

  @override
  String get wudu7B =>
      'Con las manos mojadas, pasa las manos por la cabeza de adelante hacia atrás y de vuelta, una vez.';

  @override
  String get wudu8T => 'Pasar la mano por las orejas';

  @override
  String get wudu8B =>
      'Pasa los índices por el interior de las orejas y los pulgares por detrás, una vez.';

  @override
  String get wudu9T => 'Lavar los pies';

  @override
  String get wudu9B =>
      'Lava el pie derecho hasta el tobillo incluido tres veces, también entre los dedos, luego el izquierdo.';

  @override
  String get wudu10T => 'Dua después del wudu';

  @override
  String get wudu10B => 'Da testimonio y pide a Allah que te purifique.';

  @override
  String get salah1T => 'Orientarse hacia la Qibla';

  @override
  String get salah1B =>
      'Ponte de pie mirando a la Qibla con wudu y haz en tu corazón la intención de la oración.';

  @override
  String get salah2T => 'Takbir de apertura';

  @override
  String get salah2B => 'Levanta las manos y di Allahu Akbar para comenzar.';

  @override
  String get salah3T => 'De pie y recitación';

  @override
  String get salah3B =>
      'Coloca la mano derecha sobre la izquierda. Recita Surah Al-Fatiha, luego otra sura o algunos ayahs.';

  @override
  String get salah4T => 'Inclinación (rukoo)';

  @override
  String get salah4B =>
      'Di Allahu Akbar e inclínate con la espalda recta y las manos sobre las rodillas.';

  @override
  String get salah5T => 'Levantarse del rukoo';

  @override
  String get salah5B =>
      'Levántate diciendo la primera frase, y la segunda una vez erguido.';

  @override
  String get salah6T => 'Postración (sujood)';

  @override
  String get salah6B =>
      'Di Allahu Akbar y postra la frente y la nariz, ambas palmas, ambas rodillas y los dedos de los pies.';

  @override
  String get salah7T => 'Sentarse entre las postraciones';

  @override
  String get salah7B =>
      'Di Allahu Akbar, siéntate brevemente y haz una segunda sujood del mismo modo. Así se completa una rak\'ah.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B =>
      'Después de cada segunda rak\'ah, siéntate y recita el tashahhud.';

  @override
  String get salah9T => 'Bendiciones sobre el Profeta';

  @override
  String get salah9B =>
      'En la última posición sentada, tras el tashahhud, invoca bendiciones sobre el Profeta ﷺ.';

  @override
  String get salah10T => 'Salam final';

  @override
  String get salah10B =>
      'Gira el rostro a la derecha y luego a la izquierda, diciendo cada vez As-salamu alaykum wa rahmatullah.';

  @override
  String get salahRakahs =>
      'Rak\'ahs obligatorias: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer completada';
  }

  @override
  String get prayerDoneAccept => 'Que Alá acepte tu oración';

  @override
  String prayerDoneToday(int count) {
    return 'Hoy: $count/5 oraciones';
  }

  @override
  String get prayerDoneAllFive => '¡Las cinco oraciones de hoy completadas!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count hasanat';
  }

  @override
  String get prayerDoneContinue => 'Continuar';

  @override
  String get prayerDoneDouble => 'x2 · Ver un anuncio';

  @override
  String get prayerDoneDoubled => '¡Duplicado!';

  @override
  String get alarmStop => 'DETENER';

  @override
  String get alarmSwipeHint => 'Desliza hacia arriba o abajo para detener';

  @override
  String get alarmOpenApp => 'Abrir app';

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
  String get splashAdsNotice => 'Esta acción puede contener anuncios';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'Después de $fajr y de $asr';
  }

  @override
  String get azkarDoneToday => 'Hecho hoy';

  @override
  String get skinsTitle => 'Temas';

  @override
  String get skinsSettingsSubtitle => 'Temas de la app y cuentas de tasbih';

  @override
  String get skinsTabApp => 'Tema de la app';

  @override
  String get skinsTabBeads => 'Cuentas de tasbih';

  @override
  String get skinEmerald => 'Esmeralda';

  @override
  String get skinEmeraldDesc => 'Esmeralda intenso con oro suave';

  @override
  String get skinDesert => 'Crepúsculo del desierto';

  @override
  String get skinDesertDesc => 'Arena cálida, luz ámbar, dunas';

  @override
  String get skinMedina => 'Noche de Medina';

  @override
  String get skinMedinaDesc =>
      'Índigo de medianoche, luna creciente y estrellas';

  @override
  String get skinAndalus => 'Rubí de Al-Ándalus';

  @override
  String get skinAndalusDesc => 'Burdeos y oro rosa bajo arcos de herradura';

  @override
  String get skinIsfahan => 'Azulejos de Isfahán';

  @override
  String get skinIsfahanDesc =>
      'Azulejos turquesa con estrellas de ocho puntas';

  @override
  String get skinAmethyst => 'Amatista';

  @override
  String get skinAmethystDesc => 'Noche violeta con círculos entrelazados';

  @override
  String get skinOnyxGold => 'Ónix y oro';

  @override
  String get skinOnyxGoldDesc => 'Negro azabache, celosía y marco de oro puro';

  @override
  String get skinRamadan => 'Noche de Ramadán';

  @override
  String get skinRamadanDesc =>
      'Azul real, farolillos dorados, cúpulas y media luna';

  @override
  String get beadWood => 'Agáloco';

  @override
  String get beadJade => 'Jade verde';

  @override
  String get beadOnyx => 'Ónix negro';

  @override
  String get beadLapis => 'Lapislázuli';

  @override
  String get beadCarnelian => 'Cornalina roja';

  @override
  String get beadPearl => 'Perla';

  @override
  String get beadAmethyst => 'Amatista';

  @override
  String get beadTurquoise => 'Turquesa';

  @override
  String get beadTigersEye => 'Ojo de tigre';

  @override
  String get beadGolden => 'Filigrana dorada';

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
  String get skinWatchAd => 'Mira un anuncio: pruébalo durante 3 días';

  @override
  String get skinPremiumOnly => 'Solo Premium';

  @override
  String get skinGetPremium => 'Desbloquea para siempre con Premium';

  @override
  String get skinAdNotReady =>
      'El anuncio aún no está listo. Inténtalo de nuevo en un momento.';

  @override
  String skinUnlockedToast(String name) {
    return '¡$name desbloqueado!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Tus Hasanat: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Tu dhikr: $count';
  }

  @override
  String get skinChooseBeads => 'Elegir cuentas';

  @override
  String skinTrialLeft(String time) {
    return 'Prueba · quedan $time';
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
  String get frameHint =>
      'Marco alrededor del título de la sura. Todos gratis.';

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
  String get frameNone => 'Sin marco';

  @override
  String get frameCartouche => 'Cartela';

  @override
  String get frameClassic => 'Oro clásico';

  @override
  String get frameMihrab => 'Arco de mihrab';

  @override
  String get frameOttoman => 'Otomano';

  @override
  String get frameStar => 'Extremos de estrella';

  @override
  String get frameVine => 'Voluta de vid';

  @override
  String get frameBeads => 'Borde de perlas';

  @override
  String get frameRoyal => 'Corona real';

  @override
  String get notificationPermissionNeeded =>
      'Permite las notificaciones en Ajustes para recibir este recordatorio.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Nuevos temas y cuentas: pruébalos todos gratis durante 7 días. Quedan $time';
  }

  @override
  String get newBadge => 'NUEVO';

  @override
  String get iapSuccessTitle => 'Compra completada';

  @override
  String iapSuccessBody(String product) {
    return '$product ya es tuyo. ¡Gracias por apoyar la aplicación!';
  }

  @override
  String get iapRestoredTitle => 'Compra restaurada';

  @override
  String iapRestoredBody(String product) {
    return '$product vuelve a estar activo en este dispositivo.';
  }

  @override
  String get iapFailedTitle => 'No se pudo completar la compra';

  @override
  String get iapFailedBody =>
      'No se te ha cobrado nada. Comprueba tu conexión y tu método de pago e inténtalo de nuevo.';

  @override
  String get iapUnlockSkins =>
      'Todos los temas y cuentas de tasbih desbloqueados';

  @override
  String get iapChooseTheme => 'Elige un tema';

  @override
  String get hifzGuide =>
      'Toca aquí para memorizar: repite las aleyas y oculta el texto para ponerte a prueba';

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
  String get alarmVibrateOnly => 'Solo vibrar en esta oración';

  @override
  String get prayerAlertQuestion =>
      '¿Cómo quieres que te avisen las horas de oración?';

  @override
  String get prayerAlertAdhan => 'Adhan';

  @override
  String get prayerAlertChangeLater =>
      'Puedes cambiarlo para cada oración en Inicio.';

  @override
  String get inviteFriends => 'Invitar amigos';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Consigue $points puntos cada día que invites';
  }

  @override
  String get inviteSheetTitle => 'Invita amigos, gana puntos';

  @override
  String get inviteRewardYou => 'Tú, una vez al día';

  @override
  String get inviteRewardFriend => 'Tu amigo, al instalarla';

  @override
  String get inviteDoneToday => 'Recibido hoy, vuelve mañana';

  @override
  String get inviteSheetBody =>
      'Comparte Quran Pro para que tus amigos nunca se pierdan una oración. Los puntos desbloquean temas y cuentas de tasbih.';

  @override
  String get inviteShareButton => 'Compartir enlace de invitación';

  @override
  String inviteShareMessage(int points, String link) {
    return '¡Assalamu alaikum! Uso Quran Pro para los horarios de oración con adhan, alquibla y el Corán. Instálala con mi enlace y consigue $points puntos gratis: $link';
  }

  @override
  String get inviteWelcomeTitle => 'Un regalo de bienvenida de tu amigo';

  @override
  String get pointsTaskInvite => 'Invitar a un amigo';

  @override
  String get appNewsSetting => 'Novedades de la app';

  @override
  String get appNewsSettingSubtitle =>
      'Actualizaciones y recordatorios ocasionales';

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
