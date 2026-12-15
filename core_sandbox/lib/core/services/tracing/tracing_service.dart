
import 'trace_request.dart';

abstract interface class TracingService {
  Future<bool> send({
    required String sourceScreen,
    required dynamic eventMessage,
    required String eventType,
  });

  Future<bool> sendRequest(TraceRequest request);
}
