import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:production_ready_project/core/network/dio_client.dart';
import 'package:production_ready_project/features/auth/data/models/user_model.dart';
import 'package:production_ready_project/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:production_ready_project/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:production_ready_project/features/profile/domain/repositories/profile_repository.dart';
import 'package:production_ready_project/shared/providers/dio_provider.dart';

part 'profile_provider.g.dart';

@riverpod
ProfileRemoteDataSource profileRemoteDataSource(Ref ref) {
  return ProfileRemoteDataSourceImpl(
    client: DioClient(dio: ref.watch(dioProvider)),
  );
}

@riverpod
ProfileRepository profileRepository(Ref ref) {
  return ProfileRepositoryImpl(
    remoteDataSource: ref.watch(profileRemoteDataSourceProvider),
  );
}

@riverpod
Future<UserModel> profile(Ref ref) async {
  final repo = ref.watch(profileRepositoryProvider);
  return repo.getProfile();
}
