import 'package:production_ready_project/features/auth/data/models/user_model.dart';
import 'package:production_ready_project/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:production_ready_project/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl({required ProfileRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  final ProfileRemoteDataSource _remoteDataSource;

  @override
  Future<UserModel> getProfile() => _remoteDataSource.getProfile();

  @override
  Future<void> updateProfile({String? name, String? phone}) =>
      _remoteDataSource.updateProfile(name: name, phone: phone);
}
