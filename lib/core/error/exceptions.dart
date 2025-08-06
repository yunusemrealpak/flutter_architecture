class ServerException implements Exception {
  const ServerException({
    required this.message,
    this.code,
    this.statusCode,
  });

  final String message;
  final String? code;
  final int? statusCode;
}

class CacheException implements Exception {
  const CacheException({
    required this.message,
    this.code,
  });

  final String message;
  final String? code;
}

class NetworkException implements Exception {
  const NetworkException({
    required this.message,
    this.code,
  });

  final String message;
  final String? code;
}

class UnknownException implements Exception {
  const UnknownException({
    required this.message,
    this.code,
  });

  final String message;
  final String? code;
}

class ValidationException implements Exception {
  const ValidationException({
    required this.message,
    this.code,
  });

  final String message;
  final String? code;
}