import 'package:logger/logger.dart';

/// Application-wide logger utility
class AppLogger {
  AppLogger._();

  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 5,
      lineLength: 80,
      colors: true,
      printEmojis: true,
    ),
  );

  /// Debug log
  static void d(String message, {dynamic data}) {
    _logger.d(data != null ? '$message: $data' : message);
  }

  /// Info log
  static void i(String message, {dynamic data}) {
    _logger.i(data != null ? '$message: $data' : message);
  }

  /// Warning log
  static void w(String message, {dynamic data}) {
    _logger.w(data != null ? '$message: $data' : message);
  }

  /// Error log
  static void e(String message, {dynamic error, StackTrace? stackTrace}) {
    _logger.e(message, error: error, stackTrace: stackTrace);
  }

  /// API log
  static void api(String endpoint, {String? method, int? statusCode}) {
    _logger.i('API [$method] $endpoint ${statusCode != null ? '→ $statusCode' : ''}');
  }

  /// Success log
  static void success(String message) {
    _logger.i('✓ $message');
  }
}

