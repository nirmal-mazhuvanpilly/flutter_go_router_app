// features/profile/pages/profile_page.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../notifiers/auth_notifier.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthNotifier>();

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Avatar
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 48,
                  child: Text(
                    auth.userName.isNotEmpty ? auth.userName[0] : 'U',
                    style: const TextStyle(fontSize: 36),
                  ),
                ),
                const SizedBox(height: 12),
                Text(auth.userName,
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(fontWeight: FontWeight.bold)),
                Text(auth.userEmail,
                    style: const TextStyle(color: Colors.grey)),
                if (auth.isAdmin) const Chip(label: Text('Admin')),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Actions
          _ProfileTile(
            icon: Icons.edit_outlined,
            title: 'Edit Profile',
            onTap: () => context.go('/profile/edit'),
          ),
          _ProfileTile(
            icon: Icons.lock_outlined,
            title: 'Change Password',
            onTap: () => context.go('/profile/change-password'),
          ),
          _ProfileTile(
            icon: Icons.settings_outlined,
            title: 'Settings',
            onTap: () => context.go('/profile/settings'),
          ),
          _ProfileTile(
            icon: Icons.support_agent_outlined,
            title: 'Support',
            onTap: () => context.go('/profile/support'),
          ),
          const Divider(height: 32),
          _ProfileTile(
            icon: Icons.logout,
            title: 'Sign Out',
            color: Colors.red,
            onTap: () async {
              await context.read<AuthNotifier>().logout();
              // redirect handles navigation
            },
          ),
        ],
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? color;

  const _ProfileTile({
    required this.icon,
    required this.title,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title, style: TextStyle(color: color)),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
