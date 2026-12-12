import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/widgets/base_app_bar.dart';

void main() {
  testWidgets('same size in both kinds of bar', (tester) async {
    for (final bar in [
      const AppTopBar(title: 'a', leading: AppBackButton()),
      const SizedBox(
        height: 72,
        child: AppBaseAppBar(title: 'a', leading: AppBackButton()),
      ),
      AppBar(
        leadingWidth: AppBackButton.barWidth,
        leading: const AppBackButton(),
      ),
    ]) {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: Column(children: [bar])),
        ),
      );
      expect(tester.takeException(), isNull);
      expect(
        tester.getSize(
          find.descendant(
            of: find.byType(AppTopBarIcon),
            matching: find.byType(InkWell),
          ),
        ),
        const Size(42, 42),
      );
    }
  });

  test('every page uses AppBackButton', () {
    final own = RegExp(r'arrow_back|AppIcons\.arrowBack|[^a-zA-Z]BackButton\(');
    final found = <String>[
      for (final file in Directory('lib').listSync(recursive: true))
        if (file is File &&
            file.path.endsWith('.dart') &&
            !file.path.endsWith('app_icons.dart') &&
            !file.path.endsWith('base_app_bar.dart') &&
            own.hasMatch(file.readAsStringSync()))
          file.path,
    ];
    expect(found, isEmpty);
  });
}
