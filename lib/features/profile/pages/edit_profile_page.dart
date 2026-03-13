// features/profile/pages/edit_profile_page.dart

import 'package:flutter/material.dart';

import '../../../widgets/placeholder_page.dart';

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderPage(
      title: 'Edit Profile',
      icon: Icons.edit_outlined,
    );
  }
}
