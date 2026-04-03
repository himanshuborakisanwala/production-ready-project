import 'package:production_ready_project/features/auth/data/models/auth_response_model.dart';

abstract class AuthRepository {
  Future<AuthResponseModel> login(String email, String password);
  Future<AuthResponseModel> signup(String name, String email, String password);
  Future<void> logout();
}
