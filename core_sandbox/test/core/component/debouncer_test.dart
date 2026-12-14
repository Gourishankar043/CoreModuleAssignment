
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:win/core/component/debouncer.dart';

void main() {
  // First tap executes immediately; taps inside the duration are ignored.
  group('Debouncer', () {
    testWidgets('ignores second tap and allows tap after duration',
            (tester) async {
          var count = 0;

          await tester.pumpWidget(
            MaterialApp(
              home: Debouncer(
                duration: const Duration(milliseconds: 500),
                onPress: () => count++,
                child: const Text('Tap'),
              ),
            ),
          );

          await tester.tap(find.text('Tap'));
          expect(count, 1);

          await tester.pump(const Duration(milliseconds: 200));
          await tester.tap(find.text('Tap'));
          expect(count, 1);

          await tester.pump(const Duration(milliseconds: 300));
          await tester.tap(find.text('Tap'));
          expect(count, 2);
        });

    testWidgets('uses custom duration', (tester) async {
      var count = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: Debouncer(
            duration: const Duration(milliseconds: 100),
            onPress: () => count++,
            child: const Text('Tap'),
          ),
        ),
      );

      await tester.tap(find.text('Tap'));
      expect(count, 1);

      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text('Tap'));
      expect(count, 2);
    });

    testWidgets('does not debounce when enabled is false',
            (tester) async {
          var count = 0;

          await tester.pumpWidget(
            MaterialApp(
              home: Debouncer(
                enabled: false,
                onPress: () => count++,
                child: const Text('Tap'),
              ),
            ),
          );

          await tester.tap(find.text('Tap'));
          await tester.tap(find.text('Tap'));

          expect(count, 2);
        });

    testWidgets('does nothing when onPress is null', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Debouncer(
            onPress: null,
            child: Text('Tap'),
          ),
        ),
      );

      await tester.tap(find.text('Tap'));
      expect(tester.takeException(), isNull);
    });

    testWidgets('cancels timer when widget is removed', (tester) async {
      var count = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: Debouncer(
            onPress: () => count++,
            child: const Text('Tap'),
          ),
        ),
      );

      await tester.tap(find.text('Tap'));
      expect(count, 1);

      // Remove the Debouncer while its timer is active.
      await tester.pumpWidget(const MaterialApp(home: SizedBox()));

      // Advance time after disposal. No timer error should occur.
      await tester.pump(const Duration(milliseconds: 600));

      expect(tester.takeException(), isNull);
    });
  });
}
