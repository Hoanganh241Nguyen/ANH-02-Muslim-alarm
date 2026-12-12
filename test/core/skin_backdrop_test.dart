import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/theme/app_skin.dart';
import 'package:h01_muslim_alarm/core/theme/skin_backdrop.dart';

void main() {
  testWidgets('a skin artwork is blurred once into a bitmap, not per frame', (
    tester,
  ) async {
    final skin = AppSkins.all.firstWhere(
      (s) => s.backdrop != SkinBackdrop.image,
    );
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Center(
          child: SizedBox(
            width: 360,
            height: 640,
            child: SkinBackdropView(skin: skin, cacheWidth: 400),
          ),
        ),
      ),
    );
    // Live blur until the baked bitmap is ready.
    expect(find.byType(ImageFiltered), findsOneWidget);

    for (
      var i = 0;
      i < 100 && find.byType(ImageFiltered).evaluate().isNotEmpty;
      i++
    ) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pump();
    }

    expect(find.byType(ImageFiltered), findsNothing);
    expect(find.byType(Image), findsNothing);
    final raw = tester.widget<RawImage>(find.byType(RawImage));
    expect(raw.image, isNotNull);
    expect(raw.image!.width, 400);
  });
}
