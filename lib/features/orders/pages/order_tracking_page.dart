// features/orders/pages/order_tracking_page.dart

import 'package:flutter/material.dart';

class OrderTrackingPage extends StatelessWidget {
  final String orderId;

  const OrderTrackingPage({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    final steps = [
      ('Order Placed', 'Mar 10, 2026', true),
      ('Processing', 'Mar 10, 2026', true),
      ('Shipped', 'Mar 11, 2026', true),
      ('Out for Delivery', 'Mar 12, 2026', false),
      ('Delivered', 'Expected Mar 13', false),
    ];

    return Scaffold(
      appBar: AppBar(title: Text('Track: $orderId')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Tracking Timeline',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 16),
            ...steps.map((step) {
              final (title, date, done) = step;
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      CircleAvatar(
                        radius: 14,
                        backgroundColor:
                            done ? Colors.green : Colors.grey.shade300,
                        child: Icon(
                          done ? Icons.check : Icons.circle,
                          size: 14,
                          color: done ? Colors.white : Colors.grey,
                        ),
                      ),
                      if (steps.last.$1 != title)
                        Container(
                            width: 2, height: 40, color: Colors.grey.shade300),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: done ? Colors.black : Colors.grey,
                              )),
                          Text(date,
                              style: const TextStyle(
                                  fontSize: 12, color: Colors.grey)),
                          const SizedBox(height: 28),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}
