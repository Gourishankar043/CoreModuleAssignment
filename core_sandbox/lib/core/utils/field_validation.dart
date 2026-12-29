
import 'dart:collection';

import 'package:win/core/enums/enums.dart';

class FieldValidator {
  static final FieldValidator _instance = FieldValidator._internal();

  factory FieldValidator() => _instance;

  FieldValidator._internal();

  bool validatePhoneIncludeCountryCode(String? value) {
    if (value == null || value.trim().isEmpty) {
      return false;
    }

    final phone = value.trim();

    final regex = RegExp(r'^\+[1-9]\d{1,14}$');

    return regex.hasMatch(phone);
  }

  Map<CapturedInfo, dynamic> validateAllMandatoryFields(
      HashMap<CapturedInfo, bool> mandatoryFields,
      Map<CapturedInfo, dynamic> filledFields,
      ) {
    final invalidFields = <CapturedInfo, dynamic>{};

    mandatoryFields.forEach((field, isRequired) {
      // Ignore optional fields.
      if (!isRequired) return;

      final value = filledFields[field];

      // Phone has an additional validation rule.
      if (field == CapturedInfo.phone) {
        if (value is! String ||
            !validatePhoneIncludeCountryCode(value)) {
          invalidFields[field] = value;
        }
      } else if (!_hasValue(value)) {
        invalidFields[field] = value;
      }
    });

    return invalidFields;
  }

  bool _hasValue(dynamic value) {
    if (value == null) return false;

    if (value is String) {
      return value.trim().isNotEmpty;
    }

    if (value is Map) {
      return value.isNotEmpty;
    }

    if (value is Iterable) {
      return value.isNotEmpty;
    }

    return true;
  }
}
