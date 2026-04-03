import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:production_ready_project/core/network/dio_client.dart';
import 'package:production_ready_project/features/address/data/datasources/address_remote_datasource.dart';
import 'package:production_ready_project/features/address/data/models/address_model.dart';
import 'package:production_ready_project/features/address/data/repositories/address_repository_impl.dart';
import 'package:production_ready_project/features/address/domain/repositories/address_repository.dart';
import 'package:production_ready_project/shared/providers/dio_provider.dart';

part 'address_provider.g.dart';

@riverpod
AddressRemoteDataSource addressRemoteDataSource(Ref ref) {
  return AddressRemoteDataSourceImpl(
    client: DioClient(dio: ref.watch(dioProvider)),
  );
}

@riverpod
AddressRepository addressRepository(Ref ref) {
  return AddressRepositoryImpl(
    remoteDataSource: ref.watch(addressRemoteDataSourceProvider),
  );
}

@riverpod
Future<List<AddressModel>> addressList(Ref ref) async {
  final repo = ref.watch(addressRepositoryProvider);
  return repo.getAddresses();
}
