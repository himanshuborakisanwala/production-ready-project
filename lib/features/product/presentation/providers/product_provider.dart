import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:production_ready_project/core/constants/app_constants.dart';
import 'package:production_ready_project/core/network/dio_client.dart';
import 'package:production_ready_project/features/product/data/datasources/product_remote_datasource.dart';
import 'package:production_ready_project/features/product/data/models/product_model.dart';
import 'package:production_ready_project/features/product/data/repositories/product_repository_impl.dart';
import 'package:production_ready_project/features/product/domain/repositories/product_repository.dart';
import 'package:production_ready_project/shared/providers/dio_provider.dart';

part 'product_provider.g.dart';

@riverpod
ProductRemoteDataSource productRemoteDataSource(Ref ref) {
  return ProductRemoteDataSourceImpl(
    client: DioClient(dio: ref.watch(dioProvider)),
  );
}

@riverpod
ProductRepository productRepository(Ref ref) {
  return ProductRepositoryImpl(
    remoteDataSource: ref.watch(productRemoteDataSourceProvider),
  );
}

@riverpod
Future<List<CategoryModel>> categories(Ref ref) async {
  final repo = ref.watch(productRepositoryProvider);
  return repo.getCategories();
}

@riverpod
Future<ProductModel> productDetail(Ref ref, String productId) async {
  final repo = ref.watch(productRepositoryProvider);
  return repo.getProductDetail(productId);
}

@riverpod
class ProductListNotifier extends _$ProductListNotifier {
  int _currentPage = 1;
  int _totalPages = 1;
  String? _categoryId;
  String? _searchQuery;

  bool get canLoadMore => _currentPage < _totalPages;

  @override
  Future<List<ProductModel>> build() async {
    _currentPage = 1;
    return _fetchProducts();
  }

  Future<List<ProductModel>> _fetchProducts() async {
    final repo = ref.read(productRepositoryProvider);
    final result = await repo.getProducts(
      page: _currentPage,
      limit: AppConstants.defaultPageSize,
      categoryId: _categoryId,
      search: _searchQuery,
    );
    _totalPages = result.totalPages;
    return result.items;
  }

  Future<void> loadMore() async {
    if (!canLoadMore) return;
    final currentItems = state.value ?? [];
    _currentPage++;
    try {
      final newItems = await _fetchProducts();
      state = AsyncData([...currentItems, ...newItems]);
    } catch (e, st) {
      _currentPage--;
      state = AsyncError(e, st);
    }
  }

  Future<void> filterByCategory(String? categoryId) async {
    _categoryId = categoryId;
    _currentPage = 1;
    state = const AsyncLoading();
    state = await AsyncValue.guard(_fetchProducts);
  }

  Future<void> search(String? query) async {
    _searchQuery = query?.isEmpty == true ? null : query;
    _currentPage = 1;
    state = const AsyncLoading();
    state = await AsyncValue.guard(_fetchProducts);
  }

  Future<void> refresh() async {
    _currentPage = 1;
    state = const AsyncLoading();
    state = await AsyncValue.guard(_fetchProducts);
  }
}
