part of '../onboarding_page.dart';

class _DailyGoalOption {
  const _DailyGoalOption(this.value, this.label);

  final String value;
  final String label;
}

List<_DailyGoalOption> _dailyGoalOptions(AppLocalizations l10n) => [
  _DailyGoalOption('5 pages', l10n.text5pages),
  _DailyGoalOption('10 pages', l10n.text10pages),
  _DailyGoalOption('20 pages', l10n.text20pages),
  _DailyGoalOption('1 Juz', l10n.text1juz),
];

extension _OnboardingPages on _OnboardingPageState {
  Widget _featuresPage() {
    final l10n = _onboardingL10n;
    return _OnboardingContent(
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: ScrollFade(
                bottom: true,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _TitleBlock(
                        title: l10n.allInOneQuranApp,
                        subtitle:
                            l10n.everythingYouNeedForABetterQuranExperience,
                      ),
                      const SizedBox(height: 26),
                      _FeatureItem(
                        icon: AppIcons.menuBook,
                        title: l10n.readListen,
                        subtitle: l10n.readTheQuranWithBeautifulRecitations,
                        gold: _gold,
                      ),
                      _FeatureItem(
                        icon: AppIcons.notificationsActive,
                        title: l10n.dailyReminders,
                        subtitle: l10n.getRemindedToReadAndStayConsistent,
                        gold: _gold,
                      ),
                      _FeatureItem(
                        icon: AppIcons.factCheck,
                        title: l10n.trackProgress,
                        subtitle: l10n.trackYourReadingAndAchievements,
                        gold: _gold,
                      ),
                      _FeatureItem(
                        icon: AppIcons.widgets,
                        title: l10n.beautifulWidgets,
                        subtitle: l10n.stayInspiredOnYourHomeScreen,
                        gold: _gold,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          _onboardingNativeAd(ScreenAds.onboardingFeatures),
          const SizedBox(height: 4),
        ],
      ),
    );
  }

