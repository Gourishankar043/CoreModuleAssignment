
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

// Replace "your_package_name" with the name from pubspec.yaml.
import 'package:win/core/model/device_info_model.dart';
void main() {
  group('DeviceInfoModel', () {
    const model = DeviceInfoModel(
      manufacturer: 'Samsung',
      model: 'Galaxy S24',
      osVersion: 'Android 15',
    );

    test('toJson returns the expected keys and values', () {
      expect(model.toJson(), {
        'manufacturer': 'Samsung',
        'model': 'Galaxy S24',
        'osVersion': 'Android 15',
      });
    });

    test('toJsonString decodes back to the same map', () {
      final decoded = jsonDecode(model.toJsonString());

      expect(decoded, model.toJson());
    });
  });
}
