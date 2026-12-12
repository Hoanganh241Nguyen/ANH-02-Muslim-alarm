// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get week => '週';

  @override
  String get month => '月';

  @override
  String get lifetime => '累計';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote => '手を休めて、アッラーのための時間を持ちましょう。';

  @override
  String get prayerAlarmDefaultName => '礼拝';

  @override
  String productUnavailable(Object id) {
    return '商品 $id は購入できません。';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return '$productId の購入が完了しました！';
  }

  @override
  String purchaseRestored(Object productId) {
    return '$productId の購入を復元しました！';
  }

  @override
  String daysCount(Object count) {
    return '$count 日';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'まもなく：$prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'マッカまでの距離：$distance km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return '$minutes 分後に通知';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return '$prayerName の礼拝の時間です';
  }

  @override
  String roundValue(Object round) {
    return 'ラウンド：$round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language を選択しました';
  }

  @override
  String juzNumber(Object juz) {
    return 'ジュズ $juz';
  }

  @override
  String pageNumber(Object page) {
    return '$page ページ';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'ヒズブ $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName：アーヤ $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count アーヤ';
  }

  @override
  String ayahNo(Object ayah) {
    return 'アーヤ番号: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current / $total アーヤ';
  }

  @override
  String get selectSurah => 'スーラを選択';

  @override
  String get meccan => 'マッカ啓示';

  @override
  String get medinan => 'マディーナ啓示';

  @override
  String levelNumber(Object level) {
    return 'レベル $level';
  }

  @override
  String get surahAlBaqarah2238 => '（スーラ・アルバカラ 2:238）';

  @override
  String get text1juz => '1ジュズ';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10ページ';

  @override
  String get text100dhikr => 'ズィクル100回';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20ページ';

  @override
  String get text28cclearsky => '28°C - 快晴';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5ページ';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'アプリについて';

  @override
  String get aboutQuranPro => 'Quran Pro について';

  @override
  String get activity => 'アクティビティ';

  @override
  String get adIsLoadingPleaseTryAgainSoon => '広告を読み込んでいます。しばらくしてからお試しください。';

  @override
  String get addCustomDhikr => 'カスタムズィクルを追加';

  @override
  String get addCustomDhikr2 => 'カスタムズィクルを追加';

  @override
  String get addDhikr => 'ズィクルを追加';

  @override
  String get adjustPosition => '位置を調整';

  @override
  String get afternoon => '午後';

  @override
  String get alMasjidAlHaram => 'マスジド・ハラーム';

  @override
  String get alhamdulillahiRabbilAlamin => 'アルハムドゥリッラーヒ・ラッビル・アーラミーン';

  @override
  String get alignedToQibla => 'キブラに一致';

  @override
  String get allPraiseIsDueToAllah => 'すべての称賛はアッラーに';

  @override
  String get allPremiumFeaturesAtADiscountedPrice => 'すべてのプレミアム機能をお得な価格で';

  @override
  String get allInOneQuranApp => 'オールインワンのクルアーンアプリ';

  @override
  String get allahIsSufficientForMeThereIsNo => 'アッラーは私にとって十分な御方。かれのほかに神はない';

  @override
  String get allahIsTheGreatest => 'アッラーは偉大なり';

  @override
  String get allahuAkbar => 'アッラーフ・アクバル';

  @override
  String get allahummaSalliAlaMuhammad => 'アッラーフンマ・サッリ・アラー・ムハンマド';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      '位置情報を許可するか、再試行をタップして代替スケジュールをご利用ください。';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      '礼拝時刻と毎日のリマインダーを受け取るには通知を許可してください。';

  @override
  String get allowTheAppToRunInTheBackground => 'アプリのバックグラウンド動作を許可';

  @override
  String get app => 'アプリ';

  @override
  String get arabic => 'アラビア語';

  @override
  String get asr => 'アスル';

  @override
  String get auzuBillahiMinAshShaytanirRajim => 'アウーズ・ビッラーヒ・ミナッシャイターニッ・ラジーム';

  @override
  String get avg => '平均';

  @override
  String get ayah => 'アーヤ';

  @override
  String get batteryOptimization => 'バッテリー最適化';

  @override
  String get beautifulWidgets => '美しいウィジェット';

  @override
  String get bestValue => '一番お得';

  @override
  String get blackOnyx => 'ブラックオニキス';

  @override
  String get bookmarks => 'ブックマーク';

  @override
  String get brightIvoryInterface => '明るいアイボリーの画面';

  @override
  String get calculatingDistance => '距離を計算中...';

  @override
  String get calibrateYourDirection => '方角を調整してください';

  @override
  String get cancel => 'キャンセル';

  @override
  String get change => '変更';

  @override
  String get changeTasbihMode => 'タスビーフのモードを変更しますか？';

  @override
  String get chooseDhikr => 'ズィクルを選択';

  @override
  String get chooseDisplayLanguage => '表示言語を選択';

  @override
  String get chooseTheme => 'テーマを選択';

  @override
  String get chooseYourPreferredLanguage => 'お好みの言語を選択してください';

  @override
  String get clickOrSwipeToCount => 'タップまたはスワイプでカウント';

  @override
  String get close => '閉じる';

  @override
  String get closeCustomGoal => 'カスタム目標を閉じる';

  @override
  String get completeAtLeast33Dhikr => 'ズィクルを33回以上行う';

  @override
  String get connectYourHeartWithTheHolyQuran => '聖クルアーンと心をつなげましょう。';

  @override
  String get continueReading => '続きを読む';

  @override
  String get countsPerRound => '1ラウンドの回数';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      '職人が仕上げた聖なる宝石でコレクションを彩りましょう。';

  @override
  String get current => '現在';

  @override
  String get current2 => '現在';

  @override
  String get currentLocationToMecca => '現在地からマッカまで';

  @override
  String get currentProgressWillResetForTheNewMode => '現在の進捗は新しいモードでリセットされます。';

  @override
  String get currentStreak => '現在の連続日数';

  @override
  String get custom => 'カスタム';

  @override
  String get customDhikr => 'カスタムズィクル';

  @override
  String get customGoal => 'カスタム目標';

  @override
  String get customPrayerSounds => 'カスタム礼拝サウンド';

  @override
  String get dailyGoal => '1日の目標';

  @override
  String get dailyQuests => 'デイリークエスト';

  @override
  String get dailyQuranReminder => '毎日のクルアーンリマインダー';

  @override
  String get dailyReminders => '毎日のリマインダー';

  @override
  String get dailyTasbih => '毎日のタスビーフ';

  @override
  String get dark => 'ダーク';

  @override
  String get dawn => '夜明け';

  @override
  String get debug => 'デバッグ';

  @override
  String get dhikr => 'ズィクル';

  @override
  String get dhikrActivity => 'ズィクルの記録';

  @override
  String get dhuAlHijjah => 'ズル・ヒッジャ';

  @override
  String get dhuAlQadah => 'ズル・カアダ';

  @override
  String get dhuhr => 'ズフル';

  @override
  String get direction => '方角';

  @override
  String get disableBatteryOptimization => 'バッテリー最適化を無効にする';

  @override
  String get disableOptimization => '最適化を無効にする';

  @override
  String get distance => '距離';

  @override
  String get e => '東';

  @override
  String get eGHasbunallah => '例：ハスブナッラー';

  @override
  String get east => '東';

  @override
  String get enableAutoStart => '自動起動を有効にする';

  @override
  String get enableNotifications => '通知を有効にする';

  @override
  String get notificationsEnabled => '通知はオンです';

  @override
  String get enableReminders => 'リマインダーを有効にする';

  @override
  String get english => '英語';

  @override
  String get enterYourName => 'お名前を入力';

  @override
  String get equipped => '使用中';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'より良いクルアーン体験に必要なすべてを。';

  @override
  String get fajr => 'ファジュル';

  @override
  String get feedback => 'フィードバック';

  @override
  String get first => '最初';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      '正確に測定するには、スマートフォンを水平に保ち、磁気を帯びた物から離してください。';

  @override
  String get free => '無料';

  @override
  String get fullBundle => 'フルバンドル';

  @override
  String get getAnAdFreeExperienceForever => '広告なしの体験をずっと';

  @override
  String get getRemindedToReadAndStayConsistent => 'リマインダーで読誦を習慣にしましょう。';

  @override
  String get getStarted => 'はじめる';

  @override
  String get gloryAndPraiseBeToAllah => 'アッラーに栄光と称賛あれ';

  @override
  String get gloryBeToAllah => 'アッラーに栄光あれ';

  @override
  String get gloryBeToAllahTheMagnificent => '偉大なるアッラーに栄光あれ';

  @override
  String get goToHome => 'ホームに戻る';

  @override
  String get goldenEngraved => 'ゴールド彫刻';

  @override
  String get greenJade => 'グリーンジェード';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'ハノイ、ベトナム';

  @override
  String get haptic => '振動';

  @override
  String get hasanatHub => 'ハサナートセンター';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'ハスビヤッラーフ・ラー・イラーハ・イッラー・フワ';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'ホーム';

  @override
  String get howYourDataIsHandled => 'データの取り扱いについて';

  @override
  String get iSeekForgivenessFromAllah => 'アッラーに赦しを乞います';

  @override
  String get iSeekRefugeInAllahFromTheAccursed => '呪われたシャイターンからアッラーに御加護を求めます';

  @override
  String get immediateAlerts => '即時アラート';

  @override
  String get inTheNameOfAllah => 'アッラーの御名において';

  @override
  String get indeedWeBelongToAllahAndToHim => '私たちはアッラーに属し、かれの御許に帰ります';

  @override
  String get innaLillahiWaInnaIlayhiRajiun => 'インナー・リッラーヒ・ワ・インナー・イライヒ・ラージウーン';

  @override
  String get isha => 'イシャー';

  @override
  String get jumadaAlAwwal => 'ジュマーダル・アウワル';

  @override
  String get jumadaAlThani => 'ジュマーダッ・サーニー';

  @override
  String get juz => 'ジュズ';

  @override
  String get juz2 => 'ジュズ';

  @override
  String get keepAdhanAlarmsReliable => 'アザーンのアラームを確実に';

  @override
  String get keepItUpYouReDoingGreat => 'その調子です！素晴らしい取り組みです。';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'アプリを閉じていてもアザーンを確実にお届けします。';

  @override
  String get laHawlaWaLaQuwwataIllaBillah => 'ラー・ハウラ・ワ・ラー・クッワタ・イッラー・ビッラー';

  @override
  String get laIlahaIllallah => 'ラー・イラーハ・イッラッラー';

  @override
  String get language => '言語';

  @override
  String get lapisLazuli => 'ラピスラズリ';

  @override
  String get last7Days => '過去7日間';

  @override
  String get later => '後で';

  @override
  String get letSBeginYourBeautifulJourneyWithThe => 'クルアーンとの美しい歩みを始めましょう。';

  @override
  String get letSPersonalizeYourExperience => 'あなたに合わせて\n設定しましょう';

  @override
  String get light => 'ライト';

  @override
  String get lightMode => 'ライトモード';

  @override
  String get listenToOrReadAnyAyahToday => '今日、アーヤを聴くか読む';

  @override
  String get locating => '位置情報を取得中...';

  @override
  String get location => '位置情報';

  @override
  String get locationPermissionsAreDenied => '位置情報の権限が拒否されています';

  @override
  String get locationPermissionsArePermanentlyDenied => '位置情報の権限が完全に拒否されています。';

  @override
  String get locationServicesAreDisabled => '位置情報サービスが無効です。';

  @override
  String get longestStreak => '最長の連続日数';

  @override
  String get maghrib => 'マグリブ';

  @override
  String get maybeLater => 'また今度';

  @override
  String get meccaSaudiArabia => 'マッカ、サウジアラビア';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => '主よ、お赦しと慈悲をお与えください';

  @override
  String get myLordIAmInNeedOfWhatever => '主よ、あなたが下される善を私は必要としています';

  @override
  String get myLordIncreaseMeInKnowledge => '主よ、私の知識を増してください';

  @override
  String get myLordMakeItEasyAndDoNot => '主よ、易しくし、難しくなさらないでください';

  @override
  String get n => '北';

  @override
  String get nameOptional => '名前（任意）';

  @override
  String get next => '次へ';

  @override
  String get nextDhikr => '次のズィクル';

  @override
  String get nextPrayer => '次の礼拝';

  @override
  String get night => '夜';

  @override
  String get nightEmeraldInterface => '夜のエメラルドの画面';

  @override
  String get noBookmarksYet => 'ブックマークはまだありません';

  @override
  String get noon => '正午';

  @override
  String get north => '北';

  @override
  String get northeast => '北東';

  @override
  String get northwest => '北西';

  @override
  String get notificationsAlarm => '通知とアラーム';

  @override
  String get notificationsForPrayerTimes => '礼拝時刻の通知';

  @override
  String get oAllahSendBlessingsUponMuhammad => 'アッラーよ、ムハンマドに祝福をお与えください';

  @override
  String get oEverLivingOSustainer => '永生者よ、万有を支えたもう御方よ';

  @override
  String get openAutoStart => '自動起動を開く';

  @override
  String get optimizeAdhanPerformance => 'アザーンの動作を最適化';

  @override
  String get ourLordGrantUsGoodInThisWorld => '主よ、現世で私たちに善をお与えください';

  @override
  String get page => 'ページ';

  @override
  String get pearl => 'パール';

  @override
  String get personalizeYourAdhanNotifications => 'アザーン通知をカスタマイズ';

  @override
  String get praiseBeToAllahLordOfTheWorlds => '万有の主アッラーに称賛あれ';

  @override
  String get prayerAlarms => '礼拝アラーム';

  @override
  String get prayerSchedule => '礼拝スケジュール';

  @override
  String get prayerTimeNotifications => '礼拝時刻の通知';

  @override
  String get prayerTimesAreLoading => '礼拝時刻を読み込んでいます';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      '礼拝時刻、キブラ、クルアーン読誦、タスビーフを1つの毎日の相棒に。';

  @override
  String get prayerQuranQibla => '礼拝 • クルアーン • キブラ';

  @override
  String get premiumThemes => 'プレミアムテーマ';

  @override
  String get preparingYourSpiritualJourney => '信仰の歩みを準備しています...';

  @override
  String get previousDhikr => '前のズィクル';

  @override
  String get privacyChoices => 'プライバシーの選択';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get qibla => 'キブラ';

  @override
  String get qiblaFinder => 'キブラコンパス';

  @override
  String get qiblaMap => 'キブラマップ';

  @override
  String get quran => 'クルアーン';

  @override
  String get quranPlayback => 'クルアーン再生';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro は礼拝時刻、キブラ、クルアーン読誦、タスビーフを1つのシンプルな毎日の相棒にまとめます。';

  @override
  String get quranProPreferences => 'Quran Pro の設定';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro は初期設定と進捗の情報をこの端末内に保存します。安定性と品質の向上のために分析情報を利用する場合があります。';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro はタスビーフの進捗をこの端末内に保存します。アプリの安定性と品質の向上のために分析情報を利用する場合があります。';

  @override
  String get quranRecitation => 'クルアーン読誦';

  @override
  String get rabbanaAtinaFidDunyaHasanah => 'ラッバナー・アーティナー・フィッドゥンヤー・ハサナ';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'ラッビ・インニー・リマー・アンザルタ・イライヤ・ミン・ハイリン・ファキール';

  @override
  String get rabbiYassirWaLaTuassir => 'ラッビ・ヤッシル・ワ・ラー・トゥアッシル';

  @override
  String get rabbiZidniIlma => 'ラッビ・ズィドニー・イルマー';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'ラッビグフィル・ワルハム・ワ・アンタ・ハイルッ・ラーヒミーン';

  @override
  String get rabiAlAwwal => 'ラビーウル・アウワル';

  @override
  String get rabiAlThani => 'ラビーウッ・サーニー';

  @override
  String get rateApp => 'アプリを評価';

  @override
  String get rateQuranPro => 'Quran Pro を評価';

  @override
  String get readListen => '読む・聴く';

  @override
  String get readTheQuranWithBeautifulRecitations => '美しい読誦とともにクルアーンを読みましょう。';

  @override
  String get recent => '最近';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Xiaomi、Oppo、Vivo、Huawei で推奨';

  @override
  String get redCarnelian => 'レッドカーネリアン';

  @override
  String get remindMeAt => '通知する時刻';

  @override
  String get removeAds => '広告を非表示';

  @override
  String get requestingLocationPermission => '位置情報の権限を要求中...';

  @override
  String get reset => 'リセット';

  @override
  String get retry => '再試行';

  @override
  String get returnToCompass => 'コンパスに戻る';

  @override
  String get s => '南';

  @override
  String get save => '保存';

  @override
  String get saveGoal => '目標を保存';

  @override
  String get searchSurahNumberArabic => 'スーラ、番号、アラビア語で検索...';

  @override
  String get searchSurah => 'スーラを検索...';

  @override
  String get selectLanguage => '言語を選択';

  @override
  String get selectTheThemeYouLike => 'お好みのテーマを選択';

  @override
  String get selectYourBead => 'ビーズを選択';

  @override
  String get shop => 'ショップ';

  @override
  String get shopCustomization => 'ショップとカスタマイズ';

  @override
  String get sound => 'サウンド';

  @override
  String get south => '南';

  @override
  String get southeast => '南東';

  @override
  String get southwest => '南西';

  @override
  String get specialOccasionsAndMore => '特別な行事など';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'ストア評価は正式公開の準備が整い次第ご利用いただけます。';

  @override
  String get subhanallahiWaBihamdihi => 'スブハーナッラーヒ・ワ・ビハムディヒ';

  @override
  String get subhanallahilAzim => 'スブハーナッラーヒル・アズィーム';

  @override
  String get sunset => '日没';

  @override
  String get supportQuranProOnTheStore => 'ストアで Quran Pro を応援';

  @override
  String get surah => 'スーラ';

  @override
  String get tasbih => 'タスビーフ';

  @override
  String get tasbihSettings => 'タスビーフ設定';

  @override
  String get tellUsWhatToImprove => '改善点をお聞かせください';

  @override
  String get termsOfUse => '利用規約';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Quran Pro をご利用いただきありがとうございます。ストア評価は正式公開の準備が整い次第ご利用いただけます。';

  @override
  String get thereIsNoDeityExceptAllah => 'アッラーのほかに神はない';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough => 'アッラーによるほか、力も権威もない';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'リマインダーの最適化と進捗の記録に役立ちます。';

  @override
  String get tigerSEye => 'タイガーアイ';

  @override
  String get today => '今日';

  @override
  String get total => '合計';

  @override
  String get totalHasanat => 'ハサナート合計';

  @override
  String get trackProgress => '進捗を記録';

  @override
  String get trackYourReadingAndAchievements => '読誦と達成を記録しましょう。';

  @override
  String get tryAgain => '再試行';

  @override
  String get undo => '元に戻す';

  @override
  String get unlockAllAppThemesAndCustomizations => 'すべてのテーマとカスタマイズを解放';

  @override
  String get usageGuidelines => 'ご利用のガイドライン';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Quran Pro は個人の礼拝、学び、日々のイスラームの実践のために敬意をもってご利用ください。';

  @override
  String get viewAll => 'すべて表示';

  @override
  String get w => '西';

  @override
  String get welcome => 'ようこそ';

  @override
  String get west => '西';

  @override
  String get yaHayyuYaQayyum => 'ヤー・ハイユ・ヤー・カイユーム';

  @override
  String get youReAllSet => '準備完了！';

  @override
  String get yourProgress => 'あなたの進捗';

  @override
  String get continueLabel => '続ける';

  @override
  String get amethyst => 'アメジスト';

  @override
  String get indonesian => 'インドネシア語';

  @override
  String get turkish => 'トルコ語';

  @override
  String get vietnamese => 'ベトナム語';

  @override
  String get turquoise => 'ターコイズ';

  @override
  String get wood => 'ウッド';

  @override
  String get left => '残り';

  @override
  String get stayInspiredOnYourHomeScreen => 'ホーム画面でインスピレーションを。';

  @override
  String get settings => '設定';

  @override
  String get rounds => '周回';

  @override
  String get prayerRemindersFullScreenAlarm => '礼拝リマインダーと全画面アラーム';

  @override
  String get holyMessage => '毎日のリマインダー';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'アプリの設定をひとつにまとめて';

  @override
  String get aboutQuranProDescription =>
      '礼拝時刻、キブラ、Quran の読書、タスビーフを一つにまとめた毎日の相棒。';

  @override
  String get feedbackDescription =>
      'support@quranpro.app までご意見をお送りください。いただいた提案は、礼拝、Quran、キブラ、タスビーフの改善に役立ちます。';

  @override
  String get stopAudio => '音声を停止';

  @override
  String get previousAyah => '前のアーヤ';

  @override
  String get nextAyah => '次のアーヤ';

  @override
  String get reminderRing => '音あり';

  @override
  String get reminderVibrate => 'バイブのみ';

  @override
  String get reminderSilent => 'オフ';

  @override
  String get darkMode => 'ダークモード';

  @override
  String get unlimited => '無制限';

  @override
  String get skip => 'スキップ';

  @override
  String get productUnavailableFriendly => 'この商品は現在ご利用いただけません。後でもう一度お試しください。';

  @override
  String get restorePurchases => '購入を復元';

  @override
  String get calibratingCompass => '調整中… スマートフォンを8の字に動かしてください';

  @override
  String get estimatedLocation => '推定位置';

  @override
  String get exploreMore => '探索';

  @override
  String get dailyToolkit => '毎日のイスラムツール';

  @override
  String get toolkitMore => 'もっと見る';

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
  String get namesOfAllah => 'アッラーの99の御名';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => '名前や意味を検索';

  @override
  String get noNamesFound => '名前が見つかりません';

  @override
  String get islamicCalendar => 'イスラム暦';

  @override
  String get hijriCalendarSubtitle => 'Hijri の日付とイスラムの行事';

  @override
  String get upcomingIslamicEvents => '今後の行事';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日後',
      one: '明日',
      zero: '今日',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'イスラム暦の新年';

  @override
  String get eventAshura => 'アーシューラーの日';

  @override
  String get eventMawlid => '預言者生誕祭 (マウリド)';

  @override
  String get eventIsraMiraj => 'イスラーとミウラージュ';

  @override
  String get eventMidShaban => 'シャーバーン中日';

  @override
  String get eventRamadanStart => 'Ramadan の始まり';

  @override
  String get eventLaylatAlQadr => 'ライラトゥル・カドル';

  @override
  String get eventEidAlFitr => 'イード・アル＝フィトル';

  @override
  String get eventArafah => 'アラファの日';

  @override
  String get eventEidAlAdha => 'イード・アル＝アドハー';

  @override
  String get hijriDateNote =>
      'Hijri の日付は計算(ウンム・アル＝クラー)によるもので、お住まいの地域の新月観測と1日ずれることがあります。';

  @override
  String get calendarHijri => 'ヒジュラ暦';

  @override
  String get calendarGregorian => '西暦';

  @override
  String get holyMessageText1 =>
      'あなた方のうち最も優れているのは、最も良い振る舞いと人柄を持つ者です。(Sahih Bukhari)';

  @override
  String get holyMessageText2 => 'アッラーはあなた方の外見や財産ではなく、心と行いをご覧になります。(Muslim)';

  @override
  String get holyMessageText3 => 'アッラーに最も愛される行いは、たとえ小さくても最も継続されるものです。(Bukhari)';

  @override
  String get holyMessageText4 => '優しさは信仰の証であり、優しさのない者には信仰がありません。(Muslim)';

  @override
  String get holyMessageText5 => '良い言葉を話すか、黙っていなさい。(Bukhari)';

  @override
  String get aboutTagline => '礼拝、Quran、アッラーを想起するための毎日の相棒。';

  @override
  String get aboutFeaturesTitle => '主な機能';

  @override
  String get aboutFeaturePrayerTitle => '礼拝時刻と Adhan';

  @override
  String get aboutFeaturePrayerBody => '現在地に合わせた正確な時刻と、全画面の Adhan アラーム。';

  @override
  String get aboutFeatureQiblaTitle => 'キブラの方角';

  @override
  String get aboutFeatureQiblaBody => 'どこにいてもカアバの方向を指すコンパス。';

  @override
  String get aboutFeatureQuranTitle => 'Quran を読む';

  @override
  String get aboutFeatureQuranBody => '全114スーラを収録。しおりで続きからすぐ再開できます。';

  @override
  String get aboutFeatureTasbihTitle => 'デジタルタスビーフ';

  @override
  String get aboutFeatureTasbihBody => 'ワンタップでズィクルを数えます。';

  @override
  String get aboutFeatureNamesTitle => '99の御名とイスラム暦';

  @override
  String get aboutFeatureNamesBody => 'Asma ul-Husna、Hijri の日付、イスラムの祝日。';

  @override
  String get aboutFeatureReminderTitle => '毎日のリマインダーと連続記録';

  @override
  String get aboutFeatureReminderBody => '毎日のハディースと、続ける力になる連続記録。';

  @override
  String get prayerTracker => '礼拝トラッカー';

  @override
  String get prayerTrackerSubtitle => '礼拝を終えたら記録しましょう';

  @override
  String prayedToday(int count) {
    return '今日 $count/5 回礼拝';
  }

  @override
  String markAsPrayed(String prayer) {
    return '$prayer を礼拝済みにする';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer の時刻はまだ始まっていません';
  }

  @override
  String get tapTimelineToMark => '礼拝時間をタップして記録';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer を礼拝済みにしました (+10 ハサナート)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日連続',
      one: '1日連続',
      zero: 'まだ連続記録なし',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => '達成率';

  @override
  String get totalPrayersLogged => '記録した礼拝';

  @override
  String get todayPrayers => '今日';

  @override
  String get fullDayStreakHint => '連続記録は、5回すべての礼拝を記録した日を数えます。';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle => '広告に邪魔されず、礼拝に集中できます。';

  @override
  String get paywallChoosePlan => 'プランを選択';

  @override
  String paywallContinue(String price) {
    return '続ける · $price';
  }

  @override
  String get paywallOneTimeNote => '一回払いです。サブスクリプションではありません。';

  @override
  String get paywallBenefitNoAds => 'すべての画面で広告なし';

  @override
  String get paywallBenefitFocus => '中断されずに Quran を読み礼拝できます';

  @override
  String get paywallBenefitLifetime => '一度の購入でずっと利用可能';

  @override
  String get paywallBenefitSupport => 'Quran Pro の今後のアップデートを支援';

  @override
  String get paywallLifetime => '買い切り';

  @override
  String get periodModeTitle => '生理モード';

  @override
  String get periodModeOff => '礼拝しない日は記録を一時停止します。連続記録は維持されます。';

  @override
  String periodModeOn(String date) {
    return '$date からオン。この期間は連続記録が途切れません。';
  }

  @override
  String get periodExcusedDay => '免除';

  @override
  String get periodLongPressHint => '日付を長押しすると免除日として記録できます。';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      '今日は金曜日です。Jumu\'ah の準備をして、Surah Al-Kahf を読みましょう。';

  @override
  String get fridayReminderSetting => '金曜日のリマインダー';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah と Surah Al-Kahf、金曜 10:00';

  @override
  String get azkarMorning => '朝の Azkar';

  @override
  String get azkarEvening => '夕方の Azkar';

  @override
  String get azkarMorningReminderBody => '朝の唱念で一日を始めましょう。';

  @override
  String get azkarEveningReminderBody => '夕方の唱念の時間です。';

  @override
  String get azkarReminderSetting => 'Azkar リマインダー';

  @override
  String get azkarReminderSettingSubtitle => '朝 7:00 と夕方 17:00';

  @override
  String get islamicRemindersChannel => 'イスラムのリマインダー';

  @override
  String get addHomeWidget => 'ホーム画面にウィジェットを追加';

  @override
  String get addHomeWidgetSubtitle => '次の礼拝とカウントダウンをひと目で確認';

  @override
  String get addHomeWidgetUnsupported =>
      'お使いのランチャーでは、アプリからウィジェットを追加できません。ホーム画面を長押しして「ウィジェット」を開き、Quran Pro を選んでください。';

  @override
  String get countdownNotification => '通知でカウントダウン';

  @override
  String get countdownNotificationSubtitle => '次の礼拝と残り時間を通知バーに表示し続けます';

  @override
  String get azkarTitle => 'Dua と Azkar';

  @override
  String get azkarSubtitle => 'Hisn al-Muslim からの毎日の唱念';

  @override
  String azkarCount(int count) {
    return '$count 件の Azkar';
  }

  @override
  String azkarRepeat(int count) {
    return '$count回 繰り返す';
  }

  @override
  String get azkarTapToCount => 'カードをタップして数える';

  @override
  String get azkarDone => '完了';

  @override
  String get azkarAllDone => 'すべて完了しました。アッラーがあなたからお受け入れくださいますように。';

  @override
  String get azkarReset => '最初からやり直す';

  @override
  String azkarSource(String source) {
    return '出典: $source';
  }

  @override
  String get azkarCatMorning => '朝';

  @override
  String get azkarCatEvening => '夕方';

  @override
  String get azkarCatAfterPrayer => '礼拝の後';

  @override
  String get azkarCatSleep => '就寝前';

  @override
  String get azkarCatWaking => '起床時';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'モスク';

  @override
  String get azkarCatHome => '外出と帰宅';

  @override
  String get azkarCatFood => '食事';

  @override
  String get azkarCatTravel => '旅行';

  @override
  String get azkarCatDistress => '不安と苦難';

  @override
  String get azkarCatForgiveness => '赦しを乞う';

  @override
  String get azkarCatPraise => 'アッラーを讃える';

  @override
  String get widgetPromptTitle => 'ホーム画面で礼拝時刻を確認';

  @override
  String get widgetPromptBody => 'アプリを開かずに、次の礼拝とリアルタイムのカウントダウンを確認できます。';

  @override
  String get widgetPromptAdd => 'ウィジェットを追加';

  @override
  String get widgetPromptLater => 'あとで';

  @override
  String get khatmTitle => 'Khatm プランナー';

  @override
  String get khatmSubtitle => '予定通りに Quran をすべて読み終える';

  @override
  String get khatmChoosePlan => 'Quran を読み終えるまで';

  @override
  String khatmDays(int days) {
    return '$days日';
  }

  @override
  String get khatmStart => 'プランを開始';

  @override
  String get khatmToday => '今日の読書';

  @override
  String khatmPages(int from, int to) {
    return '$from – $to ページ';
  }

  @override
  String get khatmMarkDone => '今日の分を読みました';

  @override
  String get khatmTodayDone => '今日の分は完了です';

  @override
  String khatmProgress(int page) {
    return '$page / 604 ページ';
  }

  @override
  String khatmDaysLeft(int days) {
    return '残り $days 日';
  }

  @override
  String get khatmCurrentPage => '読了ページ';

  @override
  String get khatmFinished => 'Quran を読み終えました！アッラーがお受け入れくださいますように。';

  @override
  String get khatmStartAgain => '新しい Khatm を始める';

  @override
  String khatmCompleted(int count) {
    return '完了した Khatm: $count';
  }

  @override
  String get khatmChangePlan => 'プランを変更';

  @override
  String get qadaTitle => 'Qada 礼拝';

  @override
  String get qadaSubtitle => '逃した礼拝を記録して償う';

  @override
  String qadaOwedTotal(int count) {
    return '償う礼拝: $count 回';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count 回 償い済み';
  }

  @override
  String get qadaMakeUp => '1回償った';

  @override
  String get qadaEstimate => '逃した日数を追加';

  @override
  String get qadaEstimateHint => '1日につき各礼拝を1回ずつ追加します';

  @override
  String get qadaDaysField => '日数';

  @override
  String get qadaAdd => '追加';

  @override
  String khatmPerDay(int pages) {
    return '1日あたり約 $pages ページ';
  }

  @override
  String get zakatTitle => 'Zakat 計算機';

  @override
  String get zakatSubtitle => 'nisab を超える貯蓄の2.5%';

  @override
  String get zakatAssets => '所有する資産';

  @override
  String get zakatCash => '現金と銀行残高';

  @override
  String get zakatGoldGrams => '金 (グラム)';

  @override
  String get zakatSilverGrams => '銀 (グラム)';

  @override
  String get zakatInvestments => '投資と商品在庫';

  @override
  String get zakatReceivables => '貸しているお金';

  @override
  String get zakatDebts => '支払期限が来ている負債';

  @override
  String get zakatPrices => '本日の価格 (1グラムあたり)';

  @override
  String get zakatGoldPrice => '金の価格';

  @override
  String get zakatSilverPrice => '銀の価格';

  @override
  String get zakatNisabBasis => 'nisab の基準';

  @override
  String get zakatGoldNisab => '金 (85 g)';

  @override
  String get zakatSilverNisab => '銀 (595 g)';

  @override
  String get zakatNetWealth => 'Zakat 対象財産';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => '納めるべき Zakat';

  @override
  String get zakatBelowNisab => 'nisab 未満: Zakat は不要です。';

  @override
  String get zakatNeedPrice => 'nisab を計算するには、金または銀の価格を入力してください。';

  @override
  String get zakatDisclaimer => 'Zakat は太陰暦で丸1年所有した財産に課されます。特別な場合は学者にご相談ください。';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor、Iftar、そして断食の記録';

  @override
  String ramadanDaysUntil(int days) {
    return 'Ramadan まであと $days 日';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Ramadan $day 日目';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor 終了';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Iftar まで';

  @override
  String get ramadanUntilSuhoor => 'Suhoor 終了まで';

  @override
  String get ramadanFastLog => '私の断食';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total 日 断食';
  }

  @override
  String get ramadanFastHint => '日をタップして断食済みにします。';

  @override
  String get ramadanSuhoorReminder => 'Suhoor リマインダー';

  @override
  String get ramadanSuhoorReminderSubtitle => 'Ramadan 期間中、Fajr の45分前';

  @override
  String get ramadanSuhoorNotificationTitle => 'Suhoor の時間です';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr は $time です。それまでに食事をとってください。';
  }

  @override
  String get ramadanNeedLocation => 'Suhoor と Iftar には礼拝時刻が必要です。';

  @override
  String get ramadanDuaIftar => 'Iftar の Dua';

  @override
  String get azkarCatIftar => '断食明け';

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
  String get verseOfTheDay => '今日のアーヤ';

  @override
  String get shortcutsNow => 'いまのうちに';

  @override
  String get shortcutKhatmToday => '今日の Quran 読書';

  @override
  String get shortcutStartKhatm => 'Khatm を計画する';

  @override
  String get hifzTitle => '暗記';

  @override
  String get hifzSubtitle => 'アーヤを覚えるまで繰り返します';

  @override
  String hifzRange(int from, int to) {
    return 'アーヤ $from – $to';
  }

  @override
  String get hifzRepeatEach => '各アーヤを繰り返す';

  @override
  String get hifzRounds => '範囲全体を繰り返す';

  @override
  String get hifzEndless => '止めるまで';

  @override
  String get hifzHideText => 'アラビア語のテキストを隠す';

  @override
  String get hifzHideTextHint => 'アーヤをタップして確認';

  @override
  String get hifzStart => '暗記を開始';

  @override
  String get hifzStop => '停止';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'アーヤ $ayah · $rep/$reps · $round周目';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Wudu と Salah のガイド';

  @override
  String get guideSubtitle => 'ステップごとに';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      '一般的なスンニ派の作法に基づいています。法学派によって細部が異なることがあります。教わったとおりに行ってください。';

  @override
  String guideStep(int n) {
    return 'ステップ $n';
  }

  @override
  String get wudu1T => '意図と Bismillah';

  @override
  String get wudu1B => '心の中で Wudu を行う意図をし、Bismillah と唱えます。';

  @override
  String get wudu2T => '両手を洗う';

  @override
  String get wudu2B => '両手を手首まで3回洗います。指の間も洗います。';

  @override
  String get wudu3T => '口をすすぐ';

  @override
  String get wudu3B => '口に水を含み、ゆすいで吐き出します。3回行います。';

  @override
  String get wudu4T => '鼻をすすぐ';

  @override
  String get wudu4B => '右手で水を鼻に吸い込み、左手でかみ出します。3回行います。';

  @override
  String get wudu5T => '顔を洗う';

  @override
  String get wudu5B => '額の生え際からあごまで、耳から耳まで、顔全体を3回洗います。';

  @override
  String get wudu6T => '両腕を洗う';

  @override
  String get wudu6B => '右腕を指先から肘まで(肘を含む)3回洗い、次に左腕も同様に洗います。';

  @override
  String get wudu7T => '頭を拭く';

  @override
  String get wudu7B => '濡れた手で、頭を前から後ろへ、また前へと1回拭きます。';

  @override
  String get wudu8T => '耳を拭く';

  @override
  String get wudu8B => '人差し指で耳の内側を、親指で耳の裏を、1回拭きます。';

  @override
  String get wudu9T => '両足を洗う';

  @override
  String get wudu9B => '右足をくるぶしまで(くるぶしを含む)3回洗い、足の指の間も洗います。次に左足も同様に洗います。';

  @override
  String get wudu10T => 'Wudu の後の Dua';

  @override
  String get wudu10B => '証言の言葉を唱え、アッラーに清めていただけるよう願います。';

  @override
  String get salah1T => 'キブラの方を向く';

  @override
  String get salah1B => 'Wudu をした状態でキブラに向かって立ち、心の中で礼拝の意図をします。';

  @override
  String get salah2T => '開始の Takbir';

  @override
  String get salah2B => '両手を上げて Allahu Akbar と唱え、礼拝を始めます。';

  @override
  String get salah3T => '立位と朗誦';

  @override
  String get salah3B =>
      '右手を左手の上に置きます。Surah Al-Fatiha を朗誦し、続けて別のスーラまたはいくつかのアーヤを朗誦します。';

  @override
  String get salah4T => 'お辞儀 (rukoo)';

  @override
  String get salah4B => 'Allahu Akbar と唱え、背筋を伸ばし、手を膝に置いてお辞儀をします。';

  @override
  String get salah5T => 'Rukoo から起き上がる';

  @override
  String get salah5B => '最初の句を唱えながら立ち上がり、まっすぐ立ってから2つ目の句を唱えます。';

  @override
  String get salah6T => '平伏 (sujood)';

  @override
  String get salah6B => 'Allahu Akbar と唱え、額と鼻、両手のひら、両膝、足の指を地面につけて平伏します。';

  @override
  String get salah7T => '二つの平伏の間の座位';

  @override
  String get salah7B =>
      'Allahu Akbar と唱えて少し座り、同じように2回目の sujood をします。これで1 rak\'ah が完了です。';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B => '2 rak\'ah ごとに座り、Tashahhud を唱えます。';

  @override
  String get salah9T => '預言者への祝福';

  @override
  String get salah9B => '最後の座位で、Tashahhud の後に預言者ﷺへの祝福を唱えます。';

  @override
  String get salah10T => '終わりの Salam';

  @override
  String get salah10B =>
      '顔を右、次に左へ向け、それぞれ As-salamu alaykum wa rahmatullah と唱えます。';

  @override
  String get salahRakahs =>
      '義務の rak\'ah 数: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayerを完了';
  }

  @override
  String get prayerDoneAccept => 'アッラーがあなたの礼拝を受け入れられますように';

  @override
  String prayerDoneToday(int count) {
    return '今日：$count/5 回の礼拝';
  }

  @override
  String get prayerDoneAllFive => '今日の5回の礼拝をすべて完了しました！';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count ハサナート';
  }

  @override
  String get prayerDoneContinue => '続ける';

  @override
  String get prayerDoneDouble => 'x2 · 広告を見る';

  @override
  String get prayerDoneDoubled => '2倍になりました！';

  @override
  String get alarmStop => '停止';

  @override
  String get alarmSwipeHint => '上または下にスワイプして停止';

  @override
  String get alarmOpenApp => 'アプリを開く';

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
  String get splashAdsNotice => 'この操作には広告が含まれる場合があります';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return '$fajrの後と$asrの後';
  }

  @override
  String get azkarDoneToday => '本日完了';

  @override
  String get skinsTitle => 'スキン';

  @override
  String get skinsSettingsSubtitle => 'アプリのスキンとタスビーフの珠';

  @override
  String get skinsTabApp => 'アプリのスキン';

  @override
  String get skinsTabBeads => 'タスビーフの珠';

  @override
  String get skinEmerald => 'エメラルド';

  @override
  String get skinEmeraldDesc => '深いエメラルドにやわらかな金';

  @override
  String get skinDesert => '砂漠の黄昏';

  @override
  String get skinDesertDesc => '温かな砂、琥珀色の光、砂丘';

  @override
  String get skinMedina => 'メディナの夜';

  @override
  String get skinMedinaDesc => '真夜中のインディゴ、三日月と星';

  @override
  String get skinAndalus => 'アンダルスのルビー';

  @override
  String get skinAndalusDesc => '馬蹄形アーチの下のバーガンディとローズゴールド';

  @override
  String get skinIsfahan => 'イスファハンのタイル';

  @override
  String get skinIsfahanDesc => '八角星をあしらったターコイズのタイル';

  @override
  String get skinAmethyst => 'アメジスト';

  @override
  String get skinAmethystDesc => '重なり合う円をあしらった紫の夜';

  @override
  String get skinOnyxGold => 'オニキス＆ゴールド';

  @override
  String get skinOnyxGoldDesc => '漆黒、純金の格子とフレーム';

  @override
  String get skinRamadan => 'ラマダンの夜';

  @override
  String get skinRamadanDesc => 'ロイヤルブルー、金のランタン、ドームと三日月';

  @override
  String get beadWood => '沈香';

  @override
  String get beadJade => '緑の翡翠';

  @override
  String get beadOnyx => '黒オニキス';

  @override
  String get beadLapis => 'ラピスラズリ';

  @override
  String get beadCarnelian => '赤いカーネリアン';

  @override
  String get beadPearl => '真珠';

  @override
  String get beadAmethyst => 'アメジスト';

  @override
  String get beadTurquoise => 'ターコイズ';

  @override
  String get beadTigersEye => 'タイガーアイ';

  @override
  String get beadGolden => '金の透かし細工';

  @override
  String get skinInUse => '使用中';

  @override
  String get skinApply => '適用';

  @override
  String get skinFree => '無料';

  @override
  String get skinLocked => 'ロック中';

  @override
  String skinUnlockHasanat(String count) {
    return '$count Hasanatに到達';
  }

  @override
  String beadUnlockDhikr(String count) {
    return '$count回のズィクルに到達';
  }

  @override
  String get skinWatchAd => '広告を見る：3日間お試し';

  @override
  String get skinPremiumOnly => 'Premium限定';

  @override
  String get skinGetPremium => 'Premiumで永久にアンロック';

  @override
  String get skinAdNotReady => '広告の準備ができていません。しばらくしてからもう一度お試しください。';

  @override
  String skinUnlockedToast(String name) {
    return '$nameをアンロックしました！';
  }

  @override
  String skinYourHasanat(String count) {
    return 'あなたのHasanat：$count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'あなたのズィクル：$count';
  }

  @override
  String get skinChooseBeads => '珠を選ぶ';

  @override
  String skinTrialLeft(String time) {
    return 'お試し・残り$time';
  }

  @override
  String skinTrialToast(String name) {
    return '$nameを3日間アンロックしました';
  }

  @override
  String get skinRamadanFreeHint => '毎年ラマダンは無料';

  @override
  String get skinsTabFrames => 'フレーム';

  @override
  String get frameHint => 'スーラのタイトルを囲むフレーム。すべて無料。';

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
  String get frameNone => 'フレームなし';

  @override
  String get frameCartouche => 'カルトゥーシュ';

  @override
  String get frameClassic => 'クラシックゴールド';

  @override
  String get frameMihrab => 'ミフラーブのアーチ';

  @override
  String get frameOttoman => 'オスマン';

  @override
  String get frameStar => '星形の端';

  @override
  String get frameVine => 'つる草模様';

  @override
  String get frameBeads => '真珠の縁取り';

  @override
  String get frameRoyal => '王冠';

  @override
  String get notificationPermissionNeeded => 'このリマインダーを受け取るには、設定で通知を許可してください。';

  @override
  String skinLaunchTrialBanner(String time) {
    return '新しいテーマと数珠：7日間すべて無料でお試し。残り$time';
  }

  @override
  String get newBadge => 'NEW';

  @override
  String get iapSuccessTitle => '購入が完了しました';

  @override
  String iapSuccessBody(String product) {
    return '$productをご利用いただけます。アプリを応援していただきありがとうございます！';
  }

  @override
  String get iapRestoredTitle => '購入を復元しました';

  @override
  String iapRestoredBody(String product) {
    return '$productがこのデバイスで再び有効になりました。';
  }

  @override
  String get iapFailedTitle => '購入できませんでした';

  @override
  String get iapFailedBody => '請求は発生していません。接続とお支払い方法を確認して、もう一度お試しください。';

  @override
  String get iapUnlockSkins => 'すべてのテーマとタスビーフのビーズを解放';

  @override
  String get iapChooseTheme => 'テーマを選ぶ';

  @override
  String get hifzGuide => 'ここをタップして暗記：アーヤを繰り返し、文字を隠して自分を確かめましょう';

  @override
  String get gotIt => 'わかりました';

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
  String get alarmVibrateOnly => 'この礼拝はバイブのみ';

  @override
  String get prayerAlertQuestion => '礼拝時刻の通知方法は？';

  @override
  String get prayerAlertAdhan => 'アザーン';

  @override
  String get prayerAlertChangeLater => 'ホーム画面で礼拝ごとに変更できます。';

  @override
  String get inviteFriends => '友達を招待';

  @override
  String inviteFriendsSubtitle(int points) {
    return '招待した日は毎日$pointsポイント獲得';
  }

  @override
  String get inviteSheetTitle => '友達を招待してポイントを獲得';

  @override
  String get inviteRewardYou => 'あなた：1日1回';

  @override
  String get inviteRewardFriend => '友達：インストール時';

  @override
  String get inviteDoneToday => '本日分は受け取り済み。また明日どうぞ';

  @override
  String get inviteSheetBody =>
      'Quran Pro をシェアして、友達が礼拝を逃さないようにしましょう。ポイントでテーマやタスビーフの玉を解放できます。';

  @override
  String get inviteShareButton => '招待リンクをシェア';

  @override
  String inviteShareMessage(int points, String link) {
    return 'アッサラーム・アライクム！礼拝時刻、アザーン、キブラ、クルアーンに Quran Pro を使っています。私のリンクからインストールすると $points ポイントが無料でもらえます：$link';
  }

  @override
  String get inviteWelcomeTitle => '友達からのウェルカムギフト';

  @override
  String get pointsTaskInvite => '友達を招待する';

  @override
  String get appNewsSetting => 'アプリのお知らせ';

  @override
  String get appNewsSettingSubtitle => 'アプリの更新情報とときどきのリマインダー';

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
