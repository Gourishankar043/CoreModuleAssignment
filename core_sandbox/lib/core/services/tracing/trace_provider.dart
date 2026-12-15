
import 'trace_request.dart';

abstract interface class TraceProvider {
  Future<bool> send(TraceRequest request);
}
