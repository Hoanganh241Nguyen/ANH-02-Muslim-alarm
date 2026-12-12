import 'dart:async';

import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/services/remote_config_service.dart';

/// Remote Config whose fetch ends only when [pending] completes.
class _FakeRemoteConfig extends Fake implements FirebaseRemoteConfig {
  _FakeRemoteConfig({required this.saved});

  /// Whether an earlier session fetched values.
  final bool saved;
  final pending = Completer<bool>();
  int fetches = 0;

  @override
  Future<void> setConfigSettings(RemoteConfigSettings settings) async {}

  @override
  Future<void> setDefaults(Map<String, dynamic> defaults) async {}

  @override
  Future<bool> activate() async => false;

  @override
  Future<bool> fetchAndActivate() {
    fetches++;
    return pending.future;
  }

  @override
  Map<String, RemoteConfigValue> getAll() => {
    'ads_global_on_off': RemoteConfigValue(
      'true'.codeUnits,
      saved ? ValueSource.valueRemote : ValueSource.valueDefault,
    ),
  };

  @override
  RemoteConfigValue getValue(String key) =>
      RemoteConfigValue('true'.codeUnits, ValueSource.valueDefault);

  @override
  DateTime get lastFetchTime => DateTime(2026);

  @override
  RemoteConfigFetchStatus get lastFetchStatus =>
      RemoteConfigFetchStatus.success;

  @override
  Stream<RemoteConfigUpdate> get onConfigUpdated => const Stream.empty();
}

void main() {
  testWidgets('values saved earlier: startup does not wait for the fetch', (
    tester,
  ) async {
    final rc = _FakeRemoteConfig(saved: true);
    var done = false;
    unawaited(RemoteConfigService(rc).initialize().then((_) => done = true));
    await tester.pump();
    expect(done, isTrue);
    expect(rc.fetches, 1, reason: 'fresh values are still fetched');
    // Offline: the failed fetch is not an unhandled error.
    rc.pending.completeError(StateError('offline'));
    await tester.pump();
  });

  testWidgets('first launch: startup waits for the fetch, at most 3 s', (
    tester,
  ) async {
    final rc = _FakeRemoteConfig(saved: false);
    var done = false;
    unawaited(RemoteConfigService(rc).initialize().then((_) => done = true));
    await tester.pump(const Duration(milliseconds: 2900));
    expect(done, isFalse);
    await tester.pump(const Duration(milliseconds: 200));
    expect(done, isTrue);
  });
}
