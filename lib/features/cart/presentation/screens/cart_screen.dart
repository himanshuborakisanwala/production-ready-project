import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:production_ready_project/core/router/app_router.dart';
import 'package:production_ready_project/core/utils/extensions.dart';
import 'package:production_ready_project/core/utils/responsive.dart';
import 'package:production_ready_project/features/cart/presentation/providers/cart_provider.dart';
import 'package:production_ready_project/shared/widgets/async_value_widget.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartAsync = ref.watch(cartProvider);
    final cartTotal = ref.watch(cartTotalProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: AsyncValueWidget(
        value: cartAsync,
        data: (items) {
          if (items.isEmpty) {
            return const EmptyStateWidget(
              message: 'Your cart is empty',
              icon: Icons.shopping_cart_outlined,
            );
          }
          return ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            itemCount: items.length,
            separatorBuilder: (_, __) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final item = items[index];
              return Card(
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
                            color: context.colorScheme.surfaceContainerHighest,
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
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove_circle_outline),
                                iconSize: 20.adaptSize,
                                onPressed: () => ref
                                    .read(cartProvider.notifier)
                                    .updateQuantity(
                                        item.id, item.quantity - 1),
                              ),
                              Text(
                                '${item.quantity}',
                                style: context.textTheme.titleSmall,
                              ),
                              IconButton(
                                icon: const Icon(Icons.add_circle_outline),
                                iconSize: 20.adaptSize,
                                onPressed: () => ref
                                    .read(cartProvider.notifier)
                                    .updateQuantity(
                                        item.id, item.quantity + 1),
                              ),
                            ],
                          ),
                          IconButton(
                            icon: Icon(
                              Icons.delete_outline,
                              color: context.colorScheme.error,
                            ),
                            iconSize: 20.adaptSize,
                            onPressed: () => ref
                                .read(cartProvider.notifier)
                                .removeFromCart(item.id),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: cartAsync.value?.isNotEmpty == true
          ? SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Total',
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: context.colorScheme.outline,
                            ),
                          ),
                          Text(
                            cartTotal.toCurrency,
                            style: context.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    FilledButton(
                      onPressed: () => context.push(AppRoutes.checkout),
                      child: const Text('Checkout'),
                    ),
                  ],
                ),
              ),
            )
          : null,
    );
  }
}
