import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opens [uri] outside the app. Never throws: launchUrl does when no app on
/// the phone can open the link (no browser, or it is disabled). A web page
/// then opens inside the app instead. False when nothing could open it.
Future<bool> openLink(Uri uri) async {
  if (await _launch(uri, LaunchMode.externalApplication)) return true;
  if (!uri.isScheme('https') && !uri.isScheme('http')) return false;
  return _launch(uri, LaunchMode.inAppWebView);
}

Future<bool> _launch(Uri uri, LaunchMode mode) async {
  try {
    return await launchUrl(uri, mode: mode);
  } catch (e) {
    debugPrint('Could not open ${uri.scheme}://${uri.host} ($mode): $e');
    return false;
  }
}
