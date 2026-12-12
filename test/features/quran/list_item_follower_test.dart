import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/features/quran/presentation/widgets/list_item_follower.dart';

const _top = 80.0;
const _bottom = 152.0;

void main() {
  late ScrollController controller;
  late Map<int, GlobalKey> keys;
  late ListItemFollower follower;
  late ValueNotifier<bool> adShown;
  late BuildContext slotContext;

  setUp(() {
    controller = ScrollController();
    keys = {};
    adShown = ValueNotifier(true);
    follower = ListItemFollower(
      controller: controller,
      contextOf: (i) => keys[i]?.currentContext,
      highestBuilt: () => keys.entries
          .where((e) => e.value.currentContext != null)
          .fold(-1, (high, e) => e.key > high ? e.key : high),
      insets: () => (top: _top, bottom: _bottom),
    );
  });

  // 30 ayahs of uneven height with an ad slot before ayah 8.
  Future<void> pumpList(WidgetTester tester) => tester.pumpWidget(
    MaterialApp(
      home: ListView.builder(
        controller: controller,
        itemCount: 31,
        itemBuilder: (context, i) {
          if (i == 8) {
            return Builder(
              builder: (slot) {
                slotContext = slot;
                return ValueListenableBuilder(
                  valueListenable: adShown,
                  builder: (_, shown, _) => SizedBox(height: shown ? 168 : 0),
                );
              },
            );
          }
          final ayah = i > 8 ? i - 1 : i;
          return SizedBox(
            key: keys[ayah] ??= GlobalKey(),
            height: 120 + (ayah % 3) * 60,
          );
        },
      ),
    ),
  );

  Rect rectOf(int ayah) {
    final box = keys[ayah]!.currentContext!.findRenderObject()! as RenderBox;
    return box.localToGlobal(Offset.zero) & box.size;
  }

  void expectCentered(WidgetTester tester, int ayah) {
    final height =
        tester.view.physicalSize.height / tester.view.devicePixelRatio;
    expect(
      rectOf(ayah).center.dy,
      moreOrLessEquals((_top + height - _bottom) / 2, epsilon: 2),
    );
  }

  Future<void> settle(WidgetTester tester, [int frames = 60]) async {
    for (var i = 0; i < frames; i++) {
      await tester.pump(const Duration(milliseconds: 16));
    }
  }

  void collapse() {
    follower.onSlotCollapsing(slotContext);
    adShown.value = false;
  }

  testWidgets('centers the ayah after an ad', (tester) async {
    await pumpList(tester);
    follower.bring(8, duration: const Duration(milliseconds: 600));
    await settle(tester);
    expectCentered(tester, 8);
  });

  testWidgets('an ad closing in the middle of the scroll', (tester) async {
    await pumpList(tester);
    follower.bring(9, duration: const Duration(milliseconds: 600));
    await settle(tester, 20);
    collapse();
    await settle(tester);
    expectCentered(tester, 9);
  });

  testWidgets('an ad in sight closing long after the scroll', (tester) async {
    await pumpList(tester);
    follower.bring(8);
    await settle(tester, 200);
    collapse();
    await settle(tester);
    expectCentered(tester, 8);
  });

  testWidgets('an ad out of sight above closing moves nothing', (tester) async {
    await pumpList(tester);
    follower.bring(10);
    await settle(tester, 200);
    follower.cancel();
    final before = rectOf(10);
    collapse();
    await tester.pump();
    expect(rectOf(10), before);
  });

  testWidgets('an ayah not built yet is found, both ways', (tester) async {
    await pumpList(tester);
    follower.bring(25, duration: const Duration(milliseconds: 600));
    await settle(tester, 90);
    expectCentered(tester, 25);
    follower.bring(5, duration: const Duration(milliseconds: 600));
    await settle(tester, 90);
    expectCentered(tester, 5);
  });

  testWidgets('a touch stops it', (tester) async {
    await pumpList(tester);
    follower.bring(8, duration: const Duration(milliseconds: 600));
    await settle(tester, 10);
    follower.cancel();
    final at = controller.offset;
    await settle(tester);
    expect(controller.offset, at);
  });
}
