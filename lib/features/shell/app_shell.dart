// features/shell/app_shell.dart

import 'package:flutter/material.dart';
import 'package:flutter_gorouter_app/router/shell_visibility_notifier.dart';
import 'package:go_router/go_router.dart';

class AppShell extends StatelessWidget {
  final StatefulNavigationShell shell;

  const AppShell({super.key, required this.shell});

  static const _tabs = [
    _TabItem(
        icon: Icons.home_outlined,
        activeIcon: Icons.home,
        label: 'Home',
        path: '/home'),
    _TabItem(
        icon: Icons.store_outlined,
        activeIcon: Icons.store,
        label: 'Shop',
        path: '/shop'),
    _TabItem(
        icon: Icons.receipt_long_outlined,
        activeIcon: Icons.receipt_long,
        label: 'Orders',
        path: '/orders'),
    _TabItem(
        icon: Icons.person_outline,
        activeIcon: Icons.person,
        label: 'Profile',
        path: '/profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: shell,
      bottomNavigationBar: StreamBuilder<bool>(
          stream: ShellVisibilityNotifier.instance.stream,
          initialData: ShellVisibilityNotifier.instance.isVisible,
          builder: (context, snapshot) {
            final isVisible = snapshot.data ?? true;
            if (!isVisible) return const SizedBox();
            return NavigationBar(
              selectedIndex: shell.currentIndex,
              onDestinationSelected: (index) => shell.goBranch(
                index,
                initialLocation: index == shell.currentIndex,
              ),
              destinations: _tabs
                  .map((tab) => NavigationDestination(
                        icon: Icon(tab.icon),
                        selectedIcon: Icon(tab.activeIcon),
                        label: tab.label,
                      ))
                  .toList(),
            );
          }),
    );
  }
}

class _TabItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final String path;

  const _TabItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.path,
  });
}
