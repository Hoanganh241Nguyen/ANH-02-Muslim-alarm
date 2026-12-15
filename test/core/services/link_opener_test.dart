// The plugins' own test doubles.
// ignore_for_file: depend_on_referenced_packages

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/services/link_opener.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:url_launcher_platform_interface/link.dart';
import 'package:url_launcher_platform_interface/url_launcher_platform_interface.dart';

/// A phone with no browser: opening outside the app throws, as on Android.
class _NoBrowser extends UrlLauncherPlatform with MockPlatformInterfaceMixin {
  _NoBrowser({required this.inAppWorks});

  final bool inAppWorks;
  final modes = <PreferredLaunchMode>[];

  @override
  LinkDelegate? get linkDelegate => null;

  @override
  Future<bool> launchUrl(String url, LaunchOptions options) async {
    modes.add(options.mode);
    if (inAppWorks && options.mode == PreferredLaunchMode.inAppWebView) {
      return true;
    }
    throw PlatformException(code: 'ACTIVITY_NOT_FOUND');
  }
}

void main() {
  test('a web page opens in the app when the phone has no browser', () async {
    UrlLauncherPlatform.instance = _NoBrowser(inAppWorks: true);
    expect(await openLink(Uri.parse('https://example.com/terms')), isTrue);
  });

  test('never throws when nothing can open the link', () async {
    UrlLauncherPlatform.instance = _NoBrowser(inAppWorks: false);
    expect(await openLink(Uri.parse('https://example.com/terms')), isFalse);
  });

  test('a store link is not tried in the in-app page', () async {
    final phone = _NoBrowser(inAppWorks: true);
    UrlLauncherPlatform.instance = phone;
    expect(await openLink(Uri.parse('market://details?id=a')), isFalse);
    expect(phone.modes, [PreferredLaunchMode.externalApplication]);
  });
}
