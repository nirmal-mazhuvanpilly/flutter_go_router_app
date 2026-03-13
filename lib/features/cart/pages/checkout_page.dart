// features/cart/pages/checkout_page.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Shipping Address',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: const Icon(Icons.location_on_outlined),
                title: const Text('123 Main Street'),
                subtitle: const Text('New York, NY 10001'),
                trailing:
                    TextButton(onPressed: () {}, child: const Text('Change')),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Order Summary',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Card(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Column(
                  children: [
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [Text('3 items'), Text('\$149.97')]),
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [Text('Shipping'), Text('Free')]),
                    Divider(),
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Total',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          Text('\$149.97',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                        ]),
                  ],
                ),
              ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                context.go('/cart/checkout/payment');
              },
              child: const Text('Continue to Payment'),
            ),
          ],
        ),
      ),
    );
  }
}
