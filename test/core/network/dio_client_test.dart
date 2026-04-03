import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:production_ready_project/core/errors/app_exception.dart';
import 'package:production_ready_project/core/network/dio_client.dart';

void main() {
  group('DioClient', () {
    late DioClient dioClient;

    setUp(() {
      final dio = Dio(BaseOptions(baseUrl: 'https://test.com'));
      // Add a mock interceptor that returns success for all requests
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            handler.resolve(
              Response(
                requestOptions: options,
                statusCode: 200,
                data: <String, dynamic>{'success': true},
              ),
            );
          },
        ),
      );
      dioClient = DioClient(dio: dio);
    });

    test('get returns data on success', () async {
      final result = await dioClient.get<Map<String, dynamic>>('/test');
      expect(result['success'], true);
    });

    test('post returns data on success', () async {
      final result = await dioClient.post<Map<String, dynamic>>(
        '/test',
        data: {'key': 'value'},
      );
      expect(result['success'], true);
    });

    test('put returns data on success', () async {
      final result = await dioClient.put<Map<String, dynamic>>(
        '/test',
        data: {'key': 'value'},
      );
      expect(result['success'], true);
    });

    test('delete returns data on success', () async {
      final result = await dioClient.delete<Map<String, dynamic>>('/test');
      expect(result['success'], true);
    });

    test('throws AppException on DioException', () async {
      final dio = Dio(BaseOptions(baseUrl: 'https://test.com'));
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            handler.reject(
              DioException(
                requestOptions: options,
                type: DioExceptionType.connectionTimeout,
              ),
            );
          },
        ),
      );
      final client = DioClient(dio: dio);

      expect(
        () => client.get<Map<String, dynamic>>('/test'),
        throwsA(isA<AppException>()),
      );
    });
  });

  group('DioClient.createDio', () {
    test('creates Dio with correct base options', () {
      final dio = DioClient.createDio();
      expect(dio.options.baseUrl, isNotEmpty);
      expect(dio.options.headers['Content-Type'], 'application/json');
    });

    test('adds provided interceptors', () {
      final interceptor = LogInterceptor();
      final dio = DioClient.createDio(interceptors: [interceptor]);
      expect(dio.interceptors, contains(interceptor));
    });
  });
}
