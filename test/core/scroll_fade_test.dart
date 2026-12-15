import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/widgets/scroll_fade.dart';

void main() {
  /// Opacity of the box 1 px from the top and from the bottom.
  Future<(int, int)> edges(WidgetTester t, GlobalKey key) async {
    late (int, int) result;
    await t.runAsync(() async {
      final box =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await box.toImage();
      final data = (await image.toByteData(
        format: ui.ImageByteFormat.rawRgba,
      ))!;
      int alpha(int y) => data.getUint8((y * image.width + 5) * 4 + 3);
      result = (alpha(0), alpha(image.height - 1));
    });
    return result;
  }

  testWidgets('fades only the edges that hide something', (t) async {
    final key = GlobalKey();
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await t.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Center(
          child: SizedBox(
            width: 100,
            height: 300,
            child: RepaintBoundary(
              key: key,
              child: ScrollFade(
                bottom: true,
                child: ListView(
                  controller: controller,
                  padding: EdgeInsets.zero,
                  children: const [
                    SizedBox(
                      height: 900,
                      child: ColoredBox(color: Color(0xFFFF0000)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await t.pump();

    var (top, bottom) = await edges(t, key);
    expect(top, 255, reason: 'at rest the first row is fully visible');
    expect(bottom, lessThan(20));

    controller.jumpTo(300);
    await t.pump();
    (top, bottom) = await edges(t, key);
    expect(top, lessThan(20));
    expect(bottom, lessThan(20));

    controller.jumpTo(600);
    await t.pump();
    (top, bottom) = await edges(t, key);
    expect(top, lessThan(20));
    expect(bottom, 255);
  });
}
