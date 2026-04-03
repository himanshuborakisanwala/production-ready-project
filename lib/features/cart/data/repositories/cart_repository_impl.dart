import 'package:production_ready_project/features/cart/data/datasources/cart_remote_datasource.dart';
import 'package:production_ready_project/features/cart/data/models/cart_item_model.dart';
import 'package:production_ready_project/features/cart/domain/repositories/cart_repository.dart';

class CartRepositoryImpl implements CartRepository {
  CartRepositoryImpl({required CartRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  final CartRemoteDataSource _remoteDataSource;

  @override
  Future<List<CartItemModel>> getCart() => _remoteDataSource.getCart();

  @override
  Future<void> addToCart(String productId, int quantity) =>
      _remoteDataSource.addToCart(productId, quantity);

  @override
  Future<void> updateQuantity(String cartItemId, int quantity) =>
      _remoteDataSource.updateQuantity(cartItemId, quantity);

  @override
  Future<void> removeFromCart(String cartItemId) =>
      _remoteDataSource.removeFromCart(cartItemId);
}
