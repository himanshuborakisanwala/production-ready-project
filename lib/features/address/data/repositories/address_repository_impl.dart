import 'package:production_ready_project/features/address/data/datasources/address_remote_datasource.dart';
import 'package:production_ready_project/features/address/data/models/address_model.dart';
import 'package:production_ready_project/features/address/domain/repositories/address_repository.dart';

class AddressRepositoryImpl implements AddressRepository {
  AddressRepositoryImpl({required AddressRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  final AddressRemoteDataSource _remoteDataSource;

  @override
  Future<List<AddressModel>> getAddresses() =>
      _remoteDataSource.getAddresses();

  @override
  Future<AddressModel> addAddress(Map<String, dynamic> data) =>
      _remoteDataSource.addAddress(data);

  @override
  Future<void> updateAddress(String id, Map<String, dynamic> data) =>
      _remoteDataSource.updateAddress(id, data);

  @override
  Future<void> deleteAddress(String id) =>
      _remoteDataSource.deleteAddress(id);
}
