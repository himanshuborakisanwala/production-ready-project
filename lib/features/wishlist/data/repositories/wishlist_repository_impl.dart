import 'package:production_ready_project/features/wishlist/data/datasources/wishlist_remote_datasource.dart';
import 'package:production_ready_project/features/wishlist/data/models/wishlist_item_model.dart';
import 'package:production_ready_project/features/wishlist/domain/repositories/wishlist_repository.dart';

class WishlistRepositoryImpl implements WishlistRepository {
  WishlistRepositoryImpl({required WishlistRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  final WishlistRemoteDataSource _remoteDataSource;

  @override
  Future<List<WishlistItemModel>> getWishlist() =>
      _remoteDataSource.getWishlist();

  @override
  Future<void> addToWishlist(String productId) =>
      _remoteDataSource.addToWishlist(productId);

  @override
  Future<void> removeFromWishlist(String productId) =>
      _remoteDataSource.removeFromWishlist(productId);
}
