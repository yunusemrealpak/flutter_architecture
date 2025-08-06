import 'package:dartz/dartz.dart';
import 'failures.dart';
import 'exceptions.dart';
import '../localization/app_localizations.dart';
import 'package:network_module/network_module.dart';

class ErrorHandler {
  static Failure handleException(Exception exception) {
    if (exception is NetworkExceptions) {
      return _handleNetworkException(exception);
    } else if (exception is ServerException) {
      return _handleServerException(exception);
    } else if (exception is ValidationException) {
      return _handleValidationException(exception);
    } else {
      return _handleUnknownException(exception);
    }
  }

  static NetworkFailure _handleNetworkException(NetworkExceptions exception) {
    String message;
    
    switch (exception.type) {
      case NetworkExceptionType.noInternetConnection:
        message = AppLocalizations.errorNoInternet;
        break;
      case NetworkExceptionType.connectionTimeout:
      case NetworkExceptionType.sendTimeout:
      case NetworkExceptionType.receiveTimeout:
        message = AppLocalizations.errorTimeout;
        break;
      case NetworkExceptionType.unauthorized:
        message = AppLocalizations.errorUnauthorized;
        break;
      case NetworkExceptionType.forbidden:
        message = AppLocalizations.errorForbidden;
        break;
      case NetworkExceptionType.notFound:
        message = AppLocalizations.errorNotFound;
        break;
      case NetworkExceptionType.internalServerError:
        message = AppLocalizations.errorServer;
        break;
      default:
        message = AppLocalizations.errorNetwork;
    }

    return NetworkFailure(
      message: message,
      code: exception.type.toString(),
    );
  }


  static ServerFailure _handleServerException(ServerException exception) {
    return ServerFailure(
      message: exception.message,
      code: exception.code,
      statusCode: exception.statusCode,
    );
  }

  static ValidationFailure _handleValidationException(ValidationException exception) {
    return ValidationFailure(
      message: exception.message,
      code: exception.code,
    );
  }

  static UnknownFailure _handleUnknownException(Exception exception) {
    return UnknownFailure(
      message: AppLocalizations.errorUnknown,
      code: exception.runtimeType.toString(),
    );
  }

  static String getLocalizedFailureMessage(Failure failure) {
    if (failure is NetworkFailure) {
      if (failure.code?.contains('noInternetConnection') == true) {
        return AppLocalizations.errorNoInternet;
      } else if (failure.code?.contains('timeout') == true) {
        return AppLocalizations.errorTimeout;
      } else if (failure.code?.contains('unauthorized') == true) {
        return AppLocalizations.errorUnauthorized;
      } else if (failure.code?.contains('forbidden') == true) {
        return AppLocalizations.errorForbidden;
      } else if (failure.code?.contains('notFound') == true) {
        return AppLocalizations.errorNotFound;
      } else {
        return AppLocalizations.errorNetwork;
      }
    } else if (failure is ServerFailure) {
      return AppLocalizations.errorServer;
    } else if (failure is ValidationFailure) {
      return AppLocalizations.errorValidation;
    } else {
      return failure.message;
    }
  }

  static Future<Either<Failure, T>> handleAsyncOperation<T>(
    Future<T> Function() operation,
  ) async {
    try {
      final result = await operation();
      return Right(result);
    } catch (e) {
      if (e is Exception) {
        return Left(handleException(e));
      } else {
        return Left(UnknownFailure(
          message: AppLocalizations.errorUnknown,
          code: e.runtimeType.toString(),
        ));
      }
    }
  }

  static Either<Failure, T> handleSyncOperation<T>(
    T Function() operation,
  ) {
    try {
      final result = operation();
      return Right(result);
    } catch (e) {
      if (e is Exception) {
        return Left(handleException(e));
      } else {
        return Left(UnknownFailure(
          message: AppLocalizations.errorUnknown,
          code: e.runtimeType.toString(),
        ));
      }
    }
  }
}