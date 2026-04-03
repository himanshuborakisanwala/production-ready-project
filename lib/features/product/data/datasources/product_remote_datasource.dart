import 'package:production_ready_project/core/constants/api_constants.dart';
import 'package:production_ready_project/core/network/dio_client.dart';
import 'package:production_ready_project/features/product/data/models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<({List<ProductModel> items, int totalPages, int totalItems})>
      getProducts({int page = 1, int limit = 10, String? categoryId, String? search});
  Future<ProductModel> getProductDetail(String id);
  Future<List<CategoryModel>> getCategories();
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  ProductRemoteDataSourceImpl({required DioClient client}) : _client = client;

  final DioClient _client;

  @override
  Future<({List<ProductModel> items, int totalPages, int totalItems})>
      getProducts({
    int page = 1,
    int limit = 10,
    String? categoryId,
    String? search,
  }) async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiConstants.products,
      queryParameters: {
        'page': page,
        'limit': limit,
        if (categoryId != null) 'categoryId': categoryId,
        if (search != null) 'search': search,
      },
    );

    final data = response['data'] as Map<String, dynamic>;
    final items = (data['items'] as List)
        .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
        .toList();

    return (
      items: items,
      totalPages: data['totalPages'] as int,
      totalItems: data['totalItems'] as int,
    );
  }

  @override
  Future<ProductModel> getProductDetail(String id) async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiConstants.productDetail(id),
    );
    return ProductModel.fromJson(response['data'] as Map<String, dynamic>);
  }

  @override
  Future<List<CategoryModel>> getCategories() async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiConstants.categories,
    );
    return (response['data'] as List)
        .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
