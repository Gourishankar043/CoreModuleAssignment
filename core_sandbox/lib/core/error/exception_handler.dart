import 'package:win/core/error/app_exception.dart';

class ExceptionHandler {
  const ExceptionHandler._();

  static AppException toAppException(
    Object error, {
    required StackTrace stackTrace,
    required String message,
    bool appendCauseToMessage = false,
  }) {
    if (error is AppException) {
      return error;
    }

    final resolvedMessage = appendCauseToMessage ? '$message: $error' : message;

    return UnknownException(
      message: resolvedMessage,
      cause: error,
      trace: stackTrace,
    );
  }
}
