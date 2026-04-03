import 'package:production_ready_project/features/order/data/datasources/order_remote_datasource.dart';
import 'package:production_ready_project/features/order/data/models/order_model.dart';
import 'package:production_ready_project/features/order/domain/repositories/order_repository.dart';

class OrderRepositoryImpl implements OrderRepository {
  OrderRepositoryImpl({required OrderRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  final OrderRemoteDataSource _remoteDataSource;

  @override
  Future<List<OrderModel>> getOrders() => _remoteDataSource.getOrders();

  @override
  Future<OrderModel> getOrderDetail(String id) =>
      _remoteDataSource.getOrderDetail(id);

  @override
  Future<OrderModel> placeOrder(String addressId) =>
      _remoteDataSource.placeOrder(addressId);
}
