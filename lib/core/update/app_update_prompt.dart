import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../injection_container.dart' as di;
import '../../language/generated/app_localizations.dart';
import '../services/analytics_service.dart';
import '../services/remote_config_service.dart';
import '../theme/skin_controller.dart';
import '../widgets/app_icon.dart';

/// "A new version is available": shown on Home, once per app session, when
/// Remote Config's `latest_version` is newer than the installed version.
/// "Update now" opens the Google Play listing.
class AppUpdatePrompt {
  AppUpdatePrompt._();

  static const _package = 'com.hastudio.quran.pro';
  static bool _shownThisSession = false;
  static String? _installed;

  /// Reads the installed version once at startup, so Main can decide on
  /// its first frame whether the dialog comes before Home's ads.
  static Future<void> init() async {
    try {
      _installed = (await PackageInfo.fromPlatform()).version;
    } catch (_) {}
  }

  /// Whether to show the dialog now (needs [init]).
  static bool get shouldShowNow {
    final installed = _installed;
    if (_shownThisSession || installed == null) return false;
    final latest = di.sl<RemoteConfigService>().latestVersion;
    return latest.isNotEmpty && isNewer(latest, installed);
  }

  /// The installed version is the newest one, as far as Remote Config says.
  static bool get isUpToDate {
    final installed = _installed;
    if (installed == null) return false;
    final latest = di.sl<RemoteConfigService>().latestVersion;
    return latest.isNotEmpty && !isNewer(latest, installed);
  }

  /// No dialog in this session: the user is already on the way to the store.
  static void skipThisSession() => _shownThisSession = true;

  static Future<bool> shouldShow() async {
    if (_installed == null) await init();
    return shouldShowNow;
  }

  /// True when [latest] (e.g. "1.2.0") is above [current] ("1.1.6+14").
  static bool isNewer(String latest, String current) {
    List<int> parts(String v) => v
        .split('+')
        .first
        .split('.')
        .map((p) => int.tryParse(p.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0)
        .toList();
    final a = parts(latest), b = parts(current);
    for (var i = 0; i < 3; i++) {
      final x = i < a.length ? a[i] : 0, y = i < b.length ? b[i] : 0;
      if (x != y) return x > y;
    }
    return false;
  }

  static Future<void> show(BuildContext context) async {
    _shownThisSession = true;
    AnalyticsService().trackEvent('app_update_prompt_show');
    final update = await showDialog<bool>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: .65),
      builder: (_) => const _UpdateDialog(),
    );
    AnalyticsService().trackButtonTap(
      'app_update_prompt',
      update == true ? 'update' : 'close',
    );
    if (update == true) await openStore();
  }

  /// Opens the app's Google Play listing.
  static Future<void> openStore() async {
    var opened = false;
    try {
      opened = await launchUrl(
        Uri.parse('market://details?id=$_package'),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      // No Play Store app: fall back to the web listing.
    }
    if (!opened) {
      await launchUrl(
        Uri.parse('https://play.google.com/store/apps/details?id=$_package'),
        mode: LaunchMode.externalApplication,
      );
    }
  }
}

class _UpdateDialog extends StatelessWidget {
  const _UpdateDialog();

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
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .4),
              blurRadius: 30,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Faint eight-point stars in the corners, like the app's cards.
            Positioned(
              left: -30,
              top: -30,
              child: _Star(size: 110, color: gold.withValues(alpha: .07)),
            ),
            Positioned(
              right: 36,
              bottom: 70,
              child: _Star(size: 54, color: gold.withValues(alpha: .06)),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 30, 24, 22),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _Medallion(gold: gold, inner: skin.primaryDeep),
                  const SizedBox(height: 22),
                  Text(
                    l10n.appUpdateTitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: skin.ink,
                      fontSize: 21,
                      fontWeight: FontWeight.w700,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    l10n.appUpdateBody,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: skin.secondaryText,
                      fontSize: 14.5,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: gold,
                        foregroundColor: skin.primaryDeep,
                        shape: const StadiumBorder(),
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      onPressed: () => Navigator.pop(context, true),
                      icon: const AppIcon(
                        Icons.system_update_rounded,
                        size: 20,
                      ),
                      label: Text(l10n.appUpdateNow),
                    ),
                  ),
                  const SizedBox(height: 4),
                  TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    style: TextButton.styleFrom(
                      foregroundColor: skin.secondaryText,
                    ),
                    child: Text(l10n.appUpdateLater),
                  ),
                ],
              ),
            ),
            Positioned(
              right: 10,
              top: 10,
              child: IconButton(
                onPressed: () => Navigator.pop(context, false),
                icon: AppIcon(Icons.close_rounded, color: skin.secondaryText),
                tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Gold ring with an eight-point star and the update arrow, plus a crescent.
class _Medallion extends StatelessWidget {
  const _Medallion({required this.gold, required this.inner});

  final Color gold;
  final Color inner;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      height: 120,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: gold.withValues(alpha: .35), blurRadius: 28),
              ],
            ),
          ),
          _Star(size: 116, color: gold),
          _Star(size: 104, color: inner),
          Container(
            width: 74,
            height: 74,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: inner,
              border: Border.all(color: gold, width: 2),
            ),
            child: AppIcon(Icons.download_rounded, color: gold, size: 40),
          ),
          Positioned(
            right: 4,
            top: 2,
            child: AppIcon(Icons.nightlight_round, color: gold, size: 22),
          ),
        ],
      ),
    );
  }
}

/// Rub el Hizb: two overlapping squares.
class _Star extends StatelessWidget {
  const _Star({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final side = size / 1.414;
    Widget square(double angle) => Transform.rotate(
      angle: angle,
      child: Container(
        width: side,
        height: side,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(size * .05),
        ),
      ),
    );
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [square(0), square(0.7854)],
      ),
    );
  }
}
