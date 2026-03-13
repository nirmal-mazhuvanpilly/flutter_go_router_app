// features/profile/pages/change_password_page.dart

import 'package:flutter/material.dart';

import '../../../widgets/placeholder_page.dart';

class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderPage(
      title: 'Change Password',
      icon: Icons.lock_outlined,
    );
  }
}
