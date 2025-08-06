import 'package:dio/dio.dart';

class NetworkExceptions implements Exception {
  const NetworkExceptions({
    required this.message,
    this.statusCode,
    this.type = NetworkExceptionType.unknown,
  });

  final String message;
  final int? statusCode;
  final NetworkExceptionType type;

  static NetworkExceptions fromDioError(DioException dioError) {
    switch (dioError.type) {
      case DioExceptionType.connectionTimeout:
        return const NetworkExceptions(
          message: 'Connection timeout',
          type: NetworkExceptionType.connectionTimeout,
        );
      
      case DioExceptionType.sendTimeout:
        return const NetworkExceptions(
          message: 'Send timeout',
          type: NetworkExceptionType.sendTimeout,
        );
      
      case DioExceptionType.receiveTimeout:
        return const NetworkExceptions(
          message: 'Receive timeout',
          type: NetworkExceptionType.receiveTimeout,
        );
      
      case DioExceptionType.connectionError:
        return const NetworkExceptions(
          message: 'No internet connection',
          type: NetworkExceptionType.noInternetConnection,
        );
      
      case DioExceptionType.badResponse:
        final statusCode = dioError.response?.statusCode;
        final message = _getMessageFromStatusCode(statusCode);
        return NetworkExceptions(
          message: message,
          statusCode: statusCode,
          type: _getTypeFromStatusCode(statusCode),
        );
      
      case DioExceptionType.cancel:
        return const NetworkExceptions(
          message: 'Request was cancelled',
          type: NetworkExceptionType.requestCancelled,
        );
      
      case DioExceptionType.unknown:
      default:
        return const NetworkExceptions(
          message: 'Something went wrong',
          type: NetworkExceptionType.unknown,
        );
    }
  }

  static String _getMessageFromStatusCode(int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'Bad request';
      case 401:
        return 'Unauthorized';
      case 403:
        return 'Forbidden';
      case 404:
        return 'Not found';
      case 409:
        return 'Conflict';
      case 422:
        return 'Unprocessable entity';
      case 500:
        return 'Internal server error';
      case 503:
        return 'Service unavailable';
      default:
        return 'Something went wrong';
    }
  }

  static NetworkExceptionType _getTypeFromStatusCode(int? statusCode) {
    switch (statusCode) {
      case 400:
        return NetworkExceptionType.badRequest;
      case 401:
        return NetworkExceptionType.unauthorized;
      case 403:
        return NetworkExceptionType.forbidden;
      case 404:
        return NetworkExceptionType.notFound;
      case 409:
        return NetworkExceptionType.conflict;
      case 422:
        return NetworkExceptionType.unprocessableEntity;
      case 500:
        return NetworkExceptionType.internalServerError;
      case 503:
        return NetworkExceptionType.serviceUnavailable;
      default:
        return NetworkExceptionType.unknown;
    }
  }

  @override
  String toString() => message;
}

enum NetworkExceptionType {
  connectionTimeout,
  sendTimeout,
  receiveTimeout,
  noInternetConnection,
  requestCancelled,
  badRequest,
  unauthorized,
  forbidden,
  notFound,
  conflict,
  unprocessableEntity,
  internalServerError,
  serviceUnavailable,
  unknown,
}