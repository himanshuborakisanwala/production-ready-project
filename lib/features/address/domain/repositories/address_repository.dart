import 'package:production_ready_project/features/address/data/models/address_model.dart';

abstract class AddressRepository {
  Future<List<AddressModel>> getAddresses();
  Future<AddressModel> addAddress(Map<String, dynamic> data);
  Future<void> updateAddress(String id, Map<String, dynamic> data);
  Future<void> deleteAddress(String id);
}
