import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:production_ready_project/core/network/dio_client.dart';
import 'package:production_ready_project/features/order/data/datasources/order_remote_datasource.dart';
import 'package:production_ready_project/features/order/data/models/order_model.dart';
import 'package:production_ready_project/features/order/data/repositories/order_repository_impl.dart';
import 'package:production_ready_project/features/order/domain/repositories/order_repository.dart';
import 'package:production_ready_project/shared/providers/dio_provider.dart';

part 'order_provider.g.dart';

@riverpod
OrderRemoteDataSource orderRemoteDataSource(Ref ref) {
  return OrderRemoteDataSourceImpl(
    client: DioClient(dio: ref.watch(dioProvider)),
  );
}

@riverpod
OrderRepository orderRepository(Ref ref) {
  return OrderRepositoryImpl(
    remoteDataSource: ref.watch(orderRemoteDataSourceProvider),
  );
}

@riverpod
Future<List<OrderModel>> orderList(Ref ref) async {
  final repo = ref.watch(orderRepositoryProvider);
  return repo.getOrders();
}

@riverpod
Future<OrderModel> orderDetail(Ref ref, String orderId) async {
  final repo = ref.watch(orderRepositoryProvider);
  return repo.getOrderDetail(orderId);
}

@riverpod
class PlaceOrderNotifier extends _$PlaceOrderNotifier {
  @override
  AsyncValue<OrderModel?> build() => const AsyncData(null);

  Future<bool> placeOrder(String addressId) async {
    state = const AsyncLoading();
    try {
      final repo = ref.read(orderRepositoryProvider);
      final order = await repo.placeOrder(addressId);
      state = AsyncData(order);
      ref.invalidate(orderListProvider);
      return true;
    } catch (e, st) {
      state = AsyncError(e, st);
      return false;
    }
  }
}
