import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_exception.freezed.dart';

@freezed
sealed class AppException with _$AppException implements Exception {
  const factory AppException.network({
    required String message,
    int? statusCode,
  }) = NetworkException;

  const factory AppException.server({
    required String message,
    int? statusCode,
  }) = ServerException;

  const factory AppException.unauthorized({
    @Default('Session expired. Please log in again.') String message,
  }) = UnauthorizedException;

  const factory AppException.notFound({
    @Default('Resource not found.') String message,
  }) = NotFoundException;

  const factory AppException.badRequest({
    required String message,
  }) = BadRequestException;

  const factory AppException.unknown({
    @Default('An unexpected error occurred.') String message,
  }) = UnknownException;

  static AppException fromDioException(DioException e) {
    return switch (e.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout =>
        const AppException.network(message: 'Connection timed out.'),
      DioExceptionType.connectionError =>
        const AppException.network(message: 'No internet connection.'),
      DioExceptionType.badResponse => _fromStatusCode(
          e.response?.statusCode,
          e.response?.data?['message'] as String?,
        ),
      _ => AppException.unknown(message: e.message ?? 'Unknown error'),
    };
  }

  static AppException _fromStatusCode(int? statusCode, String? message) {
    if (statusCode == null) {
      return AppException.unknown(message: message ?? 'Unexpected error.');
    }
    return switch (statusCode) {
      400 => AppException.badRequest(message: message ?? 'Bad request.'),
      401 => AppException.unauthorized(message: message ?? 'Unauthorized.'),
      404 => AppException.notFound(message: message ?? 'Not found.'),
      >= 500 => AppException.server(
          message: message ?? 'Server error.',
          statusCode: statusCode,
        ),
      _ => AppException.unknown(message: message ?? 'Unexpected error.'),
    };
  }
}
