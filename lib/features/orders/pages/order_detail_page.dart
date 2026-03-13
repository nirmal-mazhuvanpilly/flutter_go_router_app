// features/orders/pages/order_detail_page.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../router/route_paths.dart';

class OrderDetailPage extends StatelessWidget {
  final String orderId;

  const OrderDetailPage({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(orderId)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Order Status',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.green, size: 20),
                      SizedBox(width: 8),
                      Text('In Transit'),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: () => context.push(
                      RoutePaths.orderTrackingPath(orderId),
                    ),
                    icon: const Icon(Icons.location_on),
                    label: const Text('Track Order'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text('Items', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...List.generate(
            2,
            (i) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading:
                    const CircleAvatar(child: Icon(Icons.inventory_2_outlined)),
                title: Text('Product ${i + 1}'),
                subtitle: Text('Qty: ${i + 1} • \$${(i + 1) * 29}.99'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
