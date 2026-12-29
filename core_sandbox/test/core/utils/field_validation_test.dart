
import 'dart:collection';

import 'package:flutter_test/flutter_test.dart';
import 'package:win/core/enums/enums.dart';
import 'package:win/core/utils/field_validation.dart';

void main() {
  late FieldValidator validator;

  setUp(() {
    validator = FieldValidator();
  });

  group('FieldValidator Singleton', () {
    test('should return the same instance', () {
      final validator1 = FieldValidator();
      final validator2 = FieldValidator();

      expect(identical(validator1, validator2), isTrue);
    });
  });

  group('Phone Number Validation', () {
    test('should accept phone number with country code', () {
      expect(
        validator.validatePhoneIncludeCountryCode('+919876543210'),
        isTrue,
      );
    });

    test('should reject phone number without country code', () {
      expect(
        validator.validatePhoneIncludeCountryCode('9876543210'),
        isFalse,
      );
    });

    test('should reject phone number containing letters', () {
      expect(
        validator.validatePhoneIncludeCountryCode('+91987abc3210'),
        isFalse,
      );
    });

    test('should reject empty phone number', () {
      expect(
        validator.validatePhoneIncludeCountryCode(''),
        isFalse,
      );
    });

    test('should reject null phone number', () {
      expect(
        validator.validatePhoneIncludeCountryCode(null),
        isFalse,
      );
    });
  });

  group('Required Field Validation', () {
    test('should return only invalid mandatory fields', () {
      final mandatoryFields = HashMap<CapturedInfo, bool>()
        ..[CapturedInfo.firstName] = true
        ..[CapturedInfo.email] = true
        ..[CapturedInfo.phone] = true
        ..[CapturedInfo.address] = false;

      final filledFields = <CapturedInfo, dynamic>{
        CapturedInfo.firstName: 'John',
        CapturedInfo.email: '',
        CapturedInfo.phone: '9876543210',
        CapturedInfo.address: '',
      };

      final result = validator.validateAllMandatoryFields(
        mandatoryFields,
        filledFields,
      );

      expect(result.length, 2);
      expect(result.containsKey(CapturedInfo.email), isTrue);
      expect(result.containsKey(CapturedInfo.phone), isTrue);
      expect(result.containsKey(CapturedInfo.firstName), isFalse);
      expect(result.containsKey(CapturedInfo.address), isFalse);
    });

    test('should return null mandatory fields', () {
      final mandatoryFields = HashMap<CapturedInfo, bool>()
        ..[CapturedInfo.email] = true;

      final filledFields = <CapturedInfo, dynamic>{
        CapturedInfo.email: null,
      };

      final result = validator.validateAllMandatoryFields(
        mandatoryFields,
        filledFields,
      );

      expect(result.containsKey(CapturedInfo.email), isTrue);
    });

    test('should return an empty map when all mandatory fields are valid', () {
      final mandatoryFields = HashMap<CapturedInfo, bool>()
        ..[CapturedInfo.firstName] = true
        ..[CapturedInfo.phone] = true;

      final filledFields = <CapturedInfo, dynamic>{
        CapturedInfo.firstName: 'John',
        CapturedInfo.phone: '+919876543210',
      };

      final result = validator.validateAllMandatoryFields(
        mandatoryFields,
        filledFields,
      );

      expect(result, isEmpty);
    });
  });
}
