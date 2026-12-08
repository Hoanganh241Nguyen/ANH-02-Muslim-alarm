import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/features/qibla/presentation/widgets/tilt_glare.dart';

void main() {
  testWidgets('glare paints at any tilt without the sensor', (tester) async {
    for (final tilt in const [
      Offset.zero,
      Offset(-1, -1),
      Offset(1, .6),
      Offset(0, -.8),
    ]) {
      await tester.pumpWidget(
        Center(child: TiltGlare(size: 300, glassScale: .7, fixedTilt: tilt)),
      );
      expect(find.byType(TiltGlare), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });
}
