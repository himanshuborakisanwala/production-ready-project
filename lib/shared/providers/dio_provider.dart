import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:production_ready_project/core/network/auth_interceptor.dart';
import 'package:production_ready_project/core/network/dio_client.dart';
import 'package:production_ready_project/core/network/logging_interceptor.dart';
import 'package:production_ready_project/core/network/mock_interceptor.dart';
import 'package:production_ready_project/features/auth/presentation/providers/auth_provider.dart';

part 'dio_provider.g.dart';

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final authNotifier = ref.read(authProvider.notifier);

  return DioClient.createDio(
    interceptors: [
      AuthInterceptor.create(
        getToken: () => authNotifier.accessToken,
      ),
      LoggingInterceptor(),
      // Remove MockInterceptor to use a real backend
      MockInterceptor(),
    ],
  );
}

@Riverpod(keepAlive: true)
DioClient dioClient(Ref ref) {
  return DioClient(dio: ref.watch(dioProvider));
}
