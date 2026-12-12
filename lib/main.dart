import 'dart:async';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'package:audio_service/audio_service.dart';

import 'app.dart';
import 'core/prayer_alarm/prayer_alarm_screen.dart';
import 'core/ads/ad_policy.dart';
import 'core/ads/ads_service.dart';
import 'core/ads/consent_service.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'core/services/premium_service.dart';
import 'core/ads/app_ads.dart';
import 'features/home/presentation/providers/prayer_time_provider.dart';
import 'features/qibla/presentation/providers/qibla_provider.dart';
import 'features/quran/presentation/provider/quran_provider.dart';
import 'features/quran/data/datasources/quran_local_data_source.dart';
import 'features/gamification/data/datasources/gamification_local_data_source.dart';
import 'features/gamification/presentation/providers/gamification_provider.dart';
import 'features/tasbih/presentation/providers/tasbih_provider.dart';
import 'features/quran/presentation/services/audio_handler.dart';
import 'core/services/analytics_service.dart';
import 'core/services/notification_service.dart';
import 'core/services/ua_events.dart';
import 'core/services/crash_filter.dart';
import 'core/theme/skin_controller.dart';
import 'core/services/remote_config_service.dart';
import 'injection_container.dart' as di;
import 'core/services/iap_service.dart';
import 'core/services/gift_wheel_service.dart';
import 'core/services/reward_points_service.dart';
import 'core/services/invite_service.dart';
import 'features/quran/data/quran_audio_downloads.dart';
import 'features/quran/data/reciter_access.dart';
import 'core/update/app_update_prompt.dart';
import 'core/offline/offline_gate.dart';

late QuranAudioHandler _audioHandler;

Future<void> _lockPortrait() => Future.wait([
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]),
  // Status bar shown, navigation bar hidden. A swipe from the bottom edge
  // shows it for a moment; Android hides it again (SystemBars.kt).
  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.manual,
    overlays: const [SystemUiOverlay.top],
  ),
]);

@pragma('vm:entry-point')
Future<void> alarmMain() async {
  WidgetsFlutterBinding.ensureInitialized();
  await _lockPortrait();
  await _initializeFirebase();
  await Hive.initFlutter();
  await SkinController.instance.load();
  await initializeDateFormatting('vi_VN');
  await AnalyticsService().init();
  // The banner under the buttons: this engine sets up only what it needs,
  // in the background, so the athan screen is never held up for it.
  PrayerAlarmScreen.adsReady = _initAlarmAds();
  runApp(const PrayerAlarmApp());
}

