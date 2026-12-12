import 'dart:convert';

/// What a push message asks the app to do, read from the "custom data" of a
/// Firebase Messaging campaign (docs/push_notifications.md):
///
/// * `open`: `update` (the Google Play listing), a tool ([tools]), or
///   nothing (just the app);
/// * `campaign`: a short name for the reports.
class PushMessage {
  const PushMessage({this.id, this.open, this.campaign});

  /// Opens Google Play.
  static const update = 'update';

  /// Tools a message can open; the ids Home's toolkit uses.
  static const tools = {
    'quran',
    'qibla',
    'tasbih',
    'names',
    'calendar',
    'message',
    'gallery',
    'azkar',
    'khatm',
    'zakat',
    'guide',
    'qada',
    'ramadan',
    'fasting',
  };

  /// Marks the payload of a push shown by the app itself, so a tap on it is
  /// told apart from a prayer alarm's (NotificationService has one handler).
  static const _payloadPrefix = 'push:';

  final String? id;

  /// [update], one of [tools], or null.
  final String? open;
  final String? campaign;

  bool get isUpdate => open == update;
  bool get isTool => open != null && !isUpdate;

  /// Unknown values of `open` (a typo, a tool newer than this version) just
  /// open the app.
  factory PushMessage.fromData(Map<String, dynamic> data, {String? id}) {
    String? text(String key) {
      final value = data[key]?.toString().trim() ?? '';
      return value.isEmpty ? null : value;
    }

    final open = text('open')?.toLowerCase();
    return PushMessage(
      id: id,
      open: open == update || tools.contains(open) ? open : null,
      campaign: text('campaign'),
    );
  }

  String toPayload() =>
      _payloadPrefix +
      jsonEncode({'id': id, 'open': open, 'campaign': campaign});

  /// Null when [payload] is not a push (a prayer alarm).
  static PushMessage? fromPayload(String? payload) {
    if (payload == null || !payload.startsWith(_payloadPrefix)) return null;
    try {
      final data = jsonDecode(payload.substring(_payloadPrefix.length));
      if (data is Map<String, dynamic>) {
        return PushMessage.fromData(data, id: data['id'] as String?);
      }
    } catch (_) {}
    return const PushMessage();
  }
}
