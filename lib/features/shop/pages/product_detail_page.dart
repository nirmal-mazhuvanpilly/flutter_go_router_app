// features/shop/pages/product_detail_page.dart

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../router/route_paths.dart';

class ProductDetailPage extends StatelessWidget {
  final String productId;

  const ProductDetailPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Product: $productId'),
        actions: [
          IconButton(
            icon: const Icon(Icons.star_outline),
            onPressed: () => (kIsWeb)
                ? context.go(
                    RoutePaths.productReviewsPath(productId),
                  )
                : context.push(
                    RoutePaths.productReviewsPath(productId),
                  ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.inventory_2_outlined,
                size: 80,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Product $productId',
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('\$49.99',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            const Text(
                'This is a sample product description. Tap reviews to see what others think.'),
            const Spacer(),
            OutlinedButton.icon(
              onPressed: () => (kIsWeb)
                  ? context.go(RoutePaths.productReviewsPath(productId))
                  : context.push(RoutePaths.productReviewsPath(productId)),
              icon: const Icon(Icons.rate_review_outlined),
              label: const Text('View Reviews'),
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: () =>
                  (kIsWeb) ? context.go('/cart') : context.push('/cart'),
              icon: const Icon(Icons.add_shopping_cart),
              label: const Text('Add to Cart'),
            ),
          ],
        ),
      ),
    );
  }
}
