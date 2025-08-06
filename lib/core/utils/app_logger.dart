import 'dart:developer' as developer;

class AppLogger {
  static void log(String message, {String? tag}) {
    developer.log(
      message,
      name: tag ?? 'AppLogger',
      time: DateTime.now(),
    );
  }

  static void logError(String message, {String? tag, Object? error}) {
    developer.log(
      message,
      name: tag ?? 'AppLogger',
      error: error,
      time: DateTime.now(),
    );
  }

  static void logInfo(String message, {String? tag}) {
    log('INFO: $message', tag: tag);
  }

  static void logWarning(String message, {String? tag}) {
    log('WARNING: $message', tag: tag);
  }

  static void logDebug(String message, {String? tag}) {
    log('DEBUG: $message', tag: tag);
  }
}