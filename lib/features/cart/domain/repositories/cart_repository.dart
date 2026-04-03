import 'package:production_ready_project/features/cart/data/models/cart_item_model.dart';

abstract class CartRepository {
  Future<List<CartItemModel>> getCart();
  Future<void> addToCart(String productId, int quantity);
  Future<void> updateQuantity(String cartItemId, int quantity);
  Future<void> removeFromCart(String cartItemId);
}
