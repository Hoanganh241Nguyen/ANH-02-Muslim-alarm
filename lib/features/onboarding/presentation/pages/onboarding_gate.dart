import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../main/presentation/pages/main_page.dart';
import 'onboarding_page.dart';

class OnboardingGate extends StatelessWidget {
  const OnboardingGate({super.key});

  static const boxName = 'onboarding_box';
  static const completedKey = 'completed';

  /// Debug builds made with `--dart-define=FORCE_ONBOARDING=true` show the
  /// onboarding (and its ads) on every launch, without clearing app data.
  static const bool _forceInDebug =
      kDebugMode && bool.fromEnvironment('FORCE_ONBOARDING');

  /// Whether the onboarding is done, as read from [boxName].
  static bool isCompleted(Box? box) =>
      !_forceInDebug && box?.get(completedKey, defaultValue: false) == true;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Box>(
      future: Hive.openBox(boxName),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(body: SizedBox.expand());
        }

        final box = snapshot.data;
        if (isCompleted(box)) {
          return const MainPage();
        }

        return const OnboardingPage();
      },
    );
  }
}
