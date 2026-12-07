import 'package:flutter/foundation.dart';

/// Holds an alarm opened from a notification until the splash has handed
/// over to the app: the splash ends with `pushReplacement`, which would
/// replace an alarm screen pushed on top of it during a cold start.
class AlarmLaunchGate {
  AlarmLaunchGate._();

  static final AlarmLaunchGate instance = AlarmLaunchGate._();

  bool _splashDone = false;
  final List<VoidCallback> _pending = [];

  /// The splash is on screen again (a new Flutter UI in the same process).
  void splashStarted() => _splashDone = false;

  /// The splash has replaced itself with the app's first screen.
  void splashDone() {
    _splashDone = true;
    final pending = List<VoidCallback>.of(_pending);
    _pending.clear();
    for (final run in pending) {
      run();
    }
  }

  /// Runs [action] now, or once the splash is done.
  void runAfterSplash(VoidCallback action) {
    if (_splashDone) {
      action();
    } else {
      _pending.add(action);
    }
  }
}
