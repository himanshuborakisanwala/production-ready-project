import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:production_ready_project/core/router/app_router.dart';
import 'package:production_ready_project/core/theme/app_theme.dart';
import 'package:production_ready_project/core/utils/responsive.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: ShopEaseApp()));
}

class ShopEaseApp extends ConsumerWidget {
  const ShopEaseApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'ShopEase',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      routerConfig: router,
      builder: (context, child) {
        initScale(context);
        return child ?? const SizedBox.shrink();
      },
    );
  }
}
