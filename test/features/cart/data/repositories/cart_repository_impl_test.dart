import 'package:flutter_test/flutter_test.dart';
import 'package:production_ready_project/features/cart/data/datasources/cart_remote_datasource.dart';
import 'package:production_ready_project/features/cart/data/models/cart_item_model.dart';
import 'package:production_ready_project/features/cart/data/repositories/cart_repository_impl.dart';
import 'package:production_ready_project/features/product/data/models/product_model.dart';

class FakeCartRemoteDataSource implements CartRemoteDataSource {
  final List<CartItemModel> _items = [
    const CartItemModel(
      id: 'ci_1',
      product: ProductModel(
        id: 'prod_1',
        name: 'Product 1',
        description: 'Desc',
        price: 10.0,
        imageUrl: 'https://example.com/1.jpg',
        category: 'Test',
        categoryId: 'cat_1',
        rating: 4.0,
        reviewsCount: 10,
      ),
      quantity: 2,
    ),
  ];

  @override
  Future<List<CartItemModel>> getCart() async => _items;

  @override
  Future<void> addToCart(String productId, int quantity) async {}

  @override
  Future<void> updateQuantity(String cartItemId, int quantity) async {}

  @override
  Future<void> removeFromCart(String cartItemId) async {}
}

void main() {
  late CartRepositoryImpl repository;

  setUp(() {
    repository = CartRepositoryImpl(
      remoteDataSource: FakeCartRemoteDataSource(),
    );
  });

  group('CartRepositoryImpl', () {
    test('getCart returns cart items', () async {
      final items = await repository.getCart();
      expect(items.length, 1);
      expect(items.first.quantity, 2);
    });

    test('addToCart completes without error', () async {
      await expectLater(
        repository.addToCart('prod_1', 1),
        completes,
      );
    });

    test('updateQuantity completes without error', () async {
      await expectLater(
        repository.updateQuantity('ci_1', 3),
        completes,
      );
    });

    test('removeFromCart completes without error', () async {
      await expectLater(
        repository.removeFromCart('ci_1'),
        completes,
      );
    });
  });
}
