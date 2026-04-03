import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:production_ready_project/core/errors/app_exception.dart';

void main() {
  group('AppException', () {
    test('creates NetworkException', () {
      const exception = AppException.network(message: 'No internet');
      expect(exception, isA<NetworkException>());
      expect(exception.message, 'No internet');
    });

    test('creates UnauthorizedException with default message', () {
      const exception = AppException.unauthorized();
      expect(exception, isA<UnauthorizedException>());
      expect(exception.message, 'Session expired. Please log in again.');
    });

    test('creates ServerException with status code', () {
      const exception =
          AppException.server(message: 'Internal error', statusCode: 500);
      expect(exception, isA<ServerException>());
    });

    group('fromDioException', () {
      test('handles connection timeout', () {
        final dioException = DioException(
          requestOptions: RequestOptions(),
          type: DioExceptionType.connectionTimeout,
        );

        final result = AppException.fromDioException(dioException);
        expect(result, isA<NetworkException>());
        expect(result.message, 'Connection timed out.');
      });

      test('handles connection error', () {
        final dioException = DioException(
          requestOptions: RequestOptions(),
          type: DioExceptionType.connectionError,
        );

        final result = AppException.fromDioException(dioException);
        expect(result, isA<NetworkException>());
        expect(result.message, 'No internet connection.');
      });

      test('handles 401 response', () {
        final dioException = DioException(
          requestOptions: RequestOptions(),
          type: DioExceptionType.badResponse,
          response: Response(
            requestOptions: RequestOptions(),
            statusCode: 401,
          ),
        );

        final result = AppException.fromDioException(dioException);
        expect(result, isA<UnauthorizedException>());
      });

      test('handles 404 response', () {
        final dioException = DioException(
          requestOptions: RequestOptions(),
          type: DioExceptionType.badResponse,
          response: Response(
            requestOptions: RequestOptions(),
            statusCode: 404,
          ),
        );

        final result = AppException.fromDioException(dioException);
        expect(result, isA<NotFoundException>());
      });

      test('handles 500 response', () {
        final dioException = DioException(
          requestOptions: RequestOptions(),
          type: DioExceptionType.badResponse,
          response: Response(
            requestOptions: RequestOptions(),
            statusCode: 500,
          ),
        );

        final result = AppException.fromDioException(dioException);
        expect(result, isA<ServerException>());
      });
    });
  });
}
