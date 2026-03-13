// features/shop/pages/category_page.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../router/route_paths.dart';

class CategoryPage extends StatelessWidget {
  final String categoryId;

  const CategoryPage({super.key, required this.categoryId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Category: $categoryId')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 8,
        itemBuilder: (_, i) => Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: const Icon(Icons.inventory_2_outlined),
            title: Text('$categoryId Item ${i + 1}'),
            subtitle: Text('\$${(i + 1) * 15}.99'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(
              RoutePaths.productPath('$categoryId-item-${i + 1}'),
            ),
          ),
        ),
      ),
    );
  }
}
