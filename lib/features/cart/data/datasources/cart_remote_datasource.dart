import 'package:production_ready_project/core/constants/api_constants.dart';
import 'package:production_ready_project/core/network/dio_client.dart';
import 'package:production_ready_project/features/cart/data/models/cart_item_model.dart';

abstract class CartRemoteDataSource {
  Future<List<CartItemModel>> getCart();
  Future<void> addToCart(String productId, int quantity);
  Future<void> updateQuantity(String cartItemId, int quantity);
  Future<void> removeFromCart(String cartItemId);
}

class CartRemoteDataSourceImpl implements CartRemoteDataSource {
  CartRemoteDataSourceImpl({required DioClient client}) : _client = client;

  final DioClient _client;

  @override
  Future<List<CartItemModel>> getCart() async {
    final response = await _client.get<Map<String, dynamic>>(ApiConstants.cart);
    final data = response['data'] as Map<String, dynamic>;
    return (data['items'] as List)
        .map((e) => CartItemModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> addToCart(String productId, int quantity) async {
    await _client.post<Map<String, dynamic>>(
      ApiConstants.cartAdd,
      data: {'productId': productId, 'quantity': quantity},
    );
  }

  @override
  Future<void> updateQuantity(String cartItemId, int quantity) async {
    await _client.put<Map<String, dynamic>>(
      ApiConstants.cartUpdate,
      data: {'cartItemId': cartItemId, 'quantity': quantity},
    );
  }

  @override
  Future<void> removeFromCart(String cartItemId) async {
    await _client.delete<Map<String, dynamic>>(
      ApiConstants.cartRemove(cartItemId),
    );
  }
}
