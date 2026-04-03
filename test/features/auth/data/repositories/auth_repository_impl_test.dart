import 'package:flutter_test/flutter_test.dart';
import 'package:production_ready_project/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:production_ready_project/features/auth/data/models/auth_response_model.dart';
import 'package:production_ready_project/features/auth/data/models/user_model.dart';
import 'package:production_ready_project/features/auth/data/repositories/auth_repository_impl.dart';

class FakeAuthRemoteDataSource implements AuthRemoteDataSource {
  @override
  Future<AuthResponseModel> login(String email, String password) async {
    return const AuthResponseModel(
      user: UserModel(id: '1', email: 'test@test.com', name: 'Test'),
      accessToken: 'token',
      refreshToken: 'refresh',
    );
  }

  @override
  Future<AuthResponseModel> signup(
    String name,
    String email,
    String password,
  ) async {
    return AuthResponseModel(
      user: UserModel(id: '2', email: email, name: name),
      accessToken: 'token',
      refreshToken: 'refresh',
    );
  }

  @override
  Future<AuthResponseModel> refreshToken(String refreshToken) async {
    return const AuthResponseModel(
      user: UserModel(id: '1', email: 'test@test.com', name: 'Test'),
      accessToken: 'new_token',
      refreshToken: 'new_refresh',
    );
  }
}

void main() {
  late AuthRepositoryImpl repository;
  late FakeAuthRemoteDataSource fakeDataSource;

  setUp(() {
    fakeDataSource = FakeAuthRemoteDataSource();
    repository = AuthRepositoryImpl(remoteDataSource: fakeDataSource);
  });

  group('AuthRepositoryImpl', () {
    test('login returns auth response', () async {
      final result = await repository.login('test@test.com', 'password');
      expect(result.user.email, 'test@test.com');
      expect(result.accessToken, 'token');
    });

    test('signup returns auth response with correct name', () async {
      final result = await repository.signup(
        'New User',
        'new@test.com',
        'password',
      );
      expect(result.user.name, 'New User');
      expect(result.user.email, 'new@test.com');
    });

    test('logout completes without error', () async {
      expect(() => repository.logout(), returnsNormally);
    });
  });
}
