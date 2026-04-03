import 'package:production_ready_project/core/constants/api_constants.dart';
import 'package:production_ready_project/core/network/dio_client.dart';
import 'package:production_ready_project/features/auth/data/models/auth_response_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponseModel> login(String email, String password);
  Future<AuthResponseModel> signup(String name, String email, String password);
  Future<AuthResponseModel> refreshToken(String refreshToken);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl({required DioClient client}) : _client = client;

  final DioClient _client;

  @override
  Future<AuthResponseModel> login(String email, String password) async {
    final response = await _client.post<Map<String, dynamic>>(
      ApiConstants.login,
      data: {'email': email, 'password': password},
    );
    return AuthResponseModel.fromJson(
      response['data'] as Map<String, dynamic>,
    );
  }

  @override
  Future<AuthResponseModel> signup(
    String name,
    String email,
    String password,
  ) async {
    final response = await _client.post<Map<String, dynamic>>(
      ApiConstants.signup,
      data: {'name': name, 'email': email, 'password': password},
    );
    return AuthResponseModel.fromJson(
      response['data'] as Map<String, dynamic>,
    );
  }

  @override
  Future<AuthResponseModel> refreshToken(String refreshToken) async {
    final response = await _client.post<Map<String, dynamic>>(
      ApiConstants.refreshToken,
      data: {'refreshToken': refreshToken},
    );
    return AuthResponseModel.fromJson(
      response['data'] as Map<String, dynamic>,
    );
  }
}