/// Remote Config switches, purchases (no ads) and consent for the athan
/// screen's banner, in the separate alarm engine.
Future<void> _initAlarmAds() async {
  try {
    if (!di.sl.isRegistered<RemoteConfigService>()) {
      final remoteConfig = await RemoteConfigService.getInstance();
      di.sl.registerSingleton<RemoteConfigService>(remoteConfig);
      await remoteConfig.initialize().timeout(
        const Duration(seconds: 4),
        onTimeout: () {},
      );
    }
    await IAPService().applySavedPurchases();
    // Never shows the consent form over the athan: no answer yet, no ad.
    if (!await ConsentService.instance.canRequestAds()) {
      AdsService.instance.enabled = false;
      return;
    }
    unawaited(MobileAds.instance.initialize());
  } catch (e) {
    debugPrint('Alarm screen ads unavailable: $e');
    AdsService.instance.enabled = false;
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Independent of each other: run side by side. The skin needs Hive.
  await Future.wait([
    _lockPortrait(),
    _initializeFirebase(),
    Hive.initFlutter().then((_) => SkinController.instance.load()),
    initializeDateFormatting('vi_VN'),
  ]);
  // Remote Config (up to 3 s fetch) and the offline DNS check (up to 2 s)
  // both wait on the network: run them side by side, not one after the
  // other, so a slow network holds the splash for one wait, not both.
  await Future.wait([
    di.init(),
    AppUpdatePrompt.init(),
    OfflineGate.instance.start().timeout(
      const Duration(seconds: 2),
      onTimeout: () {},
    ),
  ]);
  SkinController.compassSkinsEnabled = RemoteConfigService.compassSkinsOn;
  SkinController.trialDuration = RemoteConfigService.rewardedSkinTrial;
  // The audio service binds to its Android service: start it now so it
  // connects while the Hive boxes below open.
  final audioHandler = AudioService.init(
    builder: () => QuranAudioHandler(),
    config: const AudioServiceConfig(
      androidNotificationChannelId: 'com.h01.muslim_alarm.channel.audio',
      androidNotificationChannelName: 'Quran Playback',
      androidNotificationOngoing: true,
    ),
  );
  // Ads start as soon as what they depend on is known: saved purchases (no
  // ads for Premium) and AdPolicy's state, which reads `app_open_count`
  // before the splash bumps it. Consent is checked in initialize().
  final adsReady = Future.wait([
    AdPolicy.instance.init(),
    IAPService().applySavedPurchases(),
  ]).then((_) => unawaited(AdsService.instance.initialize()));
  RewardPointsService.adsPerDayOverride = () =>
      di.sl<RemoteConfigService>().pointsAdsPerDay;
  // Separate boxes/files, no order between them: open side by side.
  await Future.wait([
    adsReady,
    QuranAudioDownloads.instance.init(),
    RewardPointsService.instance.load(),
    GiftWheelService.instance.load(),
    AnalyticsService().init(),
  ]);
  unawaited(IAPService().initialize());
  // Installed from a friend's invite link: their welcome Points.
  unawaited(InviteService.instance.checkInstallReferrer());
  final reciterAccess = ReciterAccess.instance
    ..isPremium = (() => PremiumService.instance.isPremium)
    ..gatingOn = (() => AdsService.instance.rewardedReciterEnabled)
    ..freeIds = (() => RemoteConfigService.reciterFreeIds)
    ..unlockDuration = RemoteConfigService.rewardedReciter;
  final reciterReady = reciterAccess.init(
    currentId: QuranAudioDownloads.instance.reciter.id,
  );
  unawaited(AnalyticsService().trackEvent('app_open'));
  unawaited(UaEvents.instance.appOpened());
  unawaited(
    NotificationService().canScheduleExactAlarms().then(
      UaEvents.instance.setExactAlarmGranted,
    ),
  );

  _audioHandler = await audioHandler;
  await reciterReady;

  final prayerProvider = PrayerTimeProvider();
  PrayerAlarmScreen.onVibrateOnlyChosen =
      prayerProvider.applyVibrateChoicesFromAlarms;
  unawaited(prayerProvider.preload());
  AdPolicy.instance.prayerTimes = () => prayerProvider.prayerTimes;
  SkinController.prayerTimes = () => prayerProvider.prayerTimes;
  Object? lastPrayerTimes;
  prayerProvider.addListener(() {
    if (identical(prayerProvider.prayerTimes, lastPrayerTimes)) return;
    lastPrayerTimes = prayerProvider.prayerTimes;
    SkinController.instance.refreshPrayerPeriod();
  });
  final gamificationProvider = GamificationProvider(
    localDataSource: GamificationLocalDataSourceImpl(),
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: prayerProvider),
        ChangeNotifierProvider.value(value: gamificationProvider),
        ChangeNotifierProvider(create: (_) => QiblaProvider()),
        ChangeNotifierProvider(
          create: (_) => QuranProvider(
            localDataSource: QuranLocalDataSourceImpl(),
            audioHandler: _audioHandler,
            gamificationProvider: gamificationProvider,
          )..loadSurahs(),
        ),
        ChangeNotifierProvider(create: (_) => TasbihProvider()),
      ],
      child: const AppAds(child: MyApp()),
    ),
  );
}

Future<void> _initializeFirebase() async {
  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp();
  }

  await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(
    !kDebugMode,
  );
  await FirebaseAnalytics.instance.setAnalyticsCollectionEnabled(
    !kDebugMode || const bool.fromEnvironment('ANALYTICS_DEBUG'),
  );

  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    FirebaseCrashlytics.instance.recordFlutterError(details);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(
      error,
      stack,
      fatal: !CrashFilter.isRecoverable(error, stack),
    );
    return true;
  };
}
