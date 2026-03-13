// features/shop/pages/shop_page.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../router/route_paths.dart';

class ShopPage extends StatelessWidget {
  const ShopPage({super.key});

  static const _categories = [
    ('Electronics', Icons.devices, 'cat-1'),
    ('Clothing', Icons.checkroom, 'cat-2'),
    ('Books', Icons.menu_book, 'cat-3'),
    ('Sports', Icons.sports_basketball, 'cat-4'),
    ('Home', Icons.home, 'cat-5'),
    ('Beauty', Icons.face, 'cat-6'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shop')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Categories', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 1,
            ),
            itemCount: _categories.length,
            itemBuilder: (_, i) {
              final (name, icon, id) = _categories[i];
              return InkWell(
                onTap: () => context.push(RoutePaths.categoryPath(id)),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(icon, color: Theme.of(context).colorScheme.primary),
                      const SizedBox(height: 4),
                      Text(name,
                          style: Theme.of(context).textTheme.labelSmall,
                          textAlign: TextAlign.center),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 16),
          Text('Featured Products',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          ...List.generate(
            25,
            (i) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor:
                      Theme.of(context).colorScheme.secondaryContainer,
                  child: Text('P${i + 1}'),
                ),
                title: Text('Product ${i + 1}'),
                subtitle: Text('\$${(i + 1) * 19}.99'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () =>
                    context.push(RoutePaths.productPath('product-${i + 1}')),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
