import 'package:production_ready_project/core/constants/api_constants.dart';
import 'package:production_ready_project/core/network/dio_client.dart';
import 'package:production_ready_project/features/order/data/models/order_model.dart';

abstract class OrderRemoteDataSource {
  Future<List<OrderModel>> getOrders();
  Future<OrderModel> getOrderDetail(String id);
  Future<OrderModel> placeOrder(String addressId);
}

class OrderRemoteDataSourceImpl implements OrderRemoteDataSource {
  OrderRemoteDataSourceImpl({required DioClient client}) : _client = client;

  final DioClient _client;

  @override
  Future<List<OrderModel>> getOrders() async {
    final response =
        await _client.get<Map<String, dynamic>>(ApiConstants.orders);
    final data = response['data'] as Map<String, dynamic>;
    return (data['items'] as List)
        .map((e) => OrderModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<OrderModel> getOrderDetail(String id) async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiConstants.orderDetail(id),
    );
    return OrderModel.fromJson(response['data'] as Map<String, dynamic>);
  }

  @override
  Future<OrderModel> placeOrder(String addressId) async {
    final response = await _client.post<Map<String, dynamic>>(
      ApiConstants.orders,
      data: {'addressId': addressId},
    );
    return OrderModel.fromJson(response['data'] as Map<String, dynamic>);
  }
}
