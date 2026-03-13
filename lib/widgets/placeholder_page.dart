// widgets/placeholder_page.dart

import 'package:flutter/material.dart';

/// Generic placeholder used by feature pages that haven't been fully built.
class PlaceholderPage extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget>? actions;
  final Widget? body;

  const PlaceholderPage({
    super.key,
    required this.title,
    this.icon = Icons.web_asset_rounded,
    this.actions,
    this.body,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: actions,
      ),
      body: body ??
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 64, color: color.withOpacity(0.5)),
                const SizedBox(height: 16),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  'This is the $title screen',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey,
                      ),
                ),
              ],
            ),
          ),
    );
  }
}
