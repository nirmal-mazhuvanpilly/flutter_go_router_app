// features/admin/pages/admin_users_page.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../router/route_paths.dart';

class AdminUsersPage extends StatelessWidget {
  const AdminUsersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Manage Users')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 8,
        itemBuilder: (_, i) => Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: CircleAvatar(child: Text('U${i + 1}')),
            title: Text('User ${i + 1}'),
            subtitle: Text('user${i + 1}@example.com'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(
              RoutePaths.adminUserPath('user-${i + 1}'),
            ),
          ),
        ),
      ),
    );
  }
}
