import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:production_ready_project/core/router/app_router.dart';
import 'package:production_ready_project/core/utils/extensions.dart';
import 'package:production_ready_project/core/utils/responsive.dart';
import 'package:production_ready_project/features/auth/presentation/providers/auth_provider.dart';
import 'package:production_ready_project/features/profile/presentation/providers/profile_provider.dart';
import 'package:production_ready_project/shared/widgets/async_value_widget.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(profileProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: AsyncValueWidget(
        value: profileAsync,
        data: (user) => ListView(
          padding: EdgeInsets.all(16.w),
          children: [
            CircleAvatar(
              radius: 48.adaptSize,
              backgroundColor: context.colorScheme.primaryContainer,
              child: Text(
                user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
                style: context.textTheme.headlineLarge?.copyWith(
                  color: context.colorScheme.onPrimaryContainer,
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              user.name,
              style: context.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            Text(
              user.email,
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.outline,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 32.h),
            _ProfileTile(
              icon: Icons.edit,
              title: 'Edit Profile',
              onTap: () => context.push(AppRoutes.editProfile),
            ),
            _ProfileTile(
              icon: Icons.location_on_outlined,
              title: 'My Addresses',
              onTap: () => context.push(AppRoutes.addresses),
            ),
            _ProfileTile(
              icon: Icons.receipt_long_outlined,
              title: 'Order History',
              onTap: () => context.go(AppRoutes.orders),
            ),
            SizedBox(height: 16.h),
            _ProfileTile(
              icon: Icons.logout,
              title: 'Sign Out',
              isDestructive: true,
              onTap: () {
                ref.read(authProvider.notifier).logout();
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  const _ProfileTile({
    required this.icon,
    required this.title,
    required this.onTap,
    this.isDestructive = false,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final color =
        isDestructive ? context.colorScheme.error : context.colorScheme.onSurface;
    return Card(
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title, style: TextStyle(color: color)),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
