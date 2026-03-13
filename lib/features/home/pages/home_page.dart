// features/home/pages/home_page.dart

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../notifiers/auth_notifier.dart';
import '../../../router/route_paths.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthNotifier>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => context.go(RoutePaths.search),
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () => context.go(RoutePaths.notifications),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Welcome
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    child:
                        Text(auth.userName.isNotEmpty ? auth.userName[0] : 'U'),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Welcome back,',
                            style: Theme.of(context).textTheme.bodySmall),
                        Text(
                          auth.userName,
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        if (auth.isAdmin)
                          Chip(
                            label: const Text('Admin'),
                            backgroundColor:
                                Theme.of(context).colorScheme.errorContainer,
                            padding: EdgeInsets.zero,
                            visualDensity: VisualDensity.compact,
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Quick actions
          Text('Quick Actions', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 2.5,
            children: [
              _QuickAction(
                icon: Icons.store,
                label: 'Shop',
                onTap: () => context.go('/shop'),
              ),
              _QuickAction(
                icon: Icons.receipt_long,
                label: 'My Orders',
                onTap: () => context.go('/orders'),
              ),
              _QuickAction(
                icon: Icons.shopping_cart,
                label: 'Cart',
                onTap: () =>
                    (kIsWeb) ? context.go('/cart') : context.push('/cart'),
              ),
              _QuickAction(
                icon: Icons.settings,
                label: 'Settings',
                onTap: () => context.goNamed('settings'),
              ),
              if (auth.isAdmin)
                _QuickAction(
                  icon: Icons.admin_panel_settings,
                  label: 'Admin Panel',
                  onTap: () => context.push('/admin'),
                ),
              _QuickAction(
                icon: Icons.support_agent,
                label: 'Support',
                onTap: () => context.goNamed('support'),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Featured products
          Text('Featured Products',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          ...List.generate(
            3,
            (i) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor:
                      Theme.of(context).colorScheme.primaryContainer,
                  child: Icon(Icons.inventory_2_outlined,
                      color: Theme.of(context).colorScheme.primary),
                ),
                title: Text('Product ${i + 1}'),
                subtitle: Text('\$${(i + 1) * 29}.99'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => (kIsWeb)
                    ? context.go(
                        RoutePaths.productPath('product-${i + 1}'),
                      )
                    : context.push(
                        RoutePaths.productPath('product-${i + 1}'),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            Icon(icon, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 8),
            Expanded(child: Text(label, overflow: TextOverflow.ellipsis)),
          ],
        ),
      ),
    );
  }
}
