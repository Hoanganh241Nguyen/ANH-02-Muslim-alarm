import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../core/services/analytics_service.dart';
import '../../../../core/services/gift_wheel_service.dart';
import '../../../../core/theme/app_skin.dart';
import '../../../../core/theme/skin_backdrop.dart';
import '../../../../core/theme/skin_controller.dart';
import '../../../../core/widgets/art_card.dart' show OnArt;
import '../../../../language/generated/app_localizations.dart';
import '../../../holy_message/holy_message_card.dart';
import '../../../tasbih/presentation/providers/tasbih_provider.dart';
import '../pages/skin_page.dart' show skinName;
import 'prayer_periods_preview.dart';
import 'wheel_dialog_card.dart';

/// A slice in words, for the table of chances.
String wheelPrizeName(AppLocalizations l10n, WheelPrizeKind kind, int amount) =>
    switch (kind) {
      WheelPrizeKind.points => l10n.giftWheelPrizePoints(amount),
      WheelPrizeKind.spins => l10n.giftWheelPrizeSpins(amount),
      WheelPrizeKind.skin => l10n.giftWheelPrizeSkin(amount),
      WheelPrizeKind.bead => l10n.giftWheelPrizeBead(amount),
    };

TasbihBeadShape _bead(WheelWin win) =>
    TasbihBeadShape.values.firstWhere((b) => b.trialKey == win.item);

String _itemName(AppLocalizations l10n, WheelWin win) =>
    win.kind == WheelPrizeKind.skin
    ? skinName(l10n, AppSkins.byId(win.item))
    : _bead(win).localizedName(l10n);

/// The line under the wheel once it has stopped.
String wheelWinText(AppLocalizations l10n, WheelWin win) => switch (win.kind) {
  WheelPrizeKind.points => l10n.giftWheelWon(win.amount),
  WheelPrizeKind.spins => l10n.giftWheelPrizeSpins(win.amount),
  WheelPrizeKind.skin || WheelPrizeKind.bead => l10n.giftWheelWonItem(
    _itemName(l10n, win),
    win.amount,
  ),
};

/// A skin or bead won on the wheel, open already: use it now or later.
class WheelPrizeDialog extends StatelessWidget {
  const WheelPrizeDialog({super.key, required this.win});

  final WheelWin win;

  static Future<void> show(BuildContext context, WheelWin win) async {
    HapticFeedback.mediumImpact();
    final tasbih = Provider.of<TasbihProvider?>(context, listen: false);
    final use = await showDialog<bool>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: .65),
      builder: (_) => WheelPrizeDialog(win: win),
    );
    if (use != true) return;
    try {
      AnalyticsService().trackButtonTap('wheel', 'use_${win.item}');
    } catch (_) {} // Needs Firebase; never blocks the prize.
    win.kind == WheelPrizeKind.skin
        ? SkinController.instance.select(AppSkins.byId(win.item))
        : tasbih?.setBeadShape(_bead(win));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isSkin = win.kind == WheelPrizeKind.skin;
    return WheelDialogCard(
      picture: isSkin
          ? _SkinPicture(skin: AppSkins.byId(win.item))
          : Image.asset(_bead(win).imageAsset, height: 130),
      heading: isSkin ? l10n.giftWheelSkinWon : l10n.giftWheelBeadWon,
      title: wheelWinText(l10n, win),
      body: l10n.giftWheelItemBody,
      actions: [
        HolyMessageButton(
          label: l10n.giftWheelLater,
          gold: false,
          onPressed: () => Navigator.pop(context, false),
        ),
        HolyMessageButton(
          label: l10n.giftWheelUseNow,
          onPressed: () => Navigator.pop(context, true),
        ),
      ],
    );
  }
}

class _SkinPicture extends StatelessWidget {
  const _SkinPicture({required this.skin});

  final AppSkin skin;

  @override
  Widget build(BuildContext context) {
    final height = (MediaQuery.sizeOf(context).height * .28).clamp(
      130.0,
      220.0,
    );
    return Container(
      width: height * .62,
      height: height,
      clipBehavior: Clip.antiAlias,
      foregroundDecoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: OnArt.gold.withValues(alpha: .7), width: 1.4),
      ),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
      child: skin.followsPrayerTimes
          ? const PrayerPeriodsPreview()
          : SkinBackdropView(skin: skin, scale: .5),
    );
  }
}
