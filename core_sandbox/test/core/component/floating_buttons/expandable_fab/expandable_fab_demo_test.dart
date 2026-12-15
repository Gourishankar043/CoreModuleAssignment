import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:win/practice/fab_demo/expandable_fab_demo.dart';

void main() {
  group('ExpandableFabDemo', () {
    testWidgets(
      'shows menu items when FAB is tapped and hides them on second tap',
      (tester) async {
        await tester.pumpWidget(const MaterialApp(home: ExpandableFabDemo()));

        expect(find.byKey(const ValueKey('fab-menu-item-1')), findsNothing);
        expect(find.byKey(const ValueKey('fab-menu-item-2')), findsNothing);
        expect(find.byKey(const ValueKey('fab-menu-item-3')), findsNothing);

        await tester.tap(find.byKey(const ValueKey('fab-toggle-button')));
        await tester.pumpAndSettle();

        expect(find.byKey(const ValueKey('fab-menu-item-1')), findsOneWidget);
        expect(find.byKey(const ValueKey('fab-menu-item-2')), findsOneWidget);
        expect(find.byKey(const ValueKey('fab-menu-item-3')), findsOneWidget);

        await tester.tap(find.byKey(const ValueKey('fab-toggle-button')));
        await tester.pumpAndSettle();

        expect(find.byKey(const ValueKey('fab-menu-item-1')), findsNothing);
        expect(find.byKey(const ValueKey('fab-menu-item-2')), findsNothing);
        expect(find.byKey(const ValueKey('fab-menu-item-3')), findsNothing);
      },
    );
  });
}
