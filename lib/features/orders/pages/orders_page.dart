// features/orders/pages/orders_page.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../router/route_paths.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final statuses = [
      'Delivered',
      'In Transit',
      'Processing',
      'Delivered',
      'Cancelled'
    ];
    final colors = [
      Colors.green,
      Colors.blue,
      Colors.orange,
      Colors.green,
      Colors.red
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('My Orders')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 5,
        itemBuilder: (_, i) => Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: InkWell(
            onTap: () =>
                context.push(RoutePaths.orderDetailPath('ORD-00${i + 1}')),
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('ORD-00${i + 1}',
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      Chip(
                        label: Text(statuses[i],
                            style: const TextStyle(fontSize: 12)),
                        backgroundColor: colors[i].withOpacity(0.15),
                        side: BorderSide(color: colors[i].withOpacity(0.5)),
                        padding: EdgeInsets.zero,
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text('${i + 2} items • \$${(i + 1) * 49}.99'),
                  const SizedBox(height: 4),
                  Text('Placed on Mar ${i + 1}, 2026',
                      style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
