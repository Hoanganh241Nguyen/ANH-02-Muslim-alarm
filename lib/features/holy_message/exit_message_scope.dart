import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/services/analytics_service.dart';
import '../../core/services/holy_message_service.dart';
import '../../core/services/premium_service.dart';
import '../../core/services/remote_config_service.dart';
import '../../injection_container.dart';
import '../../language/generated/app_localizations.dart';
import '../shop/presentation/pages/shop_page.dart';
import 'holy_message_card.dart';

/// Wraps a screen opened from Home: going back (system back or the app bar
/// arrow, which must use maybePop) first shows an Islamic reminder with
/// "Continue", which leaves the screen, and "Premium", which opens the
/// paywall. Shown on every back, with or without an interstitial after it; an
/// ad only comes after "Continue".
///
/// Not for Premium users, nor with `exit_message_on_off` off.
class ExitMessageScope extends StatefulWidget {
  const ExitMessageScope({
    super.key,
    required this.screen,
    required this.child,
    this.paywall = _shopPage,
  });

  /// Names the screen in analytics.
  final String screen;
  final Widget child;

  /// Replaced in tests.
  final WidgetBuilder paywall;

  /// Off in tests, which have no Firebase.
  @visibleForTesting
  static bool tracking = true;

  static Widget _shopPage(BuildContext context) => const ShopPage();

  static bool get _switchedOn =>
      !sl.isRegistered<RemoteConfigService>() ||
      sl<RemoteConfigService>().exitMessageOn;

  @override
  State<ExitMessageScope> createState() => _ExitMessageScopeState();
}

enum _ExitChoice { leave, premium }

class _ExitMessageScopeState extends State<ExitMessageScope> {
  late final bool _on = ExitMessageScope._switchedOn;

  /// The reminder is up: another back does not open a second one.
  bool _asking = false;

  Future<void> _onBack() async {
    if (_asking) return;
    _asking = true;
    try {
      await _ask();
    } finally {
      _asking = false;
    }
  }

  Future<void> _ask() async {
    final params = {'from': widget.screen};
    if (ExitMessageScope.tracking) {
      unawaited(
        AnalyticsService().trackEvent('exit_message_show', params: params),
      );
    }
    final choice = await showDialog<_ExitChoice>(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withValues(alpha: .6),
      builder: (_) =>
          _ExitMessageDialog(index: HolyMessageService.instance.nextIndex()),
    );
    if (!mounted) return;
    final premium = choice == _ExitChoice.premium;
    if (ExitMessageScope.tracking) {
      unawaited(
        AnalyticsService().trackButtonTap(
          'exit_message',
          premium ? 'premium' : 'continue',
          params: params,
        ),
      );
    }
    if (premium) {
      await Navigator.of(
        context,
      ).push<void>(MaterialPageRoute(builder: widget.paywall));
    } else {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: PremiumService.instance.active,
    builder: (context, child) => PopScope(
      canPop: !_on || PremiumService.instance.active.value,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) unawaited(_onBack());
      },
      child: child!,
    ),
    child: widget.child,
  );
}

class _ExitMessageDialog extends StatelessWidget {
  const _ExitMessageDialog({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    void choose(_ExitChoice choice) => Navigator.of(context).pop(choice);

    // Back again: the user wants out.
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) choose(_ExitChoice.leave);
      },
      child: Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: HolyMessageCard(
            art: holyMessageArt[index % holyMessageArt.length],
            body: Column(
              children: [
                HolyMessageHeading(l10n.holyMessage),
                const SizedBox(height: 14),
                HadithText(HolyMessageService.messageAt(l10n, index)),
              ],
            ),
            actions: Row(
              children: [
                Expanded(
                  child: HolyMessageButton(
                    label: l10n.continueLabel,
                    gold: false,
                    onPressed: () => choose(_ExitChoice.leave),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: HolyMessageButton(
                    // The plan's name, the same in every language.
                    label: 'Premium',
                    icon: Icons.workspace_premium_rounded,
                    onPressed: () => choose(_ExitChoice.premium),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
