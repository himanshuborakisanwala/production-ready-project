import 'package:production_ready_project/features/product/data/datasources/product_remote_datasource.dart';
import 'package:production_ready_project/features/product/data/models/product_model.dart';
import 'package:production_ready_project/features/product/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  ProductRepositoryImpl({required ProductRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  final ProductRemoteDataSource _remoteDataSource;

  @override
  Future<({List<ProductModel> items, int totalPages, int totalItems})>
      getProducts({
    int page = 1,
    int limit = 10,
    String? categoryId,
    String? search,
  }) {
    return _remoteDataSource.getProducts(
      page: page,
      limit: limit,
      categoryId: categoryId,
      search: search,
    );
  }

  @override
  Future<ProductModel> getProductDetail(String id) {
    return _remoteDataSource.getProductDetail(id);
  }

  @override
  Future<List<CategoryModel>> getCategories() {
    return _remoteDataSource.getCategories();
  }
}
