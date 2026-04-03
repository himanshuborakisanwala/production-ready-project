import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:production_ready_project/core/network/dio_client.dart';
import 'package:production_ready_project/features/wishlist/data/datasources/wishlist_remote_datasource.dart';
import 'package:production_ready_project/features/wishlist/data/models/wishlist_item_model.dart';
import 'package:production_ready_project/features/wishlist/data/repositories/wishlist_repository_impl.dart';
import 'package:production_ready_project/features/wishlist/domain/repositories/wishlist_repository.dart';
import 'package:production_ready_project/shared/providers/dio_provider.dart';

part 'wishlist_provider.g.dart';

@riverpod
WishlistRemoteDataSource wishlistRemoteDataSource(Ref ref) {
  return WishlistRemoteDataSourceImpl(
    client: DioClient(dio: ref.watch(dioProvider)),
  );
}

@riverpod
WishlistRepository wishlistRepository(Ref ref) {
  return WishlistRepositoryImpl(
    remoteDataSource: ref.watch(wishlistRemoteDataSourceProvider),
  );
}

@riverpod
class WishlistNotifier extends _$WishlistNotifier {
  @override
  Future<List<WishlistItemModel>> build() async {
    final repo = ref.watch(wishlistRepositoryProvider);
    return repo.getWishlist();
  }

  Future<void> toggleWishlist(String productId) async {
    final repo = ref.read(wishlistRepositoryProvider);
    final current = state.value ?? [];
    final exists = current.any((item) => item.product.id == productId);

    if (exists) {
      await repo.removeFromWishlist(productId);
    } else {
      await repo.addToWishlist(productId);
    }
    ref.invalidateSelf();
  }

  Future<void> removeFromWishlist(String productId) async {
    final repo = ref.read(wishlistRepositoryProvider);
    await repo.removeFromWishlist(productId);
    ref.invalidateSelf();
  }
}
