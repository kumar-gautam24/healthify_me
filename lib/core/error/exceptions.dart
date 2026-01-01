/// Base exception class
abstract class AppException implements Exception {
  final String message;
  const AppException({required this.message});

  @override
  String toString() => message;
}

/// Cache/storage related exceptions
class CacheException extends AppException {
  const CacheException({required super.message});
}

/// Parse/data conversion exceptions
class ParseException extends AppException {
  const ParseException({required super.message});
}

