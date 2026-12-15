import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/services/notification_service.dart';

void main() {
  test('a second request waits for the dialog already open', () async {
    final dialog = Completer<bool?>();
    var opened = 0;
    Future<bool?> ask() {
      opened++;
      return dialog.future;
    }

    final first = NotificationService.askOnce(ask);
    final second = NotificationService.askOnce(ask);
    dialog.complete(true);
    expect(await first, isTrue);
    expect(await second, isTrue);
    expect(opened, 1);
    // Answered: the next one may open a dialog again.
    expect(await NotificationService.askOnce(() async => false), isFalse);
  });

  test('a dialog opened elsewhere in the app is not an error', () async {
    Future<bool?> refused() async =>
        throw PlatformException(code: 'permissionRequestInProgress');
    expect(await NotificationService.askOnce(refused), isNull);
    expect(await NotificationService.askOnce(() async => true), isTrue);
  });
}
