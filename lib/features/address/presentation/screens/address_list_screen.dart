import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:production_ready_project/core/router/app_router.dart';
import 'package:production_ready_project/core/utils/extensions.dart';
import 'package:production_ready_project/core/utils/responsive.dart';
import 'package:production_ready_project/features/address/presentation/providers/address_provider.dart';
import 'package:production_ready_project/shared/widgets/async_value_widget.dart';

class AddressListScreen extends ConsumerWidget {
  const AddressListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final addressesAsync = ref.watch(addressListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('My Addresses')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(AppRoutes.addAddress),
        child: const Icon(Icons.add),
      ),
      body: AsyncValueWidget(
        value: addressesAsync,
        data: (addresses) {
          if (addresses.isEmpty) {
            return const EmptyStateWidget(
              message: 'No addresses saved',
              icon: Icons.location_off_outlined,
              actionLabel: 'Add Address',
            );
          }
          return ListView.separated(
            padding: EdgeInsets.all(16.w),
            itemCount: addresses.length,
            separatorBuilder: (_, __) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final address = addresses[index];
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.location_on_outlined),
                  title: Text(address.name),
                  subtitle: Text(
                    '${address.street}, ${address.city}, ${address.state} ${address.zipCode}',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (address.isDefault)
                        Padding(
                          padding: EdgeInsets.only(right: 8.w),
                          child: Chip(
                            label: const Text('Default'),
                            padding: EdgeInsets.zero,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                          ),
                        ),
                      IconButton(
                        icon: Icon(
                          Icons.delete_outline,
                          color: context.colorScheme.error,
                        ),
                        onPressed: () async {
                          final repo = ref.read(addressRepositoryProvider);
                          await repo.deleteAddress(address.id);
                          ref.invalidate(addressListProvider);
                        },
                      ),
                    ],
                  ),
                  onTap: () =>
                      context.push('/addresses/edit/${address.id}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
