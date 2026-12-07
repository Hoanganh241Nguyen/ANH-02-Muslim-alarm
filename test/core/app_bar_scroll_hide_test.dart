import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/widgets/app_bar_scroll_hide.dart';

void main() {
  Widget page(ScrollController controller) => MaterialApp(
    home: AppBarScrollHide(
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(64),
          child: CollapsibleAppBar(
            backgroundColor: Colors.white,
            child: Container(key: const Key('bar'), height: 64),
          ),
        ),
        body: ListView.builder(
          controller: controller,
          itemCount: 100,
          itemBuilder: (_, i) => SizedBox(height: 60, child: Text('$i')),
        ),
      ),
    ),
  );

  double barHeight(WidgetTester t) =>
      t.getSize(find.byType(CollapsibleAppBar)).height;

  testWidgets('hides on scroll down, returns on scroll up', (t) async {
    final controller = ScrollController();
    await t.pumpWidget(page(controller));
    expect(barHeight(t), 64);

    await t.drag(find.byType(ListView), const Offset(0, -300));
    await t.pumpAndSettle();
    expect(barHeight(t), 0);

    await t.drag(find.byType(ListView), const Offset(0, 60));
    await t.pumpAndSettle();
    expect(barHeight(t), 64);
  });

  testWidgets('programmatic scrolling leaves the bar alone', (t) async {
    final controller = ScrollController();
    await t.pumpWidget(page(controller));
    controller.jumpTo(800);
    await t.pumpAndSettle();
    expect(barHeight(t), 64);
  });
}
