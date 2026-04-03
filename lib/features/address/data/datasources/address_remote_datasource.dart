import 'package:production_ready_project/core/constants/api_constants.dart';
import 'package:production_ready_project/core/network/dio_client.dart';
import 'package:production_ready_project/features/address/data/models/address_model.dart';

abstract class AddressRemoteDataSource {
  Future<List<AddressModel>> getAddresses();
  Future<AddressModel> addAddress(Map<String, dynamic> data);
  Future<void> updateAddress(String id, Map<String, dynamic> data);
  Future<void> deleteAddress(String id);
}

class AddressRemoteDataSourceImpl implements AddressRemoteDataSource {
  AddressRemoteDataSourceImpl({required DioClient client}) : _client = client;

  final DioClient _client;

  @override
  Future<List<AddressModel>> getAddresses() async {
    final response =
        await _client.get<Map<String, dynamic>>(ApiConstants.addresses);
    return (response['data'] as List)
        .map((e) => AddressModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<AddressModel> addAddress(Map<String, dynamic> data) async {
    final response = await _client.post<Map<String, dynamic>>(
      ApiConstants.addresses,
      data: data,
    );
    return AddressModel.fromJson(response['data'] as Map<String, dynamic>);
  }

  @override
  Future<void> updateAddress(String id, Map<String, dynamic> data) async {
    await _client.put<Map<String, dynamic>>(
      ApiConstants.addressDetail(id),
      data: data,
    );
  }

  @override
  Future<void> deleteAddress(String id) async {
    await _client.delete<Map<String, dynamic>>(
      ApiConstants.addressDetail(id),
    );
  }
}
