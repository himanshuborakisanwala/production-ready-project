import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:production_ready_project/core/network/dio_client.dart';
import 'package:production_ready_project/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:production_ready_project/features/auth/data/models/user_model.dart';
import 'package:production_ready_project/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:production_ready_project/features/auth/domain/repositories/auth_repository.dart';
import 'package:production_ready_project/shared/providers/dio_provider.dart';

part 'auth_provider.freezed.dart';
part 'auth_provider.g.dart';

abstract final class _AuthKeys {
  static const accessToken = 'access_token';
  static const refreshToken = 'refresh_token';
  static const userData = 'user_data';
}

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    UserModel? user,
    @Default(false) bool isLoading,
    String? error,
  }) = _AuthState;
}

@Riverpod(keepAlive: true)
AuthRemoteDataSource authRemoteDataSource(Ref ref) {
  return AuthRemoteDataSourceImpl(
    client: DioClient(dio: ref.watch(dioProvider)),
  );
}

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) {
  return AuthRepositoryImpl(
    remoteDataSource: ref.watch(authRemoteDataSourceProvider),
  );
}

@Riverpod(keepAlive: true)
class AuthNotifier extends _$AuthNotifier {
  String _accessToken = '';

  String get accessToken => _accessToken;

  @override
  AsyncValue<AuthState> build() {
    _tryRestoreSession();
    return const AsyncData(AuthState());
  }

  Future<void> _tryRestoreSession() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(_AuthKeys.accessToken);
    final userJson = prefs.getString(_AuthKeys.userData);

    if (token != null && userJson != null) {
      _accessToken = token;
      final user = UserModel.fromJson(
        jsonDecode(userJson) as Map<String, dynamic>,
      );
      state = AsyncData(AuthState(user: user));
    }
  }

  Future<void> _saveSession(String accessToken, String refreshToken, UserModel user) async {
    _accessToken = accessToken;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_AuthKeys.accessToken, accessToken);
    await prefs.setString(_AuthKeys.refreshToken, refreshToken);
    await prefs.setString(_AuthKeys.userData, jsonEncode(user.toJson()));
  }

  Future<void> _clearSession() async {
    _accessToken = '';
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_AuthKeys.accessToken);
    await prefs.remove(_AuthKeys.refreshToken);
    await prefs.remove(_AuthKeys.userData);
  }

  Future<void> login(String email, String password) async {
    state = const AsyncLoading();
    try {
      final repo = ref.read(authRepositoryProvider);
      final response = await repo.login(email, password);
      await _saveSession(response.accessToken, response.refreshToken, response.user);
      state = AsyncData(AuthState(user: response.user));
    } catch (e) {
      state = AsyncData(AuthState(error: e.toString()));
    }
  }

  Future<void> signup(String name, String email, String password) async {
    state = const AsyncLoading();
    try {
      final repo = ref.read(authRepositoryProvider);
      final response = await repo.signup(name, email, password);
      await _saveSession(response.accessToken, response.refreshToken, response.user);
      state = AsyncData(AuthState(user: response.user));
    } catch (e) {
      state = AsyncData(AuthState(error: e.toString()));
    }
  }

  Future<void> logout() async {
    await _clearSession();
    state = const AsyncData(AuthState());
  }
}
