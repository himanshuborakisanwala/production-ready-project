import 'package:production_ready_project/features/auth/data/models/user_model.dart';

abstract class ProfileRepository {
  Future<UserModel> getProfile();
  Future<void> updateProfile({String? name, String? phone});
}
