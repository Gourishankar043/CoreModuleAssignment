
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:win/core/extensions/build_context_extensions.dart';

void main() {
  testWidgets('bottomSafeArea returns bottom MediaQuery padding',
          (WidgetTester tester) async {
        double? actualBottomSafeArea;

        await tester.pumpWidget(
          MediaQuery(
            data: const MediaQueryData(
              padding: EdgeInsets.only(bottom: 24.0),
            ),
            child: Builder(
              builder: (context) {
                actualBottomSafeArea = context.bottomSafeArea;

                return const SizedBox();
              },
            ),
          ),
        );

        expect(actualBottomSafeArea, 24.0);
      });
}
