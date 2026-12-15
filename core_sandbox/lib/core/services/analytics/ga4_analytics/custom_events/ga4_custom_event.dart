
import 'package:win/core/services/analytics/custom_event.dart';

class GA4CustomEvent implements CustomEvent {
  final String eventName;
  final String eventMethod;
  final Map<String, Object> extraParameters;

  const GA4CustomEvent({
    required this.eventName,
    this.eventMethod = '',
    this.extraParameters = const {},
  });

  Map<String, Object> toParameters() => {
    'event_name': eventName,
    if (eventMethod.isNotEmpty) 'event_method': eventMethod,
    ...extraParameters,
  };
}
