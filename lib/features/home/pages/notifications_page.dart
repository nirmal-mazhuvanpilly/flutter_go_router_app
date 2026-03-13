// features/home/pages/notifications_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_gorouter_app/router/shell_visibility_notifier.dart';

import '../../../widgets/placeholder_page.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PlaceholderPage(
      title: 'Notifications',
      icon: Icons.notifications_outlined,
      actions: [
        IconButton(
            onPressed: () {
              ShellVisibilityNotifier.instance.isVisible
                  ? ShellVisibilityNotifier.instance.hide()
                  : ShellVisibilityNotifier.instance.show();
            },
            icon: const Icon(Icons.swap_calls))
      ],
      body: ListView.builder(
        itemCount: 100,
        itemBuilder: (_, i) => ListTile(
          leading: const CircleAvatar(child: Icon(Icons.info_outline)),
          title: Text('Notification ${i + 1}'),
          subtitle: const Text('Tap to view details'),
          trailing: const Text('2h ago', style: TextStyle(color: Colors.grey)),
        ),
      ),
    );
  }
}
