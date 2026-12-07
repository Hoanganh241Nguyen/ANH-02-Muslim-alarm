import 'dart:math';
import 'package:flutter/material.dart';
import '../constants/app_icons.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../constants/app_colors.dart';
import '../theme/app_typography.dart';
import '../../language/generated/app_localizations.dart';

class HolyMessageService {
  HolyMessageService._();
  static final HolyMessageService instance = HolyMessageService._();

  static const String _lastShownKey = 'holy_message_last_shown';
  static const String _boxName = 'holy_messages_box';

  Future<void> init() async {
    await Hive.openBox(_boxName);
  }

  bool shouldShowMessage() {
    final box = Hive.box(_boxName);
    final lastShown = box.get(_lastShownKey) as String?;
    final today = DateTime.now().toIso8601String().split('T')[0];

    return lastShown != today;
  }

  Future<void> markAsShown() async {
    final box = Hive.box(_boxName);
    final today = DateTime.now().toIso8601String().split('T')[0];
    await box.put(_lastShownKey, today);
  }

  static const int _messageCount = 5;

  /// Localized daily reminder text for [index] (0-based).
  static String messageAt(AppLocalizations l10n, int index) {
    switch (index % _messageCount) {
      case 0:
        return l10n.holyMessageText1;
      case 1:
        return l10n.holyMessageText2;
      case 2:
        return l10n.holyMessageText3;
      case 3:
        return l10n.holyMessageText4;
      default:
        return l10n.holyMessageText5;
    }
  }

  int getRandomMessageIndex() => Random().nextInt(_messageCount);

  /// Shows a reminder now (from the Home toolkit), whatever the date; also
  /// counts as today's daily message.
  Future<void> showMessage(BuildContext context) {
    return showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: .6),
      builder: (context) => _HolyMessageDialog(
        messageIndex: getRandomMessageIndex(),
        onClose: () {
          markAsShown();
          Navigator.pop(context);
        },
      ),
    );
  }

  /// Shows today's message once a day; completes when it is closed (or at
  /// once when there is nothing to show).
  Future<void> showDailyMessageIfNeeded(BuildContext context) async {
    if (!shouldShowMessage()) return;
    if (!context.mounted || ModalRoute.of(context)?.isCurrent != true) {
      return;
    }
    final messageIndex = getRandomMessageIndex();
    await showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: .6),
      builder: (context) => _HolyMessageDialog(
        messageIndex: messageIndex,
        onClose: () {
          markAsShown();
          Navigator.pop(context);
        },
      ),
    );
  }
}

class _HolyMessageDialog extends StatelessWidget {
  const _HolyMessageDialog({required this.messageIndex, required this.onClose});

  final int messageIndex;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    // Ivory card in light mode; night emerald + gold (as in Settings) in dark.
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final text = isDark ? Colors.white : AppColors.ink;
    final accent = isDark ? AppColors.softGold : AppColors.emerald;
    final onAccent = isDark ? AppColors.darkBackground : Colors.white;
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 28),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 340),
        padding: const EdgeInsets.fromLTRB(22, 24, 22, 18),
        decoration: BoxDecoration(
          color: isDark ? AppColors.quranDarkBg : AppColors.selectorBg,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: AppColors.softGold.withValues(alpha: .22)),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.black.withValues(alpha: .4)
                  : AppColors.quranDarkBg.withValues(alpha: .24),
              blurRadius: 34,
              offset: const Offset(0, 18),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: Alignment.center,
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
                child: Icon(AppIcons.autoAwesome, color: accent, size: 30),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              AppLocalizations.of(context).holyMessage,
              textAlign: TextAlign.center,
              style: AppTypography.displayIslamic(color: text, size: 28),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.darkCard.withValues(alpha: .86)
                    : Colors.white.withValues(alpha: .5),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: accent.withValues(alpha: .08)),
              ),
              child: Text(
                HolyMessageService.messageAt(
                  AppLocalizations.of(context),
                  messageIndex,
                ),
                textAlign: TextAlign.center,
                style: AppTypography.body(
                  context,
                  color: text.withValues(alpha: .95),
                  size: 13,
                  weight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: onClose,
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
              child: Text(AppLocalizations.of(context).close),
            ),
          ],
        ),
      ),
    );
  }
}
