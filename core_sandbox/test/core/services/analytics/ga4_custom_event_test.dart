
import 'package:flutter_test/flutter_test.dart';
import 'package:win/core/services/analytics/ga4_analytics/custom_events/ga4_custom_event.dart';
import 'package:win/core/services/analytics/ga4_analytics/custom_events/ga4_custom_event_names.dart';
import 'package:win/core/services/analytics/ga4_analytics/custom_events/ga4_event_methods.dart';

void main() {
  group('GA4CustomEvent', () {
    test('toParameters includes event name, method and extra parameters', () {
      const event = GA4CustomEvent(
        eventName: GA4CustomEventNames.login,
        eventMethod: GA4EventMethods.manual,
        extraParameters: {
          'user_type': 'premium',
          'source': 'login_screen',
        },
      );

      final result = event.toParameters();

      expect(result, {
        'event_name': 'login',
        'event_method': 'manual',
        'user_type': 'premium',
        'source': 'login_screen',
      });
    });

    test('toParameters excludes event method when it is empty', () {
      const event = GA4CustomEvent(
        eventName: GA4CustomEventNames.login,
        extraParameters: {
          'source': 'login_screen',
        },
      );

      final result = event.toParameters();

      expect(result, {
        'event_name': 'login',
        'source': 'login_screen',
      });

      expect(result.containsKey('event_method'), isFalse);
    });

    test('extra parameters override event name and method on key collision', () {
      const event = GA4CustomEvent(
        eventName: 'original_event',
        eventMethod: GA4EventMethods.manual,
        extraParameters: {
          'event_name': 'overridden_event',
          'event_method': 'overridden_method',
        },
      );

      final result = event.toParameters();

      expect(result['event_name'], 'overridden_event');
      expect(result['event_method'], 'overridden_method');
    });

    test('GA4 event methods contain expected values', () {
      expect(GA4EventMethods.manual, 'manual');
      expect(GA4EventMethods.recommended, 'recommended');
    });
  });
}
