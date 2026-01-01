import 'package:equatable/equatable.dart';

/// Base failure class for all application failures
abstract class Failure extends Equatable {
  final String? message;

  const Failure({this.message});

  @override
  List<Object?> get props => [message];
}

/// Server-related failures (API errors, network issues)
class ServerFailure extends Failure {
  const ServerFailure({super.message});
}

/// Local cache failures (Hive errors)
class CacheFailure extends Failure {
  const CacheFailure({super.message});
}

/// AI service failures (Gemini API errors)
class AIFailure extends Failure {
  const AIFailure({super.message});
}

/// Validation failures (invalid input data)
class ValidationFailure extends Failure {
  const ValidationFailure({super.message});
}

/// Parse failures (JSON parsing errors)
class ParseFailure extends Failure {
  const ParseFailure({super.message});
}

