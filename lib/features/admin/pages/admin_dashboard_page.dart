// features/admin/pages/admin_dashboard_page.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        backgroundColor: Theme.of(context).colorScheme.errorContainer,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Stats row
          const Row(
            children: [
              _StatCard(label: 'Users', value: '1,248', icon: Icons.group),
              SizedBox(width: 8),
              _StatCard(
                  label: 'Orders', value: '342', icon: Icons.receipt_long),
            ],
          ),
          const SizedBox(height: 8),
          const Row(
            children: [
              _StatCard(
                  label: 'Products', value: '89', icon: Icons.inventory_2),
              SizedBox(width: 8),
              _StatCard(
                  label: 'Revenue', value: '\$14k', icon: Icons.attach_money),
            ],
          ),
          const SizedBox(height: 16),

          // Nav tiles
          const Text('Manage', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...[
            ('Users', Icons.group_outlined, '/admin/users'),
            ('Products', Icons.inventory_2_outlined, '/admin/products'),
            ('Orders', Icons.receipt_long_outlined, '/admin/orders'),
            ('Reports', Icons.bar_chart_outlined, '/admin/reports'),
          ].map((item) {
            final (title, icon, path) = item;
            return ListTile(
              leading: Icon(icon),
              title: Text(title),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push(path),
            );
          }),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(icon, color: Theme.of(context).colorScheme.primary),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(value,
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold)),
                  Text(label,
                      style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
