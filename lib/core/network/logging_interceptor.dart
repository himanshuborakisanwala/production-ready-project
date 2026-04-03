import 'dart:developer';

import 'package:dio/dio.dart';

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    log('┌─────────────────────────────────────────────');
    log('│ ${options.method} ${options.uri}');
    if (options.data != null) {
      log('│ Body: ${options.data}');
    }
    if (options.queryParameters.isNotEmpty) {
      log('│ Query: ${options.queryParameters}');
    }
    log('└─────────────────────────────────────────────');
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    log('┌─────────────────────────────────────────────');
    log('│ ${response.statusCode} ${response.requestOptions.uri}');
    log('│ Data: ${response.data}');
    log('└─────────────────────────────────────────────');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    log('┌─────────────────────────────────────────────');
    log('│ ERROR ${err.response?.statusCode} ${err.requestOptions.uri}');
    log('│ ${err.message}');
    log('└─────────────────────────────────────────────');
    handler.next(err);
  }
}
