import 'package:flutter_test/flutter_test.dart';
import 'package:win/core/di/dependency_container.dart';

void main() {
  group('DependencyContainer', () {
    late DependencyContainer container;

    setUp(() {
      container = DependencyContainer();
      container.setupDependencies();
    });

    test('returns the same Dio instance when requested twice', () {
      final dio1 = container.dio;
      final dio2 = container.dio;

      expect(identical(dio1, dio2), isTrue);
    });

    test('returns the same UserSession instance when requested twice', () {
      final session1 = container.userSession;
      final session2 = container.userSession;

      expect(identical(session1, session2), isTrue);
    });

    test('reset creates a new UserSession instance', () {
      final oldSession = container.userSession;

      container.resetSessionDependencies();

      final newSession = container.userSession;

      expect(identical(oldSession, newSession), isFalse);
    });

    test('reset keeps the same Dio instance', () {
      final oldDio = container.dio;

      container.resetSessionDependencies();

      final newDio = container.dio;

      expect(identical(oldDio, newDio), isTrue);
    });

    test('creates a fresh ExpandableFabBloc every time', () async {
      final bloc1 = container.createExpandableFabBloc();
      final bloc2 = container.createExpandableFabBloc();

      expect(identical(bloc1, bloc2), isFalse);

      await bloc1.close();
      await bloc2.close();
    });

    test('setupDependencies does not recreate Dio', () {
      final oldDio = container.dio;

      container.setupDependencies();

      final newDio = container.dio;

      expect(identical(oldDio, newDio), isTrue);
    });

    test('session can hold user-specific information', () {
      final session = container.userSession;

      session.userId = 'user_123';

      expect(session.userId, 'user_123');
      expect(session.isAuthenticated, isTrue);
    });
  });
}
