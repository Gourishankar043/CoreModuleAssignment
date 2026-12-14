
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:win/core/model/custom_snackbar_model.dart';
void main() {
  group('CustomSnackBarConfig', () {
    test('uses the original defaults when only title is provided', () {
      const config = CustomSnackBarConfig(
        title: 'Success',
      );

      expect(config.title, 'Success');

      expect(config.subtitle, isNull);
      expect(config.leadingWidget, isNull);
      expect(config.trailingWidget, isNull);
      expect(config.onTrailingTap, isNull);

      expect(config.showleadingWidget, isTrue);
      expect(config.showtrailingWidget, isTrue);
      expect(config.showTitle, isTrue);
      expect(config.showSubtitle, isTrue);

      expect(config.backgroundColor, isNull);
      expect(config.duration, isNull);
    });
  });
}
