import 'package:flutter/material.dart';

import '../../language/generated/app_localizations.dart';
import '../services/analytics_service.dart';
import '../theme/skin_controller.dart';
import 'offline_gate.dart';
import '../widgets/app_icon.dart';
import '../widgets/base_app_bar.dart';
import '../widgets/scroll_fade.dart';

/// Shows [builder]'s page, or, while [feature] is gated offline, a screen
/// asking for a connection. The page opens by itself once the internet is
/// back, wherever it was opened from.
class OfflineGuard extends StatelessWidget {
  const OfflineGuard({super.key, required this.feature, required this.builder});

  final String feature;
  final WidgetBuilder builder;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: OfflineGate.instance.online,
      builder: (context, _, _) => OfflineGate.instance.blocks(feature)
          ? _OfflineScreen(feature: feature)
          : builder(context),
    );
  }
}

/// Dims [child] with a small cloud-off badge while [feature] is gated
/// offline, so entries that would only show the offline screen look it.
class OfflineDim extends StatelessWidget {
  const OfflineDim({
    super.key,
    required this.feature,
    required this.child,
    this.badgeInset = 8,
    this.badgeSize = 16,
  });

  final String feature;
  final Widget child;
  final double badgeInset;
  final double badgeSize;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: OfflineGate.instance.online,
      child: child,
      builder: (context, _, child) {
        if (!OfflineGate.instance.blocks(feature)) return child!;
        return Stack(
          clipBehavior: Clip.none,
          fit: StackFit.passthrough,
          children: [
            Opacity(opacity: .45, child: child),
            PositionedDirectional(
              top: badgeInset,
              end: badgeInset,
              child: IgnorePointer(
                child: AppIcon(
                  Icons.cloud_off_rounded,
                  size: badgeSize,
                  color: SkinController.current.accent,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Runs [action] now, or, while [feature] is gated offline, opens the
/// offline screen first; [action] then runs by itself once back online.
Future<void> runOrWaitOnline(
  BuildContext context,
  String feature,
  VoidCallback action,
) async {
  if (!OfflineGate.instance.blocks(feature)) {
    action();
    return;
  }
  final navigator = Navigator.of(context);
  var opened = false;
  await navigator.push(
    MaterialPageRoute<void>(
      builder: (_) => OfflineGuard(
        feature: feature,
        builder: (context) {
          if (!opened) {
            opened = true;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              navigator.pop();
              action();
            });
          }
          return const SizedBox.shrink();
        },
      ),
    ),
  );
}

class _OfflineScreen extends StatefulWidget {
  const _OfflineScreen({required this.feature});

  final String feature;

  @override
  State<_OfflineScreen> createState() => _OfflineScreenState();
}

class _OfflineScreenState extends State<_OfflineScreen> {
  bool _checking = false;

  @override
  void initState() {
    super.initState();
    AnalyticsService().trackEvent(
      'offline_gate_show',
      params: {'feature': widget.feature},
    );
  }

  Future<void> _retry() async {
    setState(() => _checking = true);
    final ok = await OfflineGate.instance.check();
    if (!mounted) return;
    setState(() => _checking = false);
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).offlineStill)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final skin = SkinController.current;
    final l10n = AppLocalizations.of(context);
    final gold = skin.accent;
    final available = [
      (Icons.menu_book_rounded, l10n.quran),
      (Icons.headphones_rounded, l10n.offlineDownloadedAudio),
      (Icons.access_time_rounded, l10n.offlinePrayerTimes),
    ];

    return Scaffold(
      backgroundColor: skin.background,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [skin.primaryDeep, skin.background],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: const AppBackButton(),
                ),
              ),
              Expanded(
                child: ScrollFade(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                    child: Column(
                      children: [
                        Container(
                          width: 104,
                          height: 104,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: skin.card,
                            border: Border.all(color: gold, width: 2),
                            boxShadow: [
                              BoxShadow(
                                color: gold.withValues(alpha: .3),
                                blurRadius: 26,
                              ),
                            ],
                          ),
                          child: AppIcon(
                            Icons.cloud_off_rounded,
                            color: gold,
                            size: 48,
                          ),
                        ),
                        const SizedBox(height: 22),
                        Text(
                          l10n.offlineTitle,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: skin.ink,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          l10n.offlineBody,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: skin.secondaryText,
                            fontSize: 14.5,
                            height: 1.45,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: skin.card.withValues(alpha: .7),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: gold.withValues(alpha: .3),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.offlineStillWorks,
                                style: TextStyle(
                                  color: gold,
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  for (final (icon, label) in available)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: gold.withValues(alpha: .12),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          AppIcon(icon, size: 15, color: gold),
                                          const SizedBox(width: 6),
                                          Text(
                                            label,
                                            style: TextStyle(
                                              color: skin.text,
                                              fontSize: 12.5,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                ],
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
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
                child: _OfflineActions(
                  checking: _checking,
                  onRetry: _retry,
                  skinGold: gold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Shown once per session when the app opens offline: what still works,
/// and a retry. Replaces the update dialog and paywall in that session.
class OfflineDialog {
  OfflineDialog._();

  static bool _shownThisSession = false;

  /// Whether this session already showed it: the update dialog then waits
  /// for the next session, even once the connection is back.
  static bool get shownThisSession => _shownThisSession;

  static bool get shouldShowNow =>
      !_shownThisSession && OfflineGate.instance.gating;

  static Future<void> show(BuildContext context) async {
    _shownThisSession = true;
    AnalyticsService().trackEvent('offline_dialog_show');
    await showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: .65),
      builder: (_) => const _OfflineDialog(),
    );
  }
}

class _OfflineDialog extends StatefulWidget {
  const _OfflineDialog();

  @override
  State<_OfflineDialog> createState() => _OfflineDialogState();
}

class _OfflineDialogState extends State<_OfflineDialog> {
  bool _checking = false;

  @override
  void initState() {
    super.initState();
    OfflineGate.instance.online.addListener(_onOnline);
  }

  @override
  void dispose() {
    OfflineGate.instance.online.removeListener(_onOnline);
    super.dispose();
  }

  // Back online while it is open: nothing left to say.
  void _onOnline() {
    if (OfflineGate.instance.online.value && mounted) Navigator.pop(context);
  }

  Future<void> _retry() async {
    setState(() => _checking = true);
    final ok = await OfflineGate.instance.check();
    if (!mounted || ok) return;
    setState(() => _checking = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).offlineStill)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final skin = SkinController.current;
    final l10n = AppLocalizations.of(context);
    final gold = skin.accent;
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 28),
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [skin.primaryDeep, skin.card, skin.background],
          ),
          border: Border.all(color: gold.withValues(alpha: .55), width: 1.4),
        ),
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 92,
              height: 92,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: skin.primaryDeep,
                border: Border.all(color: gold, width: 2),
                boxShadow: [
                  BoxShadow(color: gold.withValues(alpha: .3), blurRadius: 24),
                ],
              ),
              child: AppIcon(Icons.cloud_off_rounded, color: gold, size: 44),
            ),
            const SizedBox(height: 20),
            Text(
              l10n.offlineTitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: skin.ink,
                fontSize: 21,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              l10n.offlineDialogBody,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: skin.secondaryText,
                fontSize: 14.5,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 22),
            _OfflineActions(
              checking: _checking,
              onRetry: _retry,
              skinGold: gold,
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              style: TextButton.styleFrom(foregroundColor: skin.secondaryText),
              child: Text(l10n.offlineContinue),
            ),
          ],
        ),
      ),
    );
  }
}

/// "Turn on internet" (Android's Internet panel), then "Try again".
class _OfflineActions extends StatelessWidget {
  const _OfflineActions({
    required this.checking,
    required this.onRetry,
    required this.skinGold,
  });

  final bool checking;
  final VoidCallback onRetry;
  final Color skinGold;

  @override
  Widget build(BuildContext context) {
    final skin = SkinController.current;
    final l10n = AppLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: double.infinity,
          height: 52,
          child: FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: skinGold,
              foregroundColor: skin.primaryDeep,
              shape: const StadiumBorder(),
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            onPressed: OfflineGate.instance.openNetworkSettings,
            icon: const AppIcon(Icons.wifi_rounded, size: 20),
            label: Text(l10n.offlineTurnOn),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          height: 48,
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: skinGold,
              side: BorderSide(color: skinGold.withValues(alpha: .6)),
              shape: const StadiumBorder(),
            ),
            onPressed: checking ? null : onRetry,
            icon: checking
                ? SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: skinGold,
                    ),
                  )
                : const AppIcon(Icons.refresh_rounded, size: 18),
            label: Text(l10n.offlineRetry),
          ),
        ),
      ],
    );
  }
}
