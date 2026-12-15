
class TraceRequest {
  final String sourceScreen;
  final dynamic eventMessage;
  final String eventType;

  const TraceRequest({
    required this.sourceScreen,
    required this.eventMessage,
    required this.eventType,
  });
}
