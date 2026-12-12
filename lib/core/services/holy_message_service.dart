import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../features/holy_message/holy_message_card.dart';
import '../../features/holy_message/holy_message_page.dart';
import '../../language/generated/app_localizations.dart';
import '../widgets/art_card.dart';
import 'analytics_service.dart';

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

  int? _lastIndex;

  /// The messages in turn, from a random one: never the same twice in a row.
  int nextIndex() => _lastIndex =
      ((_lastIndex ?? getRandomMessageIndex()) + 1) % _messageCount;

  /// Today's message: the same one all day.
  int todayMessageIndex() {
    final now = DateTime.now();
    return (now.year * 372 + now.month * 31 + now.day) % _messageCount;
  }

  /// Opens today's message screen (from the Home toolkit or the teaser);
  /// counts as today's message seen.
  Future<void> showMessage(BuildContext context, {String source = 'toolkit'}) {
    AnalyticsService().trackButtonTap('holy_message', 'open_$source');
    unawaited(markAsShown());
    return Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => HolyMessagePage(messageIndex: todayMessageIndex()),
      ),
    );
  }

  /// On each app open until today's message has been opened: a teaser the
  /// user taps to open the message (no ad to get in). Completes when it is
  /// closed (or at once when there is nothing to show).
  Future<void> showDailyMessageIfNeeded(BuildContext context) async {
    if (!shouldShowMessage()) return;
    if (!context.mounted || ModalRoute.of(context)?.isCurrent != true) {
      return;
    }
    final open = await showDialog<bool>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: .6),
      builder: (_) => const _HolyMessageTeaser(),
    );
    if (open == true && context.mounted) {
      await showMessage(context, source: 'teaser');
    }
  }
}

/// "You received a sacred message today!": a card in the middle of the screen
/// with one button to open the message. A tap beside it or back closes it.
class _HolyMessageTeaser extends StatelessWidget {
  const _HolyMessageTeaser();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.all(24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 400),
        child: HolyMessageCard(
          art: CardArt.sacredMessage,
          body: Column(
            children: [
              Text(
                l10n.holyMessageTeaserTitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: OnArt.title,
                  fontSize: 22,
                  height: 1.3,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.holyMessageTeaserSubtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: OnArt.caption,
                  fontSize: 14.5,
                  height: 1.4,
                ),
              ),
            ],
          ),
          actions: HolyMessageButton(
            label: l10n.holyMessageOpen,
            icon: Icons.auto_awesome_rounded,
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ),
      ),
    );
  }
}
