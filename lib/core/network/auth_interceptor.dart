import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor({required String Function() getToken});

  String Function() _getToken = () => '';

  AuthInterceptor._({required String Function() getToken})
      : _getToken = getToken;

  factory AuthInterceptor.create({required String Function() getToken}) {
    return AuthInterceptor._(getToken: getToken);
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _getToken();
    if (token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Could implement token refresh logic here
    handler.next(err);
  }
}
