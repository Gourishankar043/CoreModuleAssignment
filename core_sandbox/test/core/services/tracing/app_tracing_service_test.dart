
import 'package:flutter_test/flutter_test.dart';
import 'package:win/core/services/tracing/app_tracing_service.dart';
import 'package:win/core/services/tracing/trace_provider.dart';
import 'package:win/core/services/tracing/trace_request.dart';

class FakeTraceProvider implements TraceProvider {
  final List<TraceRequest> receivedRequests = [];

  bool resultToReturn;

  FakeTraceProvider({this.resultToReturn = true});

  @override
  Future<bool> send(TraceRequest request) async {
    receivedRequests.add(request);
    return resultToReturn;
  }
}

void main() {
  group('AppTracingService', () {
    late FakeTraceProvider fakeProvider;
    late AppTracingService tracingService;

    setUp(() {
      fakeProvider = FakeTraceProvider();
      tracingService = AppTracingService(
        traceProvider: fakeProvider,
      );
    });

    test('send forwards screen, type and message to provider', () async {
      final result = await tracingService.send(
        sourceScreen: 'HomeScreen',
        eventType: 'ERROR',
        eventMessage: 'Something went wrong',
      );

      expect(result, isTrue);
      expect(fakeProvider.receivedRequests, hasLength(1));

      final request = fakeProvider.receivedRequests.single;

      expect(request.sourceScreen, 'HomeScreen');
      expect(request.eventType, 'ERROR');
      expect(request.eventMessage, 'Something went wrong');
    });

    test('send returns the result received from provider', () async {
      fakeProvider = FakeTraceProvider(resultToReturn: false);

      tracingService = AppTracingService(
        traceProvider: fakeProvider,
      );

      final result = await tracingService.send(
        sourceScreen: 'LoginScreen',
        eventType: 'SUCCESS',
        eventMessage: 'Login completed',
      );

      expect(result, isFalse);
    });

    test('sendRequest forwards the original request to provider', () async {
      const request = TraceRequest(
        sourceScreen: 'ProfileScreen',
        eventType: 'ERROR',
        eventMessage: 'Profile loading failed',
      );

      final result = await tracingService.sendRequest(request);

      expect(result, isTrue);
      expect(fakeProvider.receivedRequests, hasLength(1));
      expect(fakeProvider.receivedRequests.single, same(request));
    });
  });
}