  Widget _languagePage() {
    final l10n = _languageChromeL10n;
    final copy = _languageChromeCopy;
    final suggestedLanguageOptions = _filteredSuggestedLanguageOptions;
    final allLanguageOptions = _filteredAllLanguageOptions;
    final languageOptions = _filteredLanguageOptions;

    return _OnboardingContent(
      child: Column(
        children: [
          const SizedBox(height: 18),
          _TitleBlock(
            title: l10n.chooseDisplayLanguage,
            subtitle: l10n.chooseYourPreferredLanguage,
          ),
          const SizedBox(height: 22),
          _LanguageSearchField(
            controller: _languageSearchController,
            query: _languageSearchQuery,
            hintText: copy.searchLanguage,
            onChanged: (value) => _rebuild(() {
              _languageSearchQuery = value;
            }),
            onClear: () => _rebuild(() {
              _languageSearchController.clear();
              _languageSearchQuery = '';
            }),
          ),
          _languageNativeAd(),
          const SizedBox(height: 14),
          Expanded(
            child: languageOptions.isEmpty
                ? Center(
                    child: Text(
                      copy.noLanguagesFound,
                      style: AppTypography.body(
                        context,
                        color: Colors.white.withValues(alpha: .68),
                      ),
                    ),
                  )
                : ScrollFade(
                    bottom: true,
                    child: ListView(
                      physics: const BouncingScrollPhysics(),
                      children: [
                        if (suggestedLanguageOptions.isNotEmpty) ...[
                          _LanguageSectionHeader(copy.suggested),
                          for (final language in suggestedLanguageOptions)
                            _SelectableRow(
                              title: language.nativeName,
                              subtitle: language.englishName,
                              selected:
                                  _hasSelectedLanguage &&
                                  _language == language.code,
                              onTap: () => _selectLanguage(language.code),
                            ),
                          const SizedBox(height: 8),
                        ],
                        if (allLanguageOptions.isNotEmpty) ...[
                          _LanguageSectionHeader(copy.allLanguages),
                          for (final language in allLanguageOptions)
                            _SelectableRow(
                              title: language.nativeName,
                              subtitle: language.englishName,
                              selected:
                                  _hasSelectedLanguage &&
                                  _language == language.code,
                              onTap: () => _selectLanguage(language.code),
                            ),
                        ],
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  void _selectLanguage(String code) {
    _rebuild(() {
      FocusManager.instance.primaryFocus?.unfocus();
      _language = code;
      _hasSelectedLanguage = true;
    });
    // A language picked: the user is about to go on, so the next step's
    // native starts loading (not at launch, for users who never get here).
    _preloadStepAfter(0);
  }

  // At most two ad requests on this screen: "language 1" when it opens, and
  // "language 2" (preloaded at launch) on the first pick. The key only
  // follows the unit, so later picks keep the same "language 2" widget: no
  // new request, no shimmer, and no retry if it failed. A disabled unit
  // collapses to nothing.
  Widget _languageNativeAd() {
    final type = _hasSelectedLanguage
        ? ScreenAds.language2
        : ScreenAds.language1;
    return BaseNativeAd(
      key: ValueKey(type.name),
      type: type,
      // Twice a language row (_SelectableRow is about 57dp tall).
      height: 114,
      margin: const EdgeInsets.only(top: 14),
      // Same translucent card as the language rows (_SelectableRow); the
      // native template is transparent and draws light text on top.
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .07),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: .12)),
      ),
      darkShimmer: true,
    );
  }

  Widget _permissionPage() {
    final l10n = _onboardingL10n;
    return _OnboardingContent(
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: ScrollFade(
                bottom: true,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _BellHalo(gold: _gold),
                      const SizedBox(height: 28),
                      _TitleBlock(
                        title: l10n.enableReminders,
                        subtitle:
                            l10n.allowNotificationsToReceivePrayerTimesAndDaily,
                      ),
                      const SizedBox(height: 22),
                      _PermissionPoint(
                        text: l10n.dailyQuranReminder,
                        gold: _gold,
                      ),
                      _PermissionPoint(
                        text: l10n.prayerTimeNotifications,
                        gold: _gold,
                      ),
                      _PermissionPoint(
                        text: l10n.specialOccasionsAndMore,
                        gold: _gold,
                      ),
                      const SizedBox(height: 18),
                      _AlertStyleChoice(
                        title: l10n.prayerAlertQuestion,
                        hint: l10n.prayerAlertChangeLater,
                        adhanLabel: l10n.prayerAlertAdhan,
                        vibrateLabel: l10n.reminderVibrate,
                        value: _prayerAlert,
                        gold: _gold,
                        onChanged: (value) {
                          if (value == _prayerAlert) return;
                          _rebuild(() => _prayerAlert = value);
                        },
                      ),
                      const SizedBox(height: 18),
                      _PrimaryButton(
                        label: _notificationsEnabled
                            ? l10n.notificationsEnabled
                            : l10n.enableNotifications,
                        onPressed: _notificationsEnabled
                            ? null
                            : _enableNotifications,
                        done: _notificationsEnabled,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          _onboardingNativeAd(ScreenAds.onboardingPermission),
          const SizedBox(height: 4),
        ],
      ),
    );
  }

  Widget _setupPage() {
    final l10n = _onboardingL10n;
    // Hidden while typing (the form sits right above it) but kept alive,
    // so closing the keyboard does not request another ad.
    final typing = MediaQuery.viewInsetsOf(context).bottom > 0;
    return _OnboardingContent(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ScrollFade(
              bottom: true,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 18),
                    _TitleBlock(
                      title: l10n.letSPersonalizeYourExperience,
                      subtitle: l10n.thisHelpsUsCustomizeRemindersAndTrackYour,
                    ),
                    const SizedBox(height: 24),
                    _InputLabel(l10n.nameOptional),
                    _TextFieldShell(
                      child: TextField(
                        controller: _nameController,
                        focusNode: _nameFocus,
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => _nameFocus.unfocus(),
                        style: AppTypography.body(context, color: Colors.white),
                        decoration: InputDecoration(
                          hintText: l10n.enterYourName,
                          suffixIcon: const AppIcon(AppIcons.personOutline),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    _InputLabel(l10n.dailyGoal),
                    _GoalDropdown(
                      value: _dailyGoal,
                      options: _dailyGoalOptions(l10n),
                      onChanged: (value) {
                        if (value == _dailyGoal) return;
                        _rebuild(() => _dailyGoal = value);
                        _onSetupInput();
                      },
                    ),
                    const SizedBox(height: 14),
                    _InputLabel(l10n.remindMeAt),
                    _TextFieldShell(
                      onTap: _pickReminderTime,
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              _reminderTime.format(context),
                              style: AppTypography.body(
                                context,
                                color: Colors.white,
                                weight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const AppIcon(
                            AppIcons.accessTime,
                            color: Colors.white70,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Offstage(offstage: typing, child: _onboardingNativeAd(_setupAdType)),
          const SizedBox(height: 4),
        ],
      ),
    );
  }

  /// Native under an onboarding step, in the same translucent card and
  /// dark template as the language one. A disabled unit collapses to
  /// nothing.
  Widget _onboardingNativeAd(ScreenAds type) {
    return BaseNativeAd(
      // A new type (setup step after an input) is a new ad request.
      key: ValueKey(type.name),
      type: type,
      height: 114,
      margin: const EdgeInsets.only(top: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .07),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: .12)),
      ),
      darkShimmer: true,
    );
  }
}

/// Keeps an onboarding page alive in the PageView, so going on and back does
/// not rebuild it (and its native ad, which would request a third ad).
class _KeepAlivePage extends StatefulWidget {
  const _KeepAlivePage({required this.child});

  final Widget child;

  @override
  State<_KeepAlivePage> createState() => _KeepAlivePageState();
}

class _KeepAlivePageState extends State<_KeepAlivePage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}
