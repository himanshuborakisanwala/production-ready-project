import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:production_ready_project/core/constants/api_constants.dart';

/// Mock interceptor that simulates API responses for development.
/// Remove this and its registration in DioClient to use a real backend.
class MockInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Simulate network delay
    await Future<void>.delayed(const Duration(milliseconds: 400));

    final path = options.path;
    final method = options.method;

    final mockResponse = _getMockResponse(method, path, options.data);

    if (mockResponse != null) {
      handler.resolve(
        Response(
          requestOptions: options,
          statusCode: 200,
          data: mockResponse,
        ),
      );
    } else {
      handler.reject(
        DioException(
          requestOptions: options,
          response: Response(
            requestOptions: options,
            statusCode: 404,
            data: {'message': 'Endpoint not mocked: $method $path'},
          ),
          type: DioExceptionType.badResponse,
        ),
      );
    }
  }

  Map<String, dynamic>? _getMockResponse(
    String method,
    String path,
    dynamic body,
  ) {
    // Auth
    if (path == ApiConstants.login && method == 'POST') {
      return _authResponse();
    }
    if (path == ApiConstants.signup && method == 'POST') {
      return _authResponse();
    }
    if (path == ApiConstants.refreshToken && method == 'POST') {
      return _authResponse();
    }

    // Products
    if (path == ApiConstants.products && method == 'GET') {
      return _productsResponse();
    }
    if (path.startsWith('/products/') && method == 'GET') {
      final id = path.split('/').last;
      return _productDetailResponse(id);
    }

    // Categories
    if (path == ApiConstants.categories && method == 'GET') {
      return _categoriesResponse();
    }

    // Cart
    if (path == ApiConstants.cart && method == 'GET') {
      return _cartResponse();
    }
    if (path == ApiConstants.cartAdd && method == 'POST') {
      return {'success': true, 'message': 'Item added to cart'};
    }
    if (path == ApiConstants.cartUpdate && method == 'PUT') {
      return {'success': true, 'message': 'Cart updated'};
    }
    if (path.startsWith('/cart/remove/') && method == 'DELETE') {
      return {'success': true, 'message': 'Item removed from cart'};
    }

    // Wishlist
    if (path == ApiConstants.wishlist && method == 'GET') {
      return _wishlistResponse();
    }
    if (path == ApiConstants.wishlistAdd && method == 'POST') {
      return {'success': true, 'message': 'Added to wishlist'};
    }
    if (path.startsWith('/wishlist/remove/') && method == 'DELETE') {
      return {'success': true, 'message': 'Removed from wishlist'};
    }

    // Orders
    if (path == ApiConstants.orders && method == 'GET') {
      return _ordersResponse();
    }
    if (path == ApiConstants.orders && method == 'POST') {
      return {
        'success': true,
        'data': {'id': 'ord_new', 'status': 'confirmed'},
        'message': 'Order placed successfully',
      };
    }
    if (path.startsWith('/orders/') && method == 'GET') {
      final id = path.split('/').last;
      return _orderDetailResponse(id);
    }

    // Profile
    if (path == ApiConstants.profile && method == 'GET') {
      return _profileResponse();
    }
    if (path == ApiConstants.profile && method == 'PUT') {
      return {'success': true, 'message': 'Profile updated'};
    }

    // Addresses
    if (path == ApiConstants.addresses && method == 'GET') {
      return _addressesResponse();
    }
    if (path == ApiConstants.addresses && method == 'POST') {
      return {
        'success': true,
        'data': {
          'id': 'addr_new',
          ...(body is Map ? body : jsonDecode(body as String) as Map),
        },
        'message': 'Address added',
      };
    }
    if (path.startsWith('/addresses/') && method == 'PUT') {
      return {'success': true, 'message': 'Address updated'};
    }
    if (path.startsWith('/addresses/') && method == 'DELETE') {
      return {'success': true, 'message': 'Address deleted'};
    }

    return null;
  }

  // ---------- Mock Data Generators ----------

  Map<String, dynamic> _authResponse() => {
        'success': true,
        'data': {
          'user': {
            'id': 'user_1',
            'email': 'john@example.com',
            'name': 'John Doe',
            'phone': '+1234567890',
            'avatarUrl': null,
          },
          'accessToken': 'mock_access_token_123',
          'refreshToken': 'mock_refresh_token_456',
        },
      };

  Map<String, dynamic> _productsResponse() => {
        'success': true,
        'data': {
          'items': List.generate(
            10,
            (i) => _productJson('prod_$i', 'Product ${i + 1}'),
          ),
          'page': 1,
          'totalPages': 5,
          'totalItems': 50,
        },
      };

  Map<String, dynamic> _productDetailResponse(String id) => {
        'success': true,
        'data': _productJson(id, 'Product Detail'),
      };

  Map<String, dynamic> _productJson(String id, String name) => {
        'id': id,
        'name': name,
        'description':
            'High-quality product with premium materials and craftsmanship. '
                'Perfect for everyday use.',
        'price': 29.99 + (id.hashCode % 100),
        'imageUrl': 'https://picsum.photos/seed/$id/400/400',
        'images': [
          'https://picsum.photos/seed/${id}a/400/400',
          'https://picsum.photos/seed/${id}b/400/400',
        ],
        'category': 'Electronics',
        'categoryId': 'cat_1',
        'rating': 4.2 + (id.hashCode % 8) / 10,
        'reviewsCount': 42 + id.hashCode % 200,
        'inStock': true,
      };

  Map<String, dynamic> _categoriesResponse() => {
        'success': true,
        'data': [
          {'id': 'cat_1', 'name': 'Electronics', 'icon': 'devices'},
          {'id': 'cat_2', 'name': 'Clothing', 'icon': 'checkroom'},
          {'id': 'cat_3', 'name': 'Home & Garden', 'icon': 'home'},
          {'id': 'cat_4', 'name': 'Sports', 'icon': 'sports_soccer'},
          {'id': 'cat_5', 'name': 'Books', 'icon': 'menu_book'},
        ],
      };

  Map<String, dynamic> _cartResponse() => {
        'success': true,
        'data': {
          'items': [
            {
              'id': 'ci_1',
              'product': _productJson('prod_0', 'Product 1'),
              'quantity': 2,
            },
            {
              'id': 'ci_2',
              'product': _productJson('prod_1', 'Product 2'),
              'quantity': 1,
            },
          ],
        },
      };

  Map<String, dynamic> _wishlistResponse() => {
        'success': true,
        'data': {
          'items': [
            {'id': 'wi_1', 'product': _productJson('prod_2', 'Product 3')},
            {'id': 'wi_2', 'product': _productJson('prod_3', 'Product 4')},
          ],
        },
      };

  Map<String, dynamic> _ordersResponse() => {
        'success': true,
        'data': {
          'items': [
            _orderJson('ord_1', 'delivered'),
            _orderJson('ord_2', 'shipped'),
            _orderJson('ord_3', 'processing'),
          ],
          'page': 1,
          'totalPages': 1,
          'totalItems': 3,
        },
      };

  Map<String, dynamic> _orderDetailResponse(String id) => {
        'success': true,
        'data': _orderJson(id, 'processing'),
      };

  Map<String, dynamic> _orderJson(String id, String status) => {
        'id': id,
        'items': [
          {
            'id': 'oi_1',
            'product': _productJson('prod_0', 'Product 1'),
            'quantity': 2,
            'price': 29.99,
          },
        ],
        'totalAmount': 59.98,
        'status': status,
        'createdAt': DateTime.now()
            .subtract(const Duration(days: 2))
            .toIso8601String(),
        'address': {
          'id': 'addr_1',
          'name': 'John Doe',
          'phone': '+1234567890',
          'street': '123 Main St',
          'city': 'Springfield',
          'state': 'IL',
          'zipCode': '62701',
          'isDefault': true,
        },
      };

  Map<String, dynamic> _profileResponse() => {
        'success': true,
        'data': {
          'id': 'user_1',
          'email': 'john@example.com',
          'name': 'John Doe',
          'phone': '+1234567890',
          'avatarUrl': null,
        },
      };

  Map<String, dynamic> _addressesResponse() => {
        'success': true,
        'data': [
          {
            'id': 'addr_1',
            'name': 'John Doe',
            'phone': '+1234567890',
            'street': '123 Main St',
            'city': 'Springfield',
            'state': 'IL',
            'zipCode': '62701',
            'isDefault': true,
          },
          {
            'id': 'addr_2',
            'name': 'John Doe',
            'phone': '+1234567890',
            'street': '456 Oak Ave',
            'city': 'Chicago',
            'state': 'IL',
            'zipCode': '60601',
            'isDefault': false,
          },
        ],
      };
}
