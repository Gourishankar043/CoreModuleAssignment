import 'package:dio/dio.dart';
import 'package:win/core/component/floating_buttons/expandable_fab/expandable_fab_bloc.dart';

/// Holds information belonging to the currently logged-in user.
class UserSession {
  String? userId;

  UserSession({this.userId});

  bool get isAuthenticated => userId != null;
}

/// Manages creation and lifecycle of core dependencies.
class DependencyContainer {
  // Application-wide dependencies.
  Dio? _dio;

  // User-scoped dependencies.
  UserSession? _userSession;

  /// Creates application-wide dependencies if not already created.
  void setupDependencies() {
    _dio ??= Dio();
  }

  /// Returns the same Dio instance throughout the application.
  Dio get dio {
    return _dio ??= Dio();
  }

  /// Returns the current user session.
  /// Creates it only when requested for the first time.
  UserSession get userSession {
    return _userSession ??= UserSession();
  }

  /// Creates a fresh BLoC every time it is requested.
  ExpandableFabBloc createExpandableFabBloc() {
    return ExpandableFabBloc();
  }

  /// Clears user-specific dependencies during logout.
  /// Application-wide dependencies remain untouched.
  void resetSessionDependencies() {
    _userSession = null;
  }
}
