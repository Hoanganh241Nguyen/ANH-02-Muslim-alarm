part of '../home_page.dart';

extension _HomeSections on _HomePageState {
  /// The city, "Locating..." while the first lookup runs, or a dash when no
  /// city could be found or guessed. Never coordinates.
  String _locationLabel(PrayerTimeProvider provider, AppLocalizations l10n) {
    if (provider.currentAddress.isNotEmpty) return provider.currentAddress;
    if (provider.isLoading || !provider.hasLoadedOnce) return l10n.locating;
    return '—';
  }

  /// A fix is offered whenever the times do not come from a fresh device
  /// location and we know why.
  bool _showLocationAction(PrayerTimeProvider provider) =>
      provider.hasLoadedOnce &&
      !provider.isLoading &&
      provider.locationSource != LocationSource.device &&
      provider.locationIssue != LocationIssue.none;

  String _locationActionLabel(
    PrayerTimeProvider provider,
    AppLocalizations l10n,
  ) {
    switch (provider.locationIssue) {
      case LocationIssue.serviceDisabled:
      case LocationIssue.deniedForever:
        return l10n.settings;
      case LocationIssue.none:
      case LocationIssue.denied:
      case LocationIssue.unavailable:
        return l10n.retry;
    }
  }

  Widget _buildPrayerTimesEmptyState(BuildContext context) {
    final textColor = AppColors.adaptiveText(context);
    final mutedColor = AppColors.adaptiveSecondaryText(context);
    final l10n = AppLocalizations.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.adaptiveCard(context, lightAlpha: 0.72),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.adaptiveBorder(context)),
      ),
      child: Column(
        children: [
          Icon(AppIcons.locationSearching, color: AppColors.emerald, size: 30),
          const SizedBox(height: 10),
          Text(
            l10n.prayerTimesAreLoading,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.w800,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.allowLocationPermissionOrTapRetryToUse,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: mutedColor.withValues(alpha: 0.88),
              fontSize: 12,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () {
              context.read<PrayerTimeProvider>().resolveLocationIssue();
            },
            icon: const Icon(AppIcons.refresh, size: 18),
            label: Text(
              _locationActionLabel(context.read<PrayerTimeProvider>(), l10n),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.emerald,
              side: BorderSide(color: AppColors.emerald),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Pinned above the scrolling content so it can hide on scroll.
  Widget _buildTopBar(BuildContext context) {
    final textColor = AppColors.adaptiveInk(context);
    final l10n = AppLocalizations.of(context);
    return AppTopBar(
      title: l10n.quranPro,
      actions: [
        // New themes: pulses with a "NEW" tag until opened once.
        const SkinShortcutButton(),
        // Settings used to be a bottom-nav tab.
        AppTopBarIcon(
          icon: Icons.settings_rounded,
          color: textColor,
          tooltip: l10n.settings,
          onTap: () => AppSettingsSheet.show(context),
        ),
        const AppSettingsButton(),
      ],
      padding: EdgeInsets.zero,
      titleColor: textColor,
    );
  }

  Widget _buildHeader(BuildContext context, PrayerTimeProvider prayerProvider) {
    final textColor = AppColors.adaptiveInk(context);
    final mutedColor = AppColors.adaptiveSecondaryText(context);
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(top: 2),
              child: Icon(
                AppIcons.locationOn,
                color: AppColors.emerald,
                size: 16,
              ),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    switch (prayerProvider.locationSource) {
                      LocationSource.estimated => l10n.estimatedLocation,
                      LocationSource.manual => l10n.locationManual,
                      _ => l10n.location,
                    },
                    style: TextStyle(fontSize: 10, color: mutedColor),
                  ),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      AnalyticsService().trackButtonTap(
                        'home',
                        'location_change',
                      );
                      LocationPickerPage.open(context);
                    },
                    child: Text.rich(
                      TextSpan(
                        text: _locationLabel(prayerProvider, l10n),
                        children: [
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 2),
                              child: Icon(
                                Icons.edit_location_alt_outlined,
                                size: 13,
                                color: AppColors.emerald,
                              ),
                            ),
                          ),
                        ],
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                  ),
                  if (_showLocationAction(prayerProvider))
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: prayerProvider.resolveLocationIssue,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          _locationActionLabel(prayerProvider, l10n),
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AppColors.emerald,
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.emerald,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            // The prayer streak (days with all five prayers marked), the same
            // number as the Prayer Tracker; opens it.
            ListenableBuilder(
              listenable: PrayerTrackerStore.instance..ensureLoaded(),
              builder: (context, _) {
                final streak = PrayerTrackerStore.instance.currentStreak(
                  DateTime.now(),
                );
                return Semantics(
                  button: true,
                  label: l10n.streakDays(streak),
                  excludeSemantics: true,
                  child: GestureDetector(
                    onTap: () {
                      AnalyticsService().trackButtonTap('home', 'streak_chip');
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const PrayerScreenAds(
                            nativeType: ScreenAds.pray,
                            bannerType: ScreenAds.pray,
                            child: PrayerTrackerPage(),
                          ),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.streakBg,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            AppIcons.localFireDepartment,
                            color: AppColors.amber,
                            size: 14,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            l10n.daysCount(streak),
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: AppColors.amber,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMainBanner(PrayerTimeProvider provider) {
    final l10n = AppLocalizations.of(context);
    final nextPrayer = provider.nextPrayer;
    final nextPrayerName =
        (nextPrayer == null
                ? l10n.nextPrayer
                : HomePrayerTimeline.prayerName(l10n, nextPrayer.type))
            .toUpperCase();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: ResizeImage(
            AssetImage(SkinController.current.homeCardAsset),
            width: 900,
          ),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: AppColors.emerald.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    l10n.upcomingPrayer(nextPrayerName),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Today's date (was on the removed prayer list's header).
              Text(
                DateFormat.MMMEd(l10n.localeName).format(DateTime.now()),
                style: TextStyle(
                  color: Colors.white.withValues(alpha: .85),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Scales down instead of overflowing on narrow screens / long
          // translations of "left".
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                RepaintBoundary(
                  child: ValueListenableBuilder<String>(
                    valueListenable: provider.countdown,
                    builder: (context, value, _) => Text(
                      value,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 52,
                        fontWeight: FontWeight.bold,
                        letterSpacing: -1,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  l10n.left.toLowerCase(),
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.7),
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          if (provider.prayerTimes.isNotEmpty) ...[
            const SizedBox(height: 20),
            HomePrayerTimeline(provider: provider),
          ],
        ],
      ),
    );
  }

  /// Today's prayers marked so far, with a hint that the banner's dots mark
  /// them; opens the Prayer Tracker.
  Widget _buildTrackerStrip() {
    final l10n = AppLocalizations.of(context);
    final accent = AppColors.adaptiveAccent(context);
    final store = PrayerTrackerStore.instance..ensureLoaded();
    return Material(
      color: AppColors.adaptiveCard(context, lightAlpha: .72),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          AnalyticsService().trackButtonTap('home', 'open_prayer_tracker');
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => const PrayerScreenAds(
                nativeType: ScreenAds.pray,
                bannerType: ScreenAds.pray,
                child: PrayerTrackerPage(),
              ),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.fromLTRB(14, 10, 8, 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.adaptiveBorder(context)),
          ),
          child: ListenableBuilder(
            listenable: store,
            builder: (context, _) {
              final now = DateTime.now();
              final today = DateTime(now.year, now.month, now.day);
              final excused = store.isExcused(today);
              return Row(
                children: [
                  Icon(AppIcons.factCheck, color: accent, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          excused
                              ? l10n.periodExcusedDay
                              : l10n.prayedToday(store.prayedCount(today)),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.body(
                            context,
                            size: 13,
                            weight: FontWeight.w800,
                          ),
                        ),
                        if (!excused && store.prayedCount(today) < 5) ...[
                          const SizedBox(height: 2),
                          Text(
                            l10n.tapTimelineToMark,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.caption(context, size: 11),
                          ),
                        ],
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            for (final prayer in PrayerType.values)
                              Expanded(
                                child: Container(
                                  height: 5,
                                  margin: const EdgeInsets.only(right: 4),
                                  decoration: BoxDecoration(
                                    color: store.isPrayed(today, prayer)
                                        ? accent
                                        : AppColors.adaptiveBorder(
                                            context,
                                            alpha: .3,
                                          ),
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    AppIcons.chevronRight,
                    color: accent,
                    size: 22,
                    semanticLabel: l10n.prayerTracker,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
