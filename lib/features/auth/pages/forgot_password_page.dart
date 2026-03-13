// features/auth/pages/forgot_password_page.dart

import 'package:flutter/material.dart';

import '../../../widgets/placeholder_page.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderPage(
      title: 'Forgot Password',
      icon: Icons.lock_reset_outlined,
    );
  }
}
