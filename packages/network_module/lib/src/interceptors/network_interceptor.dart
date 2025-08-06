import 'package:dio/dio.dart';
import 'dart:developer' as developer;

class NetworkInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    developer.log(
      'REQUEST[${options.method}] => PATH: ${options.path}',
      name: 'NetworkInterceptor',
    );
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    developer.log(
      'RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}',
      name: 'NetworkInterceptor',
    );
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    developer.log(
      'ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}',
      name: 'NetworkInterceptor',
      error: err,
    );

    final statusCode = err.response?.statusCode;
    
    if (statusCode == 401) {
      developer.log('Unauthorized - Token might be expired', name: 'NetworkInterceptor');
    } else if (statusCode == 403) {
      developer.log('Forbidden - Access denied', name: 'NetworkInterceptor');
    } else if (statusCode == 404) {
      developer.log('Not Found - Resource not found', name: 'NetworkInterceptor');
    } else if (statusCode == 500) {
      developer.log('Internal Server Error', name: 'NetworkInterceptor');
    }

    super.onError(err, handler);
  }
}