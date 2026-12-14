import 'dart:convert';

class DeviceInfoModel {
  final String manufacturer;
  final String model;
  final String osVersion;

  const DeviceInfoModel({
    required this.manufacturer,
    required this.model,
    required this.osVersion,
  });

  Map<String, dynamic> toJson() => {
    'manufacturer': manufacturer,
    'model': model,
    'osVersion': osVersion,
  };

  String toJsonString() => jsonEncode(toJson());
}
