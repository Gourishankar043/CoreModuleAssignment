
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:win/core/component/primary_button.dart';

void main() {
  group('PrimaryButton', () {
    testWidgets('calls onPress when tapped', (tester) async {
      var count = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: PrimaryButton(
            title: 'Submit',
            onPress: () => count++,
          ),
        ),
      );

      await tester.tap(find.text('Submit'));
      expect(count, 1);
    });

    testWidgets('disabled button ignores taps', (tester) async {
      var count = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: PrimaryButton(
            title: 'Submit',
            isEnabled: false,
            onPress: () => count++,
          ),
        ),
      );

      await tester.tap(find.text('Submit'));
      expect(count, 0);
    });

    testWidgets('debounced button ignores quick second tap',
            (tester) async {
          var count = 0;

          await tester.pumpWidget(
            MaterialApp(
              home: PrimaryButton(
                title: 'Submit',
                debounceEnabled: true,
                debounceDuration: const Duration(milliseconds: 500),
                onPress: () => count++,
              ),
            ),
          );

          await tester.tap(find.text('Submit'));
          expect(count, 1);

          await tester.pump(const Duration(milliseconds: 200));
          await tester.tap(find.text('Submit'));

          expect(count, 1);
        });

    testWidgets('displays left and right icons', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: PrimaryButton(
            title: 'Continue',
            leftIcon: const Icon(Icons.arrow_back),
            rightIcon: const Icon(Icons.arrow_forward),
          ),
        ),
      );

      expect(find.byIcon(Icons.arrow_back), findsOneWidget);
      expect(find.byIcon(Icons.arrow_forward), findsOneWidget);
      expect(find.text('Continue'), findsOneWidget);
    });

    testWidgets('exposes testId through Semantics', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: PrimaryButton(
            title: 'Submit',
            testId: 'primary-submit',
          ),
        ),
      );

      final semanticsFinder = find.byWidgetPredicate(
            (widget) =>
        widget is Semantics &&
            widget.properties.label == 'primary-submit',
      );

      expect(semanticsFinder, findsOneWidget);
    });
  });
}
