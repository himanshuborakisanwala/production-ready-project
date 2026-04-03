import 'package:production_ready_project/core/constants/api_constants.dart';
import 'package:production_ready_project/core/network/dio_client.dart';
import 'package:production_ready_project/features/wishlist/data/models/wishlist_item_model.dart';

abstract class WishlistRemoteDataSource {
  Future<List<WishlistItemModel>> getWishlist();
  Future<void> addToWishlist(String productId);
  Future<void> removeFromWishlist(String productId);
}

class WishlistRemoteDataSourceImpl implements WishlistRemoteDataSource {
  WishlistRemoteDataSourceImpl({required DioClient client}) : _client = client;

  final DioClient _client;

  @override
  Future<List<WishlistItemModel>> getWishlist() async {
    final response =
        await _client.get<Map<String, dynamic>>(ApiConstants.wishlist);
    final data = response['data'] as Map<String, dynamic>;
    return (data['items'] as List)
        .map((e) => WishlistItemModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> addToWishlist(String productId) async {
    await _client.post<Map<String, dynamic>>(
      ApiConstants.wishlistAdd,
      data: {'productId': productId},
    );
  }

  @override
  Future<void> removeFromWishlist(String productId) async {
    await _client.delete<Map<String, dynamic>>(
      ApiConstants.wishlistRemove(productId),
    );
  }
}
