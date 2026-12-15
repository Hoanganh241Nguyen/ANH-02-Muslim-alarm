import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:geolocator/geolocator.dart' show Geolocator;

import '../services/link_opener.dart';
import '../../language/generated/app_localizations.dart';
import '../constants/app_icons.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../constants/app_colors.dart';
import '../theme/app_typography.dart';
import '../prayer_alarm/prayer_alarm_service.dart';
import '../services/alarm_health.dart';
import '../services/analytics_service.dart';
import '../services/battery_service.dart';
import '../services/daily_goal_reminder_service.dart';
import '../services/notification_service.dart';
import '../services/islamic_reminders_service.dart';
import '../services/home_widget_service.dart';
import '../../features/onboarding/presentation/pages/onboarding_gate.dart';
import '../../features/shop/presentation/pages/shop_page.dart';
import '../../language/app_language_options.dart';
import 'app_bar_scroll_hide.dart';
import 'issue_badge.dart';
import 'base_app_bar.dart';
import 'tool_page.dart';
import '../../features/skins/presentation/pages/skin_page.dart';
import '../../features/troubleshoot/troubleshoot_page.dart';
import '../../features/debug/remote_config_debug_page.dart';
import '../services/premium_service.dart';
import '../services/push_service.dart';
import '../services/reward_points_service.dart';
import '../services/invite_service.dart';
import 'invite_friends_sheet.dart';
import '../ads/ads_service.dart';
import '../ads/consent_service.dart';
import '../offline/offline_gate.dart';
import '../offline/offline_guard.dart';
import 'app_icon.dart';
import 'scroll_fade.dart';

class AppSettingsButton extends StatelessWidget {
  const AppSettingsButton({super.key, this.onTap, this.tooltip = 'Premium'});

  final VoidCallback? onTap;
  final String tooltip;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<bool>(
    valueListenable: PremiumService.instance.active,
    // Bought: nothing left to sell, so the button goes.
    builder: (context, premium, _) =>
        premium ? const SizedBox.shrink() : _buildButton(context),
  );

