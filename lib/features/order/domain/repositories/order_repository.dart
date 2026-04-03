import 'package:production_ready_project/features/order/data/models/order_model.dart';

abstract class OrderRepository {
  Future<List<OrderModel>> getOrders();
  Future<OrderModel> getOrderDetail(String id);
  Future<OrderModel> placeOrder(String addressId);
}
