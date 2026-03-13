// features/admin/pages/admin_user_detail_page.dart
import 'package:flutter/material.dart';

import '../../../widgets/placeholder_page.dart';

class AdminUserDetailPage extends StatelessWidget {
  final String userId;

  const AdminUserDetailPage({super.key, required this.userId});

  @override
  Widget build(BuildContext context) => PlaceholderPage(
        title: 'User: $userId',
        icon: Icons.person_outlined,
      );
}
