import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:production_ready_project/core/utils/extensions.dart';
import 'package:production_ready_project/core/utils/responsive.dart';
import 'package:production_ready_project/features/cart/presentation/providers/cart_provider.dart';
import 'package:production_ready_project/features/wishlist/presentation/providers/wishlist_provider.dart';
import 'package:production_ready_project/shared/widgets/async_value_widget.dart';

class WishlistScreen extends ConsumerWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wishlistAsync = ref.watch(wishlistProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Wishlist')),
      body: AsyncValueWidget(
        value: wishlistAsync,
        data: (items) {
          if (items.isEmpty) {
            return const EmptyStateWidget(
              message: 'Your wishlist is empty',
              icon: Icons.favorite_outline,
            );
          }
          return ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            itemCount: items.length,
            separatorBuilder: (_, __) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final item = items[index];
              return Card(
                child: InkWell(
                  onTap: () => context.push('/products/${item.product.id}'),
                  borderRadius: BorderRadius.circular(12.w),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8.w),
                          child: Image.network(
                            item.product.imageUrl,
                            width: 80.adaptSize,
                            height: 80.adaptSize,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              width: 80.adaptSize,
                              height: 80.adaptSize,
                              color:
                                  context.colorScheme.surfaceContainerHighest,
                              child: const Icon(Icons.image_outlined),
                            ),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.product.name,
                                style: context.textTheme.titleSmall,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                item.product.price.toCurrency,
                                style: context.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: context.colorScheme.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.add_shopping_cart),
                              onPressed: () {
                                ref
                                    .read(cartProvider.notifier)
                                    .addToCart(item.product.id);
                                context.showSnackBar('Added to cart');
                              },
                            ),
                            IconButton(
                              icon: Icon(
                                Icons.delete_outline,
                                color: context.colorScheme.error,
                              ),
                              onPressed: () => ref
                                  .read(wishlistProvider.notifier)
                                  .removeFromWishlist(item.product.id),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
