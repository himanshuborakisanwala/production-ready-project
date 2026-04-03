import 'package:flutter_test/flutter_test.dart';
import 'package:production_ready_project/features/product/data/datasources/product_remote_datasource.dart';
import 'package:production_ready_project/features/product/data/models/product_model.dart';
import 'package:production_ready_project/features/product/data/repositories/product_repository_impl.dart';

class FakeProductRemoteDataSource implements ProductRemoteDataSource {
  @override
  Future<({List<ProductModel> items, int totalPages, int totalItems})>
      getProducts({
    int page = 1,
    int limit = 10,
    String? categoryId,
    String? search,
  }) async {
    final products = List.generate(
      limit,
      (i) => ProductModel(
        id: 'prod_$i',
        name: 'Product $i',
        description: 'Description $i',
        price: 9.99 + i,
        imageUrl: 'https://example.com/$i.jpg',
        category: 'Test',
        categoryId: 'cat_1',
        rating: 4.0,
        reviewsCount: 10,
      ),
    );
    return (items: products, totalPages: 5, totalItems: 50);
  }

  @override
  Future<ProductModel> getProductDetail(String id) async {
    return ProductModel(
      id: id,
      name: 'Product Detail',
      description: 'Detailed description',
      price: 29.99,
      imageUrl: 'https://example.com/$id.jpg',
      category: 'Test',
      categoryId: 'cat_1',
      rating: 4.5,
      reviewsCount: 100,
    );
  }

  @override
  Future<List<CategoryModel>> getCategories() async {
    return const [
      CategoryModel(id: 'cat_1', name: 'Electronics', icon: 'devices'),
      CategoryModel(id: 'cat_2', name: 'Clothing', icon: 'checkroom'),
    ];
  }
}

void main() {
  late ProductRepositoryImpl repository;

  setUp(() {
    repository = ProductRepositoryImpl(
      remoteDataSource: FakeProductRemoteDataSource(),
    );
  });

  group('ProductRepositoryImpl', () {
    test('getProducts returns paginated products', () async {
      final result = await repository.getProducts();
      expect(result.items.length, 10);
      expect(result.totalPages, 5);
      expect(result.totalItems, 50);
    });

    test('getProducts respects limit parameter', () async {
      final result = await repository.getProducts(limit: 5);
      expect(result.items.length, 5);
    });

    test('getProductDetail returns correct product', () async {
      final product = await repository.getProductDetail('prod_1');
      expect(product.id, 'prod_1');
      expect(product.name, 'Product Detail');
      expect(product.price, 29.99);
    });

    test('getCategories returns list of categories', () async {
      final categories = await repository.getCategories();
      expect(categories.length, 2);
      expect(categories.first.name, 'Electronics');
    });
  });
}
