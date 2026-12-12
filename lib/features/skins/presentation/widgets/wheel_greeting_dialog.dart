import 'package:flutter/material.dart';

import '../../../../core/services/gift_wheel_service.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../holy_message/holy_message_card.dart';
import 'gift_wheel.dart';
import 'wheel_dialog_card.dart';

/// Tells about today's free spins on the first visit to Home of the day: the
/// welcome spins on the very first one, the daily spin after that.
class WheelGreetingDialog extends StatefulWidget {
  const WheelGreetingDialog({super.key});

  /// True when the user wants to open the wheel.
  static Future<bool> show(BuildContext context) async =>
      await showDialog<bool>(
        context: context,
        barrierColor: Colors.black.withValues(alpha: .65),
        builder: (_) => const WheelGreetingDialog(),
      ) ??
      false;

  @override
  State<WheelGreetingDialog> createState() => _WheelGreetingDialogState();
}

class _WheelGreetingDialogState extends State<WheelGreetingDialog>
    with SingleTickerProviderStateMixin {
  // Turns into place once as the dialog opens.
  late final AnimationController _turn = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  );
  late final Animation<double> _turns = CurvedAnimation(
    parent: _turn,
    curve: Curves.easeOutCubic,
  );

  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    MediaQuery.disableAnimationsOf(context) ? _turn.value = 1 : _turn.forward();
  }

  @override
  void dispose() {
    _turn.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final wheel = GiftWheelService.instance;
    final first = wheel.isFirstDay;
    final free = wheel.freeSpins;
    final total = wheel.spins;
    return WheelDialogCard(
      picture: SizedBox.square(
        dimension: (MediaQuery.sizeOf(context).height * .28).clamp(130, 220),
        child: GiftWheel(turns: _turns),
      ),
      heading: first
          ? l10n.giftWheelWelcomeHeading
          : l10n.giftWheelDailyHeading,
      title: first
          ? l10n.giftWheelWelcomeTitle(free)
          : l10n.giftWheelDailyTitle(free),
      body: first
          ? l10n.giftWheelWelcomeBody
          // Spins kept from ads are there too.
          : total > free
          ? l10n.giftWheelSubtitleSpins(total)
          : l10n.giftWheelDailyBody,
      actions: [
        HolyMessageButton(
          label: l10n.giftWheelLater,
          gold: false,
          onPressed: () => Navigator.pop(context, false),
        ),
        HolyMessageButton(
          label: l10n.giftWheelOpen,
          onPressed: () => Navigator.pop(context, true),
        ),
      ],
    );
  }
}
