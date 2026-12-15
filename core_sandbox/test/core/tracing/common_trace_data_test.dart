
import 'package:flutter_test/flutter_test.dart';
import 'package:win/core/tracing/common_trace_data.dart';

void main() {
  group('CommonTraceData', () {
    group('base', () {
      test('should contain all keys when only required owner is provided', () {
        final result = CommonTraceData.base(
          sfOwner: 'John',
        );

        expect(result.keys.toList(), [
          'sfOwner',
          'sfAccountId',
          'sapAccountId',
          'accountName',
          'eventId',
          'eventTitle',
          'startDateTime',
          'endDateTime',
          'location',
          'phoneNumber',
        ]);
      });

      test('should return null for all optional values', () {
        final result = CommonTraceData.base(
          sfOwner: 'John',
        );

        expect(result['sfOwner'], 'John');
        expect(result['sfAccountId'], isNull);
        expect(result['sapAccountId'], isNull);
        expect(result['accountName'], isNull);
        expect(result['eventId'], isNull);
        expect(result['eventTitle'], isNull);
        expect(result['startDateTime'], isNull);
        expect(result['endDateTime'], isNull);
        expect(result['location'], isNull);
        expect(result['phoneNumber'], isNull);
      });

      test('should return all provided values', () {
        final result = CommonTraceData.base(
          sfOwner: 'John',
          sfAccountId: 'SF101',
          sapAccountId: 'SAP101',
          accountName: 'ABC Company',
          eventId: 'EV101',
          eventTitle: 'Client Meeting',
          startDateTime: '2026-12-15T10:00:00.000',
          endDateTime: '2026-12-15T11:00:00.000',
          location: 'Bangalore',
          phoneNumber: '9876543210',
        );

        expect(result['sfOwner'], 'John');
        expect(result['sfAccountId'], 'SF101');
        expect(result['sapAccountId'], 'SAP101');
        expect(result['accountName'], 'ABC Company');
        expect(result['eventId'], 'EV101');
        expect(result['eventTitle'], 'Client Meeting');
        expect(result['startDateTime'], '2026-12-15T10:00:00.000');
        expect(result['endDateTime'], '2026-12-15T11:00:00.000');
        expect(result['location'], 'Bangalore');
        expect(result['phoneNumber'], '9876543210');
      });
    });

    group('gap', () {
      test('should convert start and end times to ISO strings', () {
        final start = DateTime(2026, 12, 15, 10, 0);
        final end = DateTime(2026, 12, 15, 11, 0);

        final result = CommonTraceData.gap(
          start: start,
          end: end,
        );

        expect(
          result['gapStartTime'],
          start.toIso8601String(),
        );

        expect(
          result['gapEndTime'],
          end.toIso8601String(),
        );
      });

      test('should return null when neither start nor end is provided', () {
        final result = CommonTraceData.gap();

        expect(result['gapStartTime'], isNull);
        expect(result['gapEndTime'], isNull);
      });

      test('should handle only start time', () {
        final start = DateTime(2026, 12, 15, 10, 0);

        final result = CommonTraceData.gap(start: start);

        expect(result['gapStartTime'], start.toIso8601String());
        expect(result['gapEndTime'], isNull);
      });

      test('should handle only end time', () {
        final end = DateTime(2026, 12, 15, 11, 0);

        final result = CommonTraceData.gap(end: end);

        expect(result['gapStartTime'], isNull);
        expect(result['gapEndTime'], end.toIso8601String());
      });
    });
  });
}
