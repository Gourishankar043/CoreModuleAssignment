
import 'trace_request.dart';
import 'trace_provider.dart';
import 'tracing_service.dart';

class AppTracingService implements TracingService {
  final TraceProvider _traceProvider;

  const AppTracingService({
    required TraceProvider traceProvider,
  }) : _traceProvider = traceProvider;

  @override
  Future<bool> send({
    required String sourceScreen,
    required dynamic eventMessage,
    required String eventType,
  }) {
    return sendRequest(
      TraceRequest(
        sourceScreen: sourceScreen,
        eventMessage: eventMessage,
        eventType: eventType,
      ),
    );
  }

  @override
  Future<bool> sendRequest(TraceRequest request) {
    return _traceProvider.send(request);
  }
}
