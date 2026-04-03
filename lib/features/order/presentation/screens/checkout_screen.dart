import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:production_ready_project/core/router/app_router.dart';
import 'package:production_ready_project/core/utils/extensions.dart';
import 'package:production_ready_project/core/utils/responsive.dart';
import 'package:production_ready_project/features/address/presentation/providers/address_provider.dart';
import 'package:production_ready_project/features/cart/presentation/providers/cart_provider.dart';
import 'package:production_ready_project/features/order/presentation/providers/order_provider.dart';
import 'package:production_ready_project/shared/widgets/async_value_widget.dart';

class CheckoutScreen extends ConsumerStatefulWidget {
  const CheckoutScreen({super.key});

  @override
  ConsumerState<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends ConsumerState<CheckoutScreen> {
  String? _selectedAddressId;

  @override
  Widget build(BuildContext context) {
    final cartAsync = ref.watch(cartProvider);
    final cartTotal = ref.watch(cartTotalProvider);
    final addressesAsync = ref.watch(addressListProvider);
    final placeOrderState = ref.watch(placeOrderProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Delivery Address',
              style: context.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.h),
            AsyncValueWidget(
              value: addressesAsync,
              data: (addresses) {
                if (addresses.isEmpty) {
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.add_location),
                      title: const Text('Add an address'),
                      onTap: () => context.push(AppRoutes.addAddress),
                    ),
                  );
                }
                _selectedAddressId ??= addresses
                    .firstWhere(
                      (a) => a.isDefault,
                      orElse: () => addresses.first,
                    )
                    .id;
                return Column(
                  children: addresses.map((address) {
                    return RadioListTile<String>(
                      value: address.id,
                      groupValue: _selectedAddressId,
                      onChanged: (v) => setState(() => _selectedAddressId = v),
                      title: Text(address.name),
                      subtitle: Text(
                        '${address.street}, ${address.city}, ${address.state} ${address.zipCode}',
                      ),
                      secondary: address.isDefault
                          ? const Chip(label: Text('Default'))
                          : null,
                    );
                  }).toList(),
                );
              },
            ),
            SizedBox(height: 24.h),
            Text(
              'Order Summary',
              style: context.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.h),
            AsyncValueWidget(
              value: cartAsync,
              data: (items) => Column(
                children: items
                    .map(
                      (item) => ListTile(
                        dense: true,
                        title: Text(item.product.name),
                        subtitle: Text('Qty: ${item.quantity}'),
                        trailing: Text(
                          (item.product.price * item.quantity).toCurrency,
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            Divider(height: 32.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total',
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  cartTotal.toCurrency,
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: context.colorScheme.primary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: FilledButton(
            onPressed: placeOrderState.isLoading || _selectedAddressId == null
                ? null
                : () async {
                    final success = await ref
                        .read(placeOrderProvider.notifier)
                        .placeOrder(_selectedAddressId!);
                    if (success && context.mounted) {
                      context.showSnackBar('Order placed successfully!');
                      context.go(AppRoutes.orders);
                    }
                  },
            child: placeOrderState.isLoading
                ? SizedBox(
                    height: 20.adaptSize,
                    width: 20.adaptSize,
                    child: CircularProgressIndicator(strokeWidth: 2.w),
                  )
                : const Text('Place Order'),
          ),
        ),
      ),
    );
  }
}
