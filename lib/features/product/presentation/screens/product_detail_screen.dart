import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:production_ready_project/core/router/app_router.dart';
import 'package:production_ready_project/core/utils/extensions.dart';
import 'package:production_ready_project/core/utils/responsive.dart';
import 'package:production_ready_project/features/cart/presentation/providers/cart_provider.dart';
import 'package:production_ready_project/features/product/presentation/providers/product_provider.dart';
import 'package:production_ready_project/features/wishlist/presentation/providers/wishlist_provider.dart';
import 'package:production_ready_project/shared/widgets/async_value_widget.dart';

class ProductDetailScreen extends ConsumerWidget {
  const ProductDetailScreen({required this.productId, super.key});

  final String productId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productAsync = ref.watch(productDetailProvider(productId));

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () => context.push(AppRoutes.cart),
          ),
        ],
      ),
      body: AsyncValueWidget(
        value: productAsync,
        data: (product) {
          final isWide = !context.responsive.isCompact;

          Widget imageSection() => AspectRatio(
                aspectRatio: isWide ? 0.85 : 1,
                child: Image.network(
                  product.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: context.colorScheme.surfaceContainerHighest,
                    child: Icon(Icons.image_outlined, size: 64.adaptSize),
                  ),
                ),
              );

          Widget infoSection() => Padding(
                padding: EdgeInsets.all(context.responsive.horizontalPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            product.name,
                            style: context.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.favorite_border),
                          onPressed: () {
                            ref
                                .read(wishlistProvider.notifier)
                                .toggleWishlist(product.id);
                            context.showSnackBar('Added to wishlist');
                          },
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        Icon(Icons.star, size: 20.adaptSize, color: Colors.amber.shade700),
                        SizedBox(width: 4.w),
                        Text(
                          '${product.rating.toStringAsFixed(1)} (${product.reviewsCount} reviews)',
                          style: context.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      product.price.toCurrency,
                      style: context.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: context.colorScheme.primary,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Chip(
                      label: Text(
                        product.inStock ? 'In Stock' : 'Out of Stock',
                      ),
                      backgroundColor: product.inStock
                          ? Colors.green.shade50
                          : Colors.red.shade50,
                      side: BorderSide.none,
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      'Description',
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      product.description,
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    SizedBox(height: 24.h),
                  ],
                ),
              );

          if (isWide) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: imageSection()),
                Expanded(
                  child: SingleChildScrollView(child: infoSection()),
                ),
              ],
            );
          }

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [imageSection(), infoSection()],
            ),
          );
        },
      ),
      bottomNavigationBar: productAsync.value != null
          ? SafeArea(
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: FilledButton.icon(
                  onPressed: productAsync.value?.inStock == true
                      ? () {
                          ref
                              .read(cartProvider.notifier)
                              .addToCart(productId);
                          context.showSnackBar('Added to cart');
                        }
                      : null,
                  icon: const Icon(Icons.add_shopping_cart),
                  label: const Text('Add to Cart'),
                ),
              ),
            )
          : null,
    );
  }
}
