import 'package:production_ready_project/features/product/data/models/product_model.dart';

abstract class ProductRepository {
  Future<({List<ProductModel> items, int totalPages, int totalItems})>
      getProducts({int page = 1, int limit = 10, String? categoryId, String? search});
  Future<ProductModel> getProductDetail(String id);
  Future<List<CategoryModel>> getCategories();
}
