// features/shop/pages/product_reviews_page.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProductReviewsPage extends StatelessWidget {
  final String productId;

  const ProductReviewsPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Reviews: $productId')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 5,
        itemBuilder: (_, i) => GestureDetector(
          onTap: () async {
            await showGeneralDialog(
              context: context,
              useRootNavigator: false,
              barrierDismissible: true,
              barrierLabel: "Dismiss",
              barrierColor: Colors.transparent,
              transitionDuration: const Duration(milliseconds: 300),
              pageBuilder: (context, animation, secondaryAnimation) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Material(
                      color: Colors.transparent,
                      child: Center(
                        child: Container(
                          width: 300,
                          height: 200,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: GestureDetector(
                            onTap: () {
                              context.pop();
                              context.goNamed('home');
                            },
                            child: const Center(
                                child: Text(
                              "Hello Dialog",
                              style: TextStyle(color: Colors.white),
                            )),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
              transitionBuilder:
                  (context, animation, secondaryAnimation, child) {
                return FadeTransition(
                  opacity: animation,
                  child: child,
                );
              },
            );
          },
          child: Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(child: Text('U${i + 1}')),
                      const SizedBox(width: 8),
                      Text('User ${i + 1}'),
                      const Spacer(),
                      Row(
                        children: List.generate(
                            5,
                            (s) => Icon(
                                  s < (4 - i % 2)
                                      ? Icons.star
                                      : Icons.star_border,
                                  size: 16,
                                  color: Colors.amber,
                                )),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text('Great product! Highly recommended.'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
