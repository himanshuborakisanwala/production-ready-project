import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:production_ready_project/features/auth/presentation/providers/auth_provider.dart';
import 'package:production_ready_project/features/auth/presentation/screens/login_screen.dart';
import 'package:production_ready_project/features/auth/presentation/screens/signup_screen.dart';
import 'package:production_ready_project/features/product/presentation/screens/product_list_screen.dart';
import 'package:production_ready_project/features/product/presentation/screens/product_detail_screen.dart';
import 'package:production_ready_project/features/cart/presentation/screens/cart_screen.dart';
import 'package:production_ready_project/features/wishlist/presentation/screens/wishlist_screen.dart';
import 'package:production_ready_project/features/order/presentation/screens/order_list_screen.dart';
import 'package:production_ready_project/features/order/presentation/screens/order_detail_screen.dart';
import 'package:production_ready_project/features/order/presentation/screens/checkout_screen.dart';
import 'package:production_ready_project/features/profile/presentation/screens/profile_screen.dart';
import 'package:production_ready_project/features/profile/presentation/screens/edit_profile_screen.dart';
import 'package:production_ready_project/features/address/presentation/screens/address_list_screen.dart';
import 'package:production_ready_project/features/address/presentation/screens/add_address_screen.dart';
import 'package:production_ready_project/shared/widgets/app_scaffold.dart';

part 'app_router.g.dart';

abstract final class AppRoutes {
  static const login = '/login';
  static const signup = '/signup';
  static const products = '/products';
  static const productDetail = '/products/:id';
  static const cart = '/cart';
  static const wishlist = '/wishlist';
  static const orders = '/orders';
  static const orderDetail = '/orders/:id';
  static const checkout = '/checkout';
  static const profile = '/profile';
  static const editProfile = '/profile/edit';
  static const addresses = '/addresses';
  static const addAddress = '/addresses/add';
  static const editAddress = '/addresses/edit/:id';
}

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

@riverpod
GoRouter router(Ref ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.products,
    redirect: (context, state) {
      final isAuthenticated = authState.value?.user != null;
      final isAuthRoute = state.matchedLocation == AppRoutes.login ||
          state.matchedLocation == AppRoutes.signup;

      if (!isAuthenticated && !isAuthRoute) {
        return AppRoutes.login;
      }
      if (isAuthenticated && isAuthRoute) {
        return AppRoutes.products;
      }
      return null;
    },
    routes: [
      // Auth routes (no shell)
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.signup,
        builder: (context, state) => const SignupScreen(),
      ),

      // Main app with bottom nav shell
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => AppScaffold(child: child),
        routes: [
          GoRoute(
            path: AppRoutes.products,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: ProductListScreen(),
            ),
          ),
          GoRoute(
            path: AppRoutes.wishlist,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: WishlistScreen(),
            ),
          ),
          GoRoute(
            path: AppRoutes.orders,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: OrderListScreen(),
            ),
          ),
          GoRoute(
            path: AppRoutes.profile,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: ProfileScreen(),
            ),
          ),
        ],
      ),

      // Detail routes (full screen, above shell)
      GoRoute(
        path: AppRoutes.productDetail,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => ProductDetailScreen(
          productId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.cart,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const CartScreen(),
      ),
      GoRoute(
        path: AppRoutes.checkout,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const CheckoutScreen(),
      ),
      GoRoute(
        path: AppRoutes.orderDetail,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => OrderDetailScreen(
          orderId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.editProfile,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const EditProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.addresses,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const AddressListScreen(),
      ),
      GoRoute(
        path: AppRoutes.addAddress,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const AddAddressScreen(),
      ),
      GoRoute(
        path: AppRoutes.editAddress,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => AddAddressScreen(
          addressId: state.pathParameters['id'],
        ),
      ),
    ],
  );
}
