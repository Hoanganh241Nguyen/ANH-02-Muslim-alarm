import 'dart:async';
import 'dart:ui';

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
import 'core/ads/ad_policy.dart';
import 'core/ads/ads_service.dart';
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
import 'core/services/crash_filter.dart';
import 'core/theme/skin_controller.dart';
import 'core/services/remote_config_service.dart';
import 'injection_container.dart' as di;
import 'core/services/iap_service.dart';
import 'core/services/reward_points_service.dart';
import 'features/quran/data/quran_audio_downloads.dart';

late QuranAudioHandler _audioHandler;

Future<void> _lockPortrait() => SystemChrome.setPreferredOrientations([
  DeviceOrientation.portraitUp,
  DeviceOrientation.portraitDown,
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
  runApp(const PrayerAlarmApp());
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await _lockPortrait();
  await _initializeFirebase();
  await Hive.initFlutter();
  await SkinController.instance.load();
  await initializeDateFormatting('vi_VN');
  await di.init();
  SkinController.compassSkinsEnabled = di
      .sl<RemoteConfigService>()
      .compassSkinsOn;
  // How long one rewarded ad unlocks a skin or bead (Remote Config).
  SkinController.trialDuration = Duration(
    hours: di.sl<RemoteConfigService>().rewardedSkinTrialHours,
  );
  await AdPolicy.instance.init();
  // Buyers (Remove ads, Premium) must not get an ad before the store answers.
  await IAPService().applySavedPurchases();
  // Listens for purchases from the start and re-checks the subscription.
  unawaited(IAPService().initialize());
  await QuranAudioDownloads.instance.init();
  await RewardPointsService.instance.load();
  await AnalyticsService().init();
  await AnalyticsService().trackEvent('app_open');
  // The ads SDK can take seconds to start; nothing before the first frame
  // needs it, so let it finish in the background.
  unawaited(AdsService.instance.initialize());

  _audioHandler = await AudioService.init(
    builder: () => QuranAudioHandler(),
    config: const AudioServiceConfig(
      androidNotificationChannelId: 'com.h01.muslim_alarm.channel.audio',
      androidNotificationChannelName: 'Quran Playback',
      androidNotificationOngoing: true,
    ),
  );

  final prayerProvider = PrayerTimeProvider();
  // Home's prayer card is ready by the time the splash ends.
  unawaited(prayerProvider.preload());
  AdPolicy.instance.prayerTimes = () => prayerProvider.prayerTimes;
  // The prayer-time skin follows today's prayers; re-check its period only
  // when the times themselves change (the provider also ticks a countdown).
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
