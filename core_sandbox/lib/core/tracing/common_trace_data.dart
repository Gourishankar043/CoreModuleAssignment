
class CommonTraceData {
  static Map<String, dynamic> base({
    required String sfOwner,
    String? sfAccountId,
    String? sapAccountId,
    String? accountName,
    String? eventId,
    String? eventTitle,
    String? startDateTime,
    String? endDateTime,
    String? location,
    String? phoneNumber,
  }) {
    return {
      'sfOwner': sfOwner,
      'sfAccountId': sfAccountId,
      'sapAccountId': sapAccountId,
      'accountName': accountName,
      'eventId': eventId,
      'eventTitle': eventTitle,
      'startDateTime': startDateTime,
      'endDateTime': endDateTime,
      'location': location,
      'phoneNumber': phoneNumber,
    };
  }

  static Map<String, dynamic> gap({
    DateTime? start,
    DateTime? end,
  }) {
    return {
      'gapStartTime': start?.toIso8601String(),
      'gapEndTime': end?.toIso8601String(),
    };
  }
}
