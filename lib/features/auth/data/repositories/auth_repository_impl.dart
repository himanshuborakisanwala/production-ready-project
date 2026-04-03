import 'package:production_ready_project/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:production_ready_project/features/auth/data/models/auth_response_model.dart';
import 'package:production_ready_project/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({required AuthRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  final AuthRemoteDataSource _remoteDataSource;

  @override
  Future<AuthResponseModel> login(String email, String password) {
    return _remoteDataSource.login(email, password);
  }

  @override
  Future<AuthResponseModel> signup(
    String name,
    String email,
    String password,
  ) {
    return _remoteDataSource.signup(name, email, password);
  }

  @override
  Future<void> logout() async {
    // Clear local tokens / session data
  }
}
