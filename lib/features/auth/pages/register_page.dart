// features/auth/pages/register_page.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../widgets/placeholder_page.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PlaceholderPage(
      title: 'Register',
      icon: Icons.person_add_outlined,
      actions: [
        TextButton(
          onPressed: () => context.go('/auth/login'),
          child: const Text('Login'),
        ),
      ],
    );
  }
}
