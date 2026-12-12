import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../../language/generated/app_localizations.dart';
import '../widgets/points_celebration.dart';
import 'analytics_service.dart';
import 'reward_points_service.dart';

/// "Invite friends" (Settings): the user shares a Play link to Quran Pro
/// and earns [DailyTask.invite]'s Points once a day; a friend who installs
/// from that link gets [friendPoints] on their first launch (read from the
/// Play install referrer, Android only; no server needed).
class InviteService {
  InviteService._();
  static final InviteService instance = InviteService._();

  static const String packageId = 'com.hastudio.quran.pro';

  /// Points a friend gets for installing from an invite link.
  static const int friendPoints = 100;

  /// Points the inviter gets, once a day.
  static int get inviterPoints => DailyTask.invite.points;

  /// Tags the Play link: the friend's install carries it as its referrer
  /// (and Firebase Analytics shows it as the install source).
  static const String _referrer =
      'utm_source=invite&utm_medium=friend&utm_campaign=invite_friends';

  static final String link =
      'https://play.google.com/store/apps/details?id=$packageId'
      '&referrer=${Uri.encodeComponent(_referrer)}';

  static const MethodChannel _channel = MethodChannel(
    'com.noorquran.app/install_referrer',
  );

  static const String _boxName = 'invite';
  static const String _kChecked = 'referrer_checked';
  static const String _kPending = 'welcome_pending';

  /// Opens the share sheet with the invite message, then gives the daily
  /// Points (the share sheet cannot tell whether it was sent, so opening
  /// it counts; once a day keeps that fair).
  Future<void> share(BuildContext context, {required String from}) async {
    final l10n = AppLocalizations.of(context);
    final box = context.findRenderObject() as RenderBox?;
    AnalyticsService().trackEvent('invite_share', params: {'from': from});
    try {
      await SharePlus.instance.share(
        ShareParams(
          text: l10n.inviteShareMessage(friendPoints, link),
          subject: l10n.inviteFriends,
          sharePositionOrigin: box == null
              ? null
              : box.localToGlobal(Offset.zero) & box.size,
        ),
      );
    } catch (e) {
      debugPrint('[Invite] share failed: $e');
      return;
    }
    RewardPointsService.instance.complete(DailyTask.invite);
  }

  /// First launch only: was the app installed from an invite link? Then the
  /// friend's welcome Points, shown by [showWelcomeIfPending] on Home.
  Future<void> checkInstallReferrer() async {
    if (!Platform.isAndroid) return;
    try {
      final box = await Hive.openBox(_boxName);
      if (box.get(_kChecked) == true) return;
      final referrer = await _channel
          .invokeMethod<String>('getReferrer')
          .timeout(const Duration(seconds: 10));
      // Only a definite answer ends the check: a timeout tries again on
      // the next launch.
      await box.put(_kChecked, true);
      if (referrer == null || !referrer.contains('utm_source=invite')) return;
      RewardPointsService.instance.grantBonus(
        friendPoints,
        reason: 'invite_welcome',
      );
      await box.put(_kPending, true);
      AnalyticsService().trackEvent('invite_install');
    } catch (e) {
      debugPrint('[Invite] referrer check failed: $e');
    }
  }

  /// Tells the friend about their welcome Points, once, on Home.
  Future<void> showWelcomeIfPending(BuildContext context) async {
    try {
      final box = await Hive.openBox(_boxName);
      if (box.get(_kPending) != true || !context.mounted) return;
      await box.put(_kPending, false);
      if (!context.mounted) return;
      await showPointsCelebration(
        context,
        points: friendPoints,
        balance: RewardPointsService.instance.balance,
        title: AppLocalizations.of(context).inviteWelcomeTitle,
      );
    } catch (e) {
      debugPrint('[Invite] welcome failed: $e');
    }
  }
}
