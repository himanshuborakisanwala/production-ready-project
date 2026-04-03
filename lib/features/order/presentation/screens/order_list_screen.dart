import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:production_ready_project/core/utils/extensions.dart';
import 'package:production_ready_project/core/utils/responsive.dart';
import 'package:production_ready_project/features/order/presentation/providers/order_provider.dart';
import 'package:production_ready_project/shared/widgets/async_value_widget.dart';

class OrderListScreen extends ConsumerWidget {
  const OrderListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ordersAsync = ref.watch(orderListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('My Orders')),
      body: AsyncValueWidget(
        value: ordersAsync,
        data: (orders) {
          if (orders.isEmpty) {
            return const EmptyStateWidget(
              message: 'No orders yet',
              icon: Icons.receipt_long_outlined,
            );
          }
          return ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            itemCount: orders.length,
            separatorBuilder: (_, __) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final order = orders[index];
              return Card(
                child: InkWell(
                  onTap: () => context.push('/orders/${order.id}'),
                  borderRadius: BorderRadius.circular(12.w),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Order #${order.id}',
                              style: context.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            _StatusChip(status: order.status),
                          ],
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          '${order.items.length} item(s)',
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: context.colorScheme.outline,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          order.totalAmount.toCurrency,
                          style: context.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: context.colorScheme.primary,
                          ),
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

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final (color, icon) = switch (status) {
      'delivered' => (Colors.green, Icons.check_circle),
      'shipped' => (Colors.blue, Icons.local_shipping),
      'processing' => (Colors.orange, Icons.hourglass_bottom),
      'cancelled' => (Colors.red, Icons.cancel),
      _ => (Colors.grey, Icons.info),
    };

    return Chip(
      avatar: Icon(icon, size: 16.adaptSize, color: color),
      label: Text(
        status.capitalize,
        style: TextStyle(color: color, fontSize: 12.sp),
      ),
      side: BorderSide(color: color.withValues(alpha: 0.3)),
      backgroundColor: color.withValues(alpha: 0.05),
      padding: EdgeInsets.zero,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }
}