  Widget _buildButton(BuildContext context) {
    // The gold and the badge of every other Premium button in the app.
    return Tooltip(
      message: tooltip,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF8DF9B), Color(0xFFDDB155)],
          ),
          border: Border.all(color: const Color(0xFFFFF0C7)),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFDDB155).withValues(alpha: .35),
              blurRadius: 12,
            ),
          ],
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap ?? () => _openPaywall(context),
            child: SizedBox(
              width: 42,
              height: 42,
              child: AppIcon(
                Icons.workspace_premium_rounded,
                size: 24,
                color: AppColors.darkBackground,
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _openPaywall(BuildContext context) {
    AnalyticsService().trackButtonTap('premium', 'open_paywall');
    Navigator.of(
      context,
    ).push<void>(MaterialPageRoute(builder: (_) => const ShopPage()));
  }
}

class AppSettingsSheet extends StatelessWidget {
  const AppSettingsSheet({super.key, this.showBackButton = true});

  static final Uri _privacyPolicyUrl = Uri.parse(
    'https://doc-hosting.flycricket.io/quran-pro-al-quran-majeed-privacy-policy/4062bb6b-a5cc-46a1-82dd-b72b9490d794/privacy',
  );
  static final Uri _termsOfUseUrl = Uri.parse(
    'https://doc-hosting.flycricket.io/quran-pro-al-quran-majeed-terms-of-use/7b4c7176-acbe-45ea-9c76-1e413b8d6481/terms',
  );
  static const _playStorePackage = 'com.hastudio.quran.pro';
  static final Uri _playStoreAppUrl = Uri.parse(
    'market://details?id=$_playStorePackage',
  );
  static final Uri _playStoreWebUrl = Uri.parse(
    'https://play.google.com/store/apps/details?id=$_playStorePackage',
  );

  final bool showBackButton;

  static Future<void> show(BuildContext context) {
    AnalyticsService().trackButtonTap('main_settings', 'open');
    return Navigator.of(
      context,
    ).push<void>(MaterialPageRoute(builder: (_) => const AppSettingsSheet()));
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final text = isDark ? Colors.white : AppColors.ink;
    final muted = text.withValues(alpha: .58);

    return AppBarScrollHide(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Stack(
          fit: StackFit.expand,
          children: [
            const AppBackground(),
            SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
                    child: AppTopBar(
                      title: AppLocalizations.of(context).settings,
                      leading: showBackButton ? const AppBackButton() : null,
                      padding: EdgeInsets.zero,
                      titleColor: text,
                    ),
                  ),
                  Expanded(
                    child: ScrollFade(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        padding: EdgeInsets.fromLTRB(
                          20,
                          0,
                          20,
                          showBackButton ? 28 : 128,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Container(
                              padding: const EdgeInsets.fromLTRB(
                                18,
                                18,
                                18,
                                18,
                              ),
                              decoration: BoxDecoration(
                                color: isDark
                                    ? AppColors.darkCard.withValues(alpha: .86)
                                    : Colors.white.withValues(alpha: .82),
                                borderRadius: BorderRadius.circular(28),
                                border: Border.all(
                                  color: isDark
                                      ? AppColors.softGold.withValues(
                                          alpha: .18,
                                        )
                                      : Colors.white.withValues(alpha: .72),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(
                                      alpha: isDark ? .24 : .08,
                                    ),
                                    blurRadius: 28,
                                    offset: const Offset(0, 14),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    AppLocalizations.of(
                                      context,
                                    ).quranProPreferences,
                                    style: TextStyle(
                                      color: text,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    AppLocalizations.of(
                                      context,
                                    ).allSettingsInOnePlace,
                                    style: TextStyle(
                                      color: muted,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 18),
                                  _SettingsTile(
                                    icon: AppIcons.language,
                                    title: AppLocalizations.of(
                                      context,
                                    ).language,
                                    subtitle: AppLocalizations.of(
                                      context,
                                    ).chooseDisplayLanguage,
                                    onTap: () => _showLanguageSheet(context),
                                  ),
                                  OfflineDim(
                                    feature: OfflineFeature.skins,
                                    badgeInset: 12,
                                    child: _SettingsTile(
                                      icon: AppIcons.palette,
                                      title: AppLocalizations.of(
                                        context,
                                      ).skinsTitle,
                                      subtitle: AppLocalizations.of(
                                        context,
                                      ).skinsSettingsSubtitle,
                                      onTap: () => SkinPage.open(context),
                                    ),
                                  ),
                                  // TEMP: Dark mode toggle hidden; the app is forced to
                                  // dark mode in app.dart (_themeModeFromBox). Uncomment
                                  // both to bring light mode back.
                                  // ValueListenableBuilder<Box>(
                                  //   valueListenable: Hive.box(
                                  //     OnboardingGate.boxName,
                                  //   ).listenable(keys: ['theme']),
                                  //   builder: (context, box, _) {
                                  //     final isLightTheme = box.get('theme') == 'light';
                                  //     return _SettingsSwitchTile(
                                  //       icon: isLightTheme
                                  //           ? AppIcons.lightMode
                                  //           : AppIcons.darkMode,
                                  //       title: AppLocalizations.of(context).darkMode,
                                  //       subtitle: isLightTheme
                                  //           ? AppLocalizations.of(
                                  //               context,
                                  //             ).brightIvoryInterface
                                  //           : AppLocalizations.of(
                                  //               context,
                                  //             ).nightEmeraldInterface,
                                  //       value: !isLightTheme,
                                  //       onChanged: (isDarkOn) {
                                  //         box.put('theme', isDarkOn ? 'dark' : 'light');
                                  //       },
                                  //     );
                                  //   },
                                  // ),
                                  _SettingsTile(
                                    icon: AppIcons.notificationsActive,
                                    title: AppLocalizations.of(
                                      context,
                                    ).notificationsAlarm,
                                    subtitle: AppLocalizations.of(
                                      context,
                                    ).prayerRemindersFullScreenAlarm,
                                    onTap: () =>
                                        _showNotificationAlarmSheet(context),
                                  ),
                                  AlarmHealthBuilder(
                                    builder: (context, issues) => _SettingsTile(
                                      icon: Icons.build_rounded,
                                      title: AppLocalizations.of(
                                        context,
                                      ).troubleshootTitle,
                                      subtitle: AppLocalizations.of(
                                        context,
                                      ).troubleshootSubtitle,
                                      badge: issues.length,
                                      onTap: () =>
                                          TroubleshootPage.open(context),
                                    ),
                                  ),
                                  OfflineDim(
                                    feature: OfflineFeature.skins,
                                    badgeInset: 12,
                                    child: _SettingsTile(
                                      icon: Icons.wallpaper_rounded,
                                      title: AppLocalizations.of(
                                        context,
                                      ).adhanBackgroundTitle,
                                      subtitle: AppLocalizations.of(
                                        context,
                                      ).adhanBackgroundSubtitle,
                                      onTap: () {
                                        AnalyticsService().trackButtonTap(
                                          'main_settings',
                                          'adhan_background',
                                        );
                                        SkinPage.open(
                                          context,
                                          initialTab: SkinPage.adhanTab,
                                        );
                                      },
                                    ),
                                  ),
                                  const _DailyReminderTile(),
                                  const _IslamicReminderTiles(),
                                  if (HomeWidgetService.isSupported)
                                    _SettingsTile(
                                      icon: Icons.widgets_rounded,
                                      title: AppLocalizations.of(
                                        context,
                                      ).addHomeWidget,
                                      subtitle: AppLocalizations.of(
                                        context,
                                      ).addHomeWidgetSubtitle,
                                      onTap: () async {
                                        AnalyticsService().trackButtonTap(
                                          'main_settings',
                                          'add_home_widget',
                                        );
                                        final messenger = ScaffoldMessenger.of(
                                          context,
                                        );
                                        final text = AppLocalizations.of(
                                          context,
                                        ).addHomeWidgetUnsupported;
                                        final ok = await HomeWidgetService
                                            .instance
                                            .requestPin();
                                        if (!ok) {
                                          messenger.showSnackBar(
                                            SnackBar(content: Text(text)),
                                          );
                                        }
                                      },
                                    ),
                                  _SettingsTile(
                                    icon: AppIcons.batterySaver,
                                    title: AppLocalizations.of(
                                      context,
                                    ).batteryOptimization,
                                    subtitle: AppLocalizations.of(
                                      context,
                                    ).keepAdhanAlarmsReliable,
                                    onTap: () {
                                      AnalyticsService().trackButtonTap(
                                        'main_settings',
                                        'battery_optimization',
                                      );
                                      BatteryService.requestIgnoreBatteryOptimizations();
                                    },
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 14),
                            Container(
                              padding: const EdgeInsets.fromLTRB(
                                18,
                                10,
                                18,
                                10,
                              ),
                              decoration: BoxDecoration(
                                color: isDark
                                    ? AppColors.darkCard.withValues(alpha: .82)
                                    : Colors.white.withValues(alpha: .78),
                                borderRadius: BorderRadius.circular(28),
                                border: Border.all(
                                  color: isDark
                                      ? AppColors.softGold.withValues(
                                          alpha: .16,
                                        )
                                      : Colors.white.withValues(alpha: .7),
                                ),
                              ),
                              child: Column(
                                children: [
                                  _SettingsTile(
                                    icon: Icons.card_giftcard_rounded,
                                    title: AppLocalizations.of(
                                      context,
                                    ).inviteFriends,
                                    subtitle: AppLocalizations.of(context)
                                        .inviteFriendsSubtitle(
                                          InviteService.inviterPoints,
                                        ),
                                    onTap: () => showInviteFriendsSheet(
                                      context,
                                      from: 'settings',
                                    ),
                                  ),
                                  _SettingsTile(
                                    icon: AppIcons.starRate,
                                    title: AppLocalizations.of(context).rateApp,
                                    subtitle: AppLocalizations.of(
                                      context,
                                    ).supportQuranProOnTheStore,
                                    onTap: () =>
                                        _openStoreListing(context, 'rate_app'),
                                  ),
                                  _SettingsTile(
                                    icon: AppIcons.mail,
                                    title: AppLocalizations.of(
                                      context,
                                    ).feedback,
                                    subtitle: AppLocalizations.of(
                                      context,
                                    ).tellUsWhatToImprove,
                                    // Reviews on the store listing are the feedback channel.
                                    onTap: () =>
                                        _openStoreListing(context, 'feedback'),
                                  ),
                                  _SettingsTile(
                                    icon: AppIcons.privacyTip,
                                    title: AppLocalizations.of(
                                      context,
                                    ).privacyPolicy,
                                    subtitle: AppLocalizations.of(
                                      context,
                                    ).howYourDataIsHandled,
                                    onTap: () => _openLegalLink(
                                      context,
                                      _privacyPolicyUrl,
                                    ),
                                  ),
                                  // GDPR (EEA / UK users only): change the
                                  // ad consent given on the first launch.
                                  ValueListenableBuilder<bool>(
                                    valueListenable: ConsentService
                                        .instance
                                        .privacyOptionsRequired,
                                    builder: (context, required, _) => required
                                        ? _SettingsTile(
                                            icon: AppIcons.privacyTip,
                                            title: AppLocalizations.of(
                                              context,
                                            ).privacyChoices,
                                            subtitle: AppLocalizations.of(
                                              context,
                                            ).howYourDataIsHandled,
                                            onTap: () => ConsentService.instance
                                                .showPrivacyOptions(),
                                          )
                                        : const SizedBox.shrink(),
                                  ),
                                  _SettingsTile(
                                    icon: AppIcons.article,
                                    title: AppLocalizations.of(
                                      context,
                                    ).termsOfUse,
                                    subtitle: AppLocalizations.of(
                                      context,
                                    ).useQuranProRespectfullyForPersonalWorshipLearning,
                                    onTap: () =>
                                        _openLegalLink(context, _termsOfUseUrl),
                                  ),
                                  _SettingsTile(
                                    icon: AppIcons.info,
                                    title: AppLocalizations.of(context).about,
                                    subtitle: 'Quran Pro: Al Quran Majeed',
                                    onTap: () => showDialog<void>(
                                      context: context,
                                      barrierColor: Colors.black.withValues(
                                        alpha: .6,
                                      ),
                                      builder: (context) =>
                                          const _AboutDialog(),
                                    ),
                                  ),
                                  // Debug builds only: check the Remote Config
                                  // values the app actually receives.
                                  if (kDebugMode)
                                    _SettingsTile(
                                      icon: AppIcons.info,
                                      title: 'Remote Config (debug)',
                                      subtitle: 'Values received from Firebase',
                                      onTap: () => Navigator.of(context).push(
                                        MaterialPageRoute<void>(
                                          builder: (_) =>
                                              const RemoteConfigDebugPage(),
                                        ),
                                      ),
                                    ),
                                  // Debug: test the paid features without
                                  // a store purchase.
                                  if (kDebugMode)
                                    ValueListenableBuilder<bool>(
                                      valueListenable:
                                          PremiumService.instance.active,
                                      builder: (context, premium, _) =>
                                          _SettingsTile(
                                            icon: AppIcons.star,
                                            title: 'Premium (debug)',
                                            subtitle: premium
                                                ? 'On: tap to turn off'
                                                : 'Off: tap to turn on',
                                            onTap: () async {
                                              await PremiumService.instance
                                                  .debugSet(!premium);
                                              AdsService.instance.enabled =
                                                  premium;
                                            },
                                          ),
                                    ),
                                  if (kDebugMode)
                                    _SettingsTile(
                                      icon: AppIcons.star,
                                      title: '+500 points (debug)',
                                      subtitle:
                                          'Skins page: unlock with points',
                                      onTap: () => RewardPointsService.instance
                                          .debugAdd(500),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showLanguageSheet(BuildContext context) async {
    await _showPickerSheet(
      context,
      title: AppLocalizations.of(context).language,
      items: [
        for (final language in appLanguageOptions)
          _PickerItem(language.nativeName, language.englishName, language.code),
      ],
      boxKey: 'language',
      fallback: 'en',
    );
  }

  Future<void> _showPickerSheet(
    BuildContext context, {
    required String title,
    required List<_PickerItem> items,
    required String boxKey,
    required String fallback,
  }) async {
    final parentContext = context;
    final box = await Hive.openBox(OnboardingGate.boxName);
    if (!parentContext.mounted) return;

    await showModalBottomSheet<void>(
      context: parentContext,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        final text = isDark ? Colors.white : AppColors.ink;
        return ValueListenableBuilder<Box>(
          valueListenable: box.listenable(keys: [boxKey]),
          builder: (context, box, child) {
            final selected = box.get(boxKey, defaultValue: fallback) as String;
            final maxHeight = MediaQuery.sizeOf(context).height * 0.75;

            return Container(
              constraints: BoxConstraints(maxHeight: maxHeight),
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
              decoration: BoxDecoration(
                color: isDark ? AppColors.quranDarkBg : Colors.white,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(28),
                ),
              ),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: text,
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Flexible(
                      child: ScrollFade(
                        child: ListView.builder(
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          itemCount: items.length,
                          itemBuilder: (context, index) {
                            final item = items[index];
                            return _PickerTile(
                              item: item,
                              selected: selected == item.value,
                              onTap: () async {
                                await box.put(boxKey, item.value);
                                if (context.mounted) Navigator.pop(context);
                              },
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _showNotificationAlarmSheet(BuildContext context) async {
    AnalyticsService().trackButtonTap(
      'main_settings',
      'notifications_alarm_open',
    );

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        final isDark = Theme.of(sheetContext).brightness == Brightness.dark;
        final text = isDark ? Colors.white : AppColors.ink;

        return Container(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
          decoration: BoxDecoration(
            color: isDark ? AppColors.quranDarkBg : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.of(sheetContext).notificationsAlarm,
                  style: TextStyle(
                    color: text,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  AppLocalizations.of(
                    sheetContext,
                  ).prayerRemindersFullScreenAlarm,
                  style: TextStyle(
                    color: text.withValues(alpha: .58),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 14),
                _SettingsTile(
                  icon: AppIcons.notificationsActive,
                  title: AppLocalizations.of(sheetContext).enableNotifications,
                  subtitle: AppLocalizations.of(
                    sheetContext,
                  ).allowNotificationsToReceivePrayerTimesAndDaily,
                  onTap: () async {
                    AnalyticsService().trackButtonTap(
                      'main_settings',
                      'notification_permissions',
                    );
                    await NotificationService().requestPermissions(
                      includeAlarmSettings: true,
                    );
                    if (sheetContext.mounted) Navigator.pop(sheetContext);
                  },
                ),
                _SettingsTile(
                  icon: AppIcons.notifications,
                  title: AppLocalizations.of(sheetContext).prayerAlarms,
                  subtitle: AppLocalizations.of(
                    sheetContext,
                  ).keepPrayerCallsReliableEvenWhenTheApp,
                  onTap: () async {
                    AnalyticsService().trackButtonTap(
                      'main_settings',
                      'full_screen_alarm_settings',
                    );
                    if (sheetContext.mounted) Navigator.pop(sheetContext);
                    // One system screen at a time, each after the user is
                    // back from the previous one.
                    final notifications = NotificationService();
                    if (!await notifications.canScheduleExactAlarms()) {
                      await NotificationService.openSettingsAndWait(
                        PrayerAlarmService().requestExactAlarmPermission,
                      );
                    }
                    await notifications.requestAlarmDisplayPermissions();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Opens the app's Google Play page: the Play Store app when it is there,
  /// otherwise the listing in a browser.
  Future<void> _openStoreListing(BuildContext context, String source) async {
    AnalyticsService().trackButtonTap('main_settings', source);
    // No app handles market:// links: fall back to the web page.
    final opened =
        await openLink(_playStoreAppUrl) || await openLink(_playStoreWebUrl);
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open ${_playStoreWebUrl.host}')),
      );
    }
  }

  Future<void> _openLegalLink(BuildContext context, Uri uri) async {
    AnalyticsService().trackButtonTap('main_settings', uri.pathSegments.last);
    final opened = await openLink(uri);
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Could not open ${uri.host}')));
    }
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.badge = 0,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  /// The red number before the chevron; none at 0.
  final int badge;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final text = isDark ? Colors.white : AppColors.ink;
    final accent = isDark ? AppColors.softGold : AppColors.emerald;
    return Material(
      type: MaterialType.transparency,
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: accent.withValues(alpha: isDark ? .18 : .1),
          ),
          child: AppIcon(icon, color: accent, size: 20),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: text,
            fontSize: 14,
            fontWeight: FontWeight.w900,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            color: text.withValues(alpha: .52),
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (badge > 0) ...[
              IssueBadge(count: badge),
              const SizedBox(width: 6),
            ],
            AppIcon(AppIcons.chevronRight, color: text.withValues(alpha: .34)),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}

class _SettingsSwitchTile extends StatelessWidget {
  const _SettingsSwitchTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  /// Tapping the row (outside the switch); null keeps the row inert.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final text = isDark ? Colors.white : AppColors.ink;
    final accent = isDark ? AppColors.softGold : AppColors.emerald;
    return Material(
      type: MaterialType.transparency,
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: accent.withValues(alpha: isDark ? .18 : .1),
          ),
          child: AppIcon(icon, color: accent, size: 20),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: text,
            fontSize: 14,
            fontWeight: FontWeight.w900,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            color: text.withValues(alpha: .52),
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: Switch.adaptive(
          value: value,
          onChanged: onChanged,
          activeThumbColor: accent,
          activeTrackColor: accent.withValues(alpha: .5),
        ),
        onTap: onTap,
      ),
    );
  }
}

/// Whether notifications are allowed, as last checked. Reminder switches
/// show off while this is false: a reminder can't fire without it.
final ValueNotifier<bool> _notificationsAllowed = ValueNotifier(true);

Future<void> _refreshNotificationsAllowed() async {
  _notificationsAllowed.value = await NotificationService()
      .areNotificationsEnabled();
}

/// Rebuilds with the current notification permission, rechecked when the
/// app comes back (e.g. from the system settings).
class _NotificationPermissionBuilder extends StatefulWidget {
  const _NotificationPermissionBuilder({required this.builder});

  final Widget Function(BuildContext context, bool allowed) builder;

  @override
  State<_NotificationPermissionBuilder> createState() =>
      _NotificationPermissionBuilderState();
}

class _NotificationPermissionBuilderState
    extends State<_NotificationPermissionBuilder>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refreshNotificationsAllowed();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refreshNotificationsAllowed();
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<bool>(
    valueListenable: _notificationsAllowed,
    builder: (context, allowed, _) => widget.builder(context, allowed),
  );
}

/// Asks for the notification permission and says whether it is granted.
/// When the user said no (the system won't ask again after that), the switch
/// stays off and a snackbar offers the app's system settings.
Future<bool> _ensureNotificationPermission(BuildContext context) async {
  final service = NotificationService();
  if (await service.areNotificationsEnabled()) {
    _notificationsAllowed.value = true;
    return true;
  }
  await service.requestPermissions();
  final allowed = await service.areNotificationsEnabled();
  _notificationsAllowed.value = allowed;
  if (allowed) return true;
  if (!context.mounted) return false;
  final l10n = AppLocalizations.of(context);
  ScaffoldMessenger.maybeOf(context)
    ?..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(l10n.notificationPermissionNeeded),
        action: SnackBarAction(
          label: l10n.settings,
          onPressed: Geolocator.openAppSettings,
        ),
      ),
    );
  return false;
}

/// Friday, azkar and app news switches.
class _IslamicReminderTiles extends StatelessWidget {
  const _IslamicReminderTiles();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ValueListenableBuilder<Box>(
      valueListenable: Hive.box(OnboardingGate.boxName).listenable(
        keys: [
          for (final r in IslamicReminder.values) r.key,
          IslamicRemindersService.prePrayerKey,
          HomeWidgetService.countdownKey,
          PushService.enabledKey,
        ],
      ),
      builder: (context, box, _) => _NotificationPermissionBuilder(
        builder: (context, allowed) {
          final friday =
              allowed &&
              IslamicRemindersService.isEnabledIn(box, IslamicReminder.friday);
          final azkar =
              allowed &&
              IslamicRemindersService.isEnabledIn(
                box,
                IslamicReminder.azkarMorning,
              );
          // A reminder only turns on once notifications are really allowed.
          Future<bool> askPermission(bool on) async =>
              !on || await _ensureNotificationPermission(context);

          final preMinutes = allowed
              ? IslamicRemindersService.prePrayerMinutesIn(box)
              : 0;
          Future<void> pickPreMinutes() async {
            final picked = await showModalBottomSheet<int>(
              context: context,
              showDragHandle: true,
              builder: (sheetContext) => SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (final m in IslamicRemindersService.prePrayerOptions)
                      ListTile(
                        title: Text(l10n.prePrayerMinutes(m)),
                        trailing: m == preMinutes
                            ? const AppIcon(Icons.check_rounded)
                            : null,
                        onTap: () => Navigator.pop(sheetContext, m),
                      ),
                  ],
                ),
              ),
            );
            if (picked == null || !context.mounted) return;
            if (!await askPermission(true)) return;
            AnalyticsService().trackButtonTap(
              'main_settings',
              'pre_prayer_reminder_set',
              params: {'minutes': picked},
            );
            await IslamicRemindersService.instance.setPrePrayerMinutes(picked);
          }

          return Column(
            children: [
              _SettingsSwitchTile(
                icon: Icons.notifications_active_outlined,
                title: l10n.prePrayerSetting,
                subtitle: preMinutes > 0
                    ? l10n.prePrayerOn(preMinutes)
                    : l10n.prePrayerOff,
                value: preMinutes > 0,
                onTap: pickPreMinutes,
                onChanged: (on) async {
                  if (on) {
                    await pickPreMinutes();
                    return;
                  }
                  AnalyticsService().trackButtonTap(
                    'main_settings',
                    'pre_prayer_reminder_off',
                  );
                  await IslamicRemindersService.instance.setPrePrayerMinutes(0);
                },
              ),
              _SettingsSwitchTile(
                icon: Icons.mosque_rounded,
                title: l10n.fridayReminderSetting,
                subtitle: l10n.fridayReminderSettingSubtitle,
                value: friday,
                onChanged: (on) async {
                  AnalyticsService().trackButtonTap(
                    'main_settings',
                    on ? 'friday_reminder_on' : 'friday_reminder_off',
                  );
                  if (!await askPermission(on)) return;
                  await IslamicRemindersService.instance.setEnabled(
                    IslamicReminder.friday,
                    on,
                  );
                },
              ),
              if (HomeWidgetService.isSupported)
                _SettingsSwitchTile(
                  icon: Icons.timer_outlined,
                  title: l10n.countdownNotification,
                  subtitle: l10n.countdownNotificationSubtitle,
                  value:
                      allowed &&
                      box.get(HomeWidgetService.countdownKey) == true,
                  onChanged: (on) async {
                    AnalyticsService().trackButtonTap(
                      'main_settings',
                      on
                          ? 'countdown_notification_on'
                          : 'countdown_notification_off',
                    );
                    if (!await askPermission(on)) return;
                    await box.put(HomeWidgetService.countdownKey, on);
                    await HomeWidgetService.instance.setCountdownNotification(
                      on,
                    );
                  },
                ),
              _SettingsSwitchTile(
                icon: Icons.volunteer_activism_rounded,
                title: l10n.azkarReminderSetting,
                subtitle: l10n.azkarReminderAfterPrayers(l10n.fajr, l10n.asr),
                value: azkar,
                onChanged: (on) async {
                  AnalyticsService().trackButtonTap(
                    'main_settings',
                    on ? 'azkar_reminder_on' : 'azkar_reminder_off',
                  );
                  if (!await askPermission(on)) return;
                  await IslamicRemindersService.instance.setAzkarEnabled(on);
                },
              ),
              _SettingsSwitchTile(
                icon: Icons.campaign_outlined,
                title: l10n.appNewsSetting,
                subtitle: l10n.appNewsSettingSubtitle,
                value: allowed && PushService.isEnabledIn(box),
                onChanged: (on) async {
                  AnalyticsService().trackButtonTap(
                    'main_settings',
                    on ? 'app_news_on' : 'app_news_off',
                  );
                  if (!await askPermission(on)) return;
                  await PushService.instance.setEnabled(on);
                },
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Daily Quran reading reminder: switch to turn it off, tap to change time.
class _DailyReminderTile extends StatelessWidget {
  const _DailyReminderTile();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ValueListenableBuilder<Box>(
      valueListenable: Hive.box(OnboardingGate.boxName).listenable(
        keys: const [
          DailyGoalReminderService.reminderTimeKey,
          DailyGoalReminderService.enabledKey,
        ],
      ),
      builder: (context, box, _) => _NotificationPermissionBuilder(
        builder: (context, allowed) {
          final enabled = allowed && DailyGoalReminderService.isEnabledIn(box);
          final time =
              DailyGoalReminderService.parseReminderTime(
                box.get(DailyGoalReminderService.reminderTimeKey) as String?,
              ) ??
              const TimeOfDay(hour: 20, minute: 0);
          return _SettingsSwitchTile(
            icon: AppIcons.accessTime,
            title: l10n.dailyReminders,
            subtitle: enabled
                ? '${l10n.remindMeAt} ${time.format(context)}'
                : l10n.reminderSilent,
            value: enabled,
            onChanged: (on) async {
              AnalyticsService().trackButtonTap(
                'main_settings',
                on ? 'daily_reminder_on' : 'daily_reminder_off',
              );
              if (on && !await _ensureNotificationPermission(context)) return;
              await DailyGoalReminderService.instance.setEnabled(on);
            },
            onTap: () async {
              final picked = await showTimePicker(
                context: context,
                initialTime: time,
              );
              if (picked == null) return;
              AnalyticsService().trackButtonTap(
                'main_settings',
                'daily_reminder_time',
              );
              if (!enabled &&
                  context.mounted &&
                  !await _ensureNotificationPermission(context)) {
                return;
              }
              await DailyGoalReminderService.instance.setReminderTime(picked);
            },
          );
        },
      ),
    );
  }
}

class _PickerItem {
  const _PickerItem(this.title, this.subtitle, this.value);

  final String title;
  final String subtitle;
  final String value;
}

class _PickerTile extends StatelessWidget {
  const _PickerTile({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final _PickerItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final text = isDark ? Colors.white : AppColors.ink;
    final accent = isDark ? AppColors.softGold : AppColors.emerald;
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: selected
              ? accent.withValues(alpha: .12)
              : text.withValues(alpha: .04),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected
                ? accent.withValues(alpha: .36)
                : Colors.transparent,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: TextStyle(
                      color: text,
                      fontSize: 14,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.subtitle,
                    style: TextStyle(
                      color: text.withValues(alpha: .52),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            AppIcon(
              selected ? AppIcons.checkCircle : AppIcons.radioButtonOff,
              color: selected ? accent : text.withValues(alpha: .34),
            ),
          ],
        ),
      ),
    );
  }
}

class _AboutDialog extends StatelessWidget {
  const _AboutDialog();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final text = isDark ? Colors.white : AppColors.ink;
    final accent = isDark ? AppColors.softGold : AppColors.emerald;
    final onAccent = isDark ? AppColors.darkBackground : Colors.white;
    final features = [
      (
        AppIcons.notificationsActive,
        l10n.aboutFeaturePrayerTitle,
        l10n.aboutFeaturePrayerBody,
      ),
      (
        AppIcons.explore,
        l10n.aboutFeatureQiblaTitle,
        l10n.aboutFeatureQiblaBody,
      ),
      (
        AppIcons.menuBook,
        l10n.aboutFeatureQuranTitle,
        l10n.aboutFeatureQuranBody,
      ),
      (
        AppIcons.selfImprovement,
        l10n.aboutFeatureTasbihTitle,
        l10n.aboutFeatureTasbihBody,
      ),
      (
        AppIcons.nightlightRound,
        l10n.aboutFeatureNamesTitle,
        l10n.aboutFeatureNamesBody,
      ),
      (
        AppIcons.localFireDepartment,
        l10n.aboutFeatureReminderTitle,
        l10n.aboutFeatureReminderBody,
      ),
    ];

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Container(
        constraints: BoxConstraints(
          maxWidth: 360,
          maxHeight: MediaQuery.sizeOf(context).height * .82,
        ),
        decoration: BoxDecoration(
          color: isDark ? AppColors.quranDarkBg : AppColors.selectorBg,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: AppColors.softGold.withValues(alpha: .22)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Flexible(
              child: ScrollFade(
                top: false,
                bottom: true,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(22, 24, 22, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Align(
                        child: Container(
                          width: 62,
                          height: 62,
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: isDark ? .14 : .1),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.softGold.withValues(alpha: .38),
                            ),
                          ),
                          child: AppIcon(
                            AppIcons.mosque,
                            color: accent,
                            size: 30,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Quran Pro',
                        textAlign: TextAlign.center,
                        style: AppTypography.displayIslamic(
                          color: text,
                          size: 28,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Al Quran Majeed',
                        textAlign: TextAlign.center,
                        style: AppTypography.body(
                          context,
                          color: accent,
                          size: 12,
                          weight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        l10n.aboutTagline,
                        textAlign: TextAlign.center,
                        style: AppTypography.body(
                          context,
                          color: text.withValues(alpha: .92),
                          size: 13,
                          weight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        l10n.aboutFeaturesTitle,
                        style: AppTypography.body(
                          context,
                          color: text,
                          size: 14,
                          weight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 8),
                      for (final (icon, title, body) in features)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 34,
                                height: 34,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: accent.withValues(
                                    alpha: isDark ? .16 : .1,
                                  ),
                                ),
                                child: AppIcon(icon, color: accent, size: 18),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      title,
                                      style: AppTypography.body(
                                        context,
                                        color: text,
                                        size: 13,
                                        weight: FontWeight.w800,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      body,
                                      style: AppTypography.body(
                                        context,
                                        color: text.withValues(alpha: .7),
                                        size: 12,
                                        weight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 8, 22, 18),
              child: FilledButton(
                onPressed: () => Navigator.pop(context),
                style: FilledButton.styleFrom(
                  backgroundColor: accent,
                  foregroundColor: onAccent,
                  minimumSize: const Size(double.infinity, 46),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  textStyle: AppTypography.body(
                    context,
                    color: onAccent,
                    size: 13,
                    weight: FontWeight.w900,
                  ),
                ),
                child: Text(l10n.close),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
