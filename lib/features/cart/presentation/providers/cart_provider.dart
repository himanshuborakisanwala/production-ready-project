import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:production_ready_project/core/network/dio_client.dart';
import 'package:production_ready_project/features/cart/data/datasources/cart_remote_datasource.dart';
import 'package:production_ready_project/features/cart/data/models/cart_item_model.dart';
import 'package:production_ready_project/features/cart/data/repositories/cart_repository_impl.dart';
import 'package:production_ready_project/features/cart/domain/repositories/cart_repository.dart';
import 'package:production_ready_project/shared/providers/dio_provider.dart';

part 'cart_provider.g.dart';

@riverpod
CartRemoteDataSource cartRemoteDataSource(Ref ref) {
  return CartRemoteDataSourceImpl(
    client: DioClient(dio: ref.watch(dioProvider)),
  );
}

@riverpod
CartRepository cartRepository(Ref ref) {
  return CartRepositoryImpl(
    remoteDataSource: ref.watch(cartRemoteDataSourceProvider),
  );
}

@riverpod
class CartNotifier extends _$CartNotifier {
  @override
  Future<List<CartItemModel>> build() async {
    final repo = ref.watch(cartRepositoryProvider);
    return repo.getCart();
  }

  Future<void> addToCart(String productId, {int quantity = 1}) async {
    final repo = ref.read(cartRepositoryProvider);
    await repo.addToCart(productId, quantity);
    ref.invalidateSelf();
  }

  Future<void> updateQuantity(String cartItemId, int quantity) async {
    final repo = ref.read(cartRepositoryProvider);
    if (quantity <= 0) {
      await repo.removeFromCart(cartItemId);
    } else {
      await repo.updateQuantity(cartItemId, quantity);
    }
    ref.invalidateSelf();
  }

  Future<void> removeFromCart(String cartItemId) async {
    final repo = ref.read(cartRepositoryProvider);
    await repo.removeFromCart(cartItemId);
    ref.invalidateSelf();
  }
}

@riverpod
double cartTotal(Ref ref) {
  final cartAsync = ref.watch(cartProvider);
  return cartAsync.value?.fold<double>(
        0,
        (total, item) => total + item.product.price * item.quantity,
      ) ??
      0;
}

@riverpod
int cartItemCount(Ref ref) {
  final cartAsync = ref.watch(cartProvider);
  return cartAsync.value?.fold<int>(
        0,
        (count, item) => count + item.quantity,
      ) ??
      0;
}
