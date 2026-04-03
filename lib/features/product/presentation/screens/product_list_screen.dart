import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:production_ready_project/core/router/app_router.dart';
import 'package:production_ready_project/core/utils/responsive.dart';
import 'package:production_ready_project/features/product/presentation/providers/product_provider.dart';
import 'package:production_ready_project/features/product/presentation/widgets/product_card.dart';
import 'package:production_ready_project/shared/widgets/async_value_widget.dart';

class ProductListScreen extends ConsumerStatefulWidget {
  const ProductListScreen({super.key});

  @override
  ConsumerState<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends ConsumerState<ProductListScreen> {
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(productListProvider.notifier).loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final productsAsync = ref.watch(productListProvider);
    final categoriesAsync = ref.watch(categoriesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('ShopEase'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () => context.push(AppRoutes.cart),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(56.h),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          ref
                              .read(productListProvider.notifier)
                              .search(null);
                        },
                      )
                    : null,
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 8.h),
              ),
              onSubmitted: (value) {
                ref.read(productListProvider.notifier).search(value);
              },
              onChanged: (_) => setState(() {}),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          // Category chips
          AsyncValueWidget(
            value: categoriesAsync,
            loading: () => SizedBox(
              height: 56.h,
              child: Center(child: CircularProgressIndicator()),
            ),
            data: (categories) => SizedBox(
              height: 56.h,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                scrollDirection: Axis.horizontal,
                itemCount: categories.length + 1,
                separatorBuilder: (_, __) => SizedBox(width: 8.w),
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return FilterChip(
                      label: const Text('All'),
                      selected: true,
                      onSelected: (_) => ref
                          .read(productListProvider.notifier)
                          .filterByCategory(null),
                    );
                  }
                  final category = categories[index - 1];
                  return FilterChip(
                    label: Text(category.name),
                    selected: false,
                    onSelected: (_) => ref
                        .read(productListProvider.notifier)
                        .filterByCategory(category.id),
                  );
                },
              ),
            ),
          ),

          // Product grid
          Expanded(
            child: AsyncValueWidget(
              value: productsAsync,
              data: (products) {
                if (products.isEmpty) {
                  return const EmptyStateWidget(
                    message: 'No products found.',
                    icon: Icons.inventory_2_outlined,
                  );
                }
                final responsive = context.responsive;
                return RefreshIndicator(
                  onRefresh: () =>
                      ref.read(productListProvider.notifier).refresh(),
                  child: GridView.builder(
                    controller: _scrollController,
                    padding: EdgeInsets.all(responsive.horizontalPadding),
                    gridDelegate:
                        SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: responsive.gridCrossAxisCount,
                      childAspectRatio: responsive.productCardAspectRatio,
                      crossAxisSpacing: 12.w,
                      mainAxisSpacing: 12.h,
                    ),
                    itemCount: products.length,
                    itemBuilder: (context, index) =>
                        ProductCard(product: products[index]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
