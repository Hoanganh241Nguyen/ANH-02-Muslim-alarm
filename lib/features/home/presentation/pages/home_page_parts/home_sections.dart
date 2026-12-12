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
          AppIcon(
            AppIcons.locationSearching,
            color: AppColors.emerald,
            size: 30,
          ),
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
            icon: const AppIcon(AppIcons.refresh, size: 18),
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

  /// Pinned above the scrolling content so it can hide on scroll. The city
  /// the prayer times are for stands where the other tabs have their title.
  Widget _buildTopBar(BuildContext context, PrayerTimeProvider prayerProvider) {
    final textColor = AppColors.adaptiveInk(context);
    final l10n = AppLocalizations.of(context);
    return AppTopBar(
      titleChild: MediaQuery.withClampedTextScaling(
        maxScaleFactor: 1.15,
        child: _buildLocation(context, prayerProvider),
      ),
      actions: [
        // Settings used to be a bottom-nav tab.
        // The red number: what keeps the adhan from ringing on time.
        AlarmHealthBuilder(
          builder: (context, issues) => Stack(
            clipBehavior: Clip.none,
            children: [
              AppTopBarIcon(
                icon: Icons.settings_rounded,
                color: textColor,
                tooltip: l10n.settings,
                onTap: () => AppSettingsSheet.show(context),
              ),
              PositionedDirectional(
                top: -4,
                end: -4,
                child: IgnorePointer(child: IssueBadge(count: issues.length)),
              ),
            ],
          ),
        ),
        // New themes: pulses with a "NEW" tag until opened once.
        const SkinShortcutButton(),
        // Premium last, where every tab has it.
        const AppSettingsButton(),
      ],
      padding: EdgeInsets.fromLTRB(
        20,
        MediaQuery.paddingOf(context).top + 10,
        20,
        12,
      ),
      titleColor: textColor,
    );
  }

  /// The time and date, and the gift wheel under the bar's last button.
  Widget _buildHeader() {
    return const Row(
      children: [
        Expanded(child: HomeClock()),
        SizedBox(width: 12),
        GiftWheelButton(),
      ],
    );
  }

  /// The city over its country (or why the place may be off); opens the
  /// location picker. When a fix is on offer it takes the second line.
  Widget _buildLocation(
    BuildContext context,
    PrayerTimeProvider prayerProvider,
  ) {
    final accent = AppColors.adaptiveAccent(context);
    final l10n = AppLocalizations.of(context);
    final place = _locationLabel(prayerProvider, l10n);
    final comma = place.indexOf(', ');
    final city = comma < 0 ? place : place.substring(0, comma);
    final rest = comma < 0 ? null : place.substring(comma + 2);
    final fix = _showLocationAction(prayerProvider);
    // Three buttons leave little room: a long name gets two smaller lines,
    // and the country makes way for them.
    final long = city.length > 14;
    final caption = switch (prayerProvider.locationSource) {
      LocationSource.estimated => l10n.estimatedLocation,
      _ when long => null,
      LocationSource.manual => rest ?? l10n.locationManual,
      _ => rest,
    };

    return Semantics(
      button: true,
      label: '${l10n.location}: $place',
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          AnalyticsService().trackButtonTap('home', 'location_change');
          LocationPickerPage.open(context);
        },
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Row(
            children: [
              AppIcon(AppIcons.locationOn, color: accent, size: 22),
              const SizedBox(width: 6),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: ExcludeSemantics(
                            child: Text(
                              city,
                              maxLines: long ? 2 : 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: city.length > 9 ? 14.5 : 17,
                                height: 1.25,
                                fontWeight: FontWeight.w800,
                                color: AppColors.adaptiveInk(context),
                              ),
                            ),
                          ),
                        ),
                        AppIcon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 20,
                          color: accent,
                        ),
                      ],
                    ),
                    if (fix)
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: prayerProvider.resolveLocationIssue,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Text(
                            _locationActionLabel(prayerProvider, l10n),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: accent,
                              decoration: TextDecoration.underline,
                              decorationColor: accent,
                            ),
                          ),
                        ),
                      )
                    else if (caption != null)
                      ExcludeSemantics(
                        child: Text(
                          caption,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            height: 1.25,
                            fontWeight: FontWeight.w600,
                            color: AppColors.adaptiveSecondaryText(context),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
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

  Widget _buildTrackerStrip() => PrayedTodayCard(
    onTap: () {
      AnalyticsService().trackButtonTap('home', 'open_prayer_tracker');
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => const ExitMessageScope(
            screen: 'prayer_tracker',
            child: PrayerScreenAds(
              nativeType: ScreenAds.pray,
              bannerType: ScreenAds.pray,
              child: PrayerTrackerPage(),
            ),
          ),
        ),
      );
    },
  );
}
