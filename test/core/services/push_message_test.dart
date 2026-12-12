import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/offline/offline_gate.dart';
import 'package:h01_muslim_alarm/core/services/push_message.dart';

void main() {
  group('PushMessage.fromData', () {
    test('update opens the store', () {
      final push = PushMessage.fromData({
        'open': ' Update ',
        'campaign': 'v13',
      });
      expect(push.isUpdate, isTrue);
      expect(push.isTool, isFalse);
      expect(push.campaign, 'v13');
    });

    test('a tool id opens that tool', () {
      final push = PushMessage.fromData({'open': 'azkar'});
      expect(push.isTool, isTrue);
      expect(push.open, 'azkar');
    });

    test('nothing, or something unknown, just opens the app', () {
      for (final data in [
        <String, dynamic>{},
        {'open': ''},
        {'open': 'not_a_tool'},
      ]) {
        final push = PushMessage.fromData(data);
        expect(push.open, isNull);
        expect(push.isUpdate, isFalse);
        expect(push.isTool, isFalse);
      }
    });

    test('tool ids are the ones the toolkit uses', () {
      expect(PushMessage.tools, {
        'quran',
        OfflineFeature.qibla,
        OfflineFeature.tasbih,
        OfflineFeature.names,
        OfflineFeature.calendar,
        OfflineFeature.message,
        OfflineFeature.gallery,
        OfflineFeature.azkar,
        OfflineFeature.khatm,
        OfflineFeature.zakat,
        OfflineFeature.guide,
        OfflineFeature.qada,
        OfflineFeature.ramadan,
        OfflineFeature.fasting,
      });
    });
  });

  group('payload of a push shown by the app', () {
    test('survives the round trip', () {
      const push = PushMessage(id: 'm1', open: 'quran', campaign: 'back_3d');
      final back = PushMessage.fromPayload(push.toPayload())!;
      expect(back.id, 'm1');
      expect(back.open, 'quran');
      expect(back.campaign, 'back_3d');
    });

    test('without data it still counts as a push', () {
      final back = PushMessage.fromPayload(const PushMessage().toPayload())!;
      expect(back.id, isNull);
      expect(back.open, isNull);
      expect(back.campaign, isNull);
    });

    test('a prayer alarm payload is not a push', () {
      expect(PushMessage.fromPayload('{"id":1,"prayerName":"Fajr"}'), isNull);
      expect(PushMessage.fromPayload('Fajr'), isNull);
      expect(PushMessage.fromPayload(null), isNull);
    });
  });
}
