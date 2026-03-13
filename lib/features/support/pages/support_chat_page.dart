// features/support/pages/support_chat_page.dart
import 'package:flutter/material.dart';

import '../../../widgets/placeholder_page.dart';

class SupportChatPage extends StatelessWidget {
  const SupportChatPage({super.key});

  @override
  Widget build(BuildContext context) =>
      const PlaceholderPage(title: 'Live Chat', icon: Icons.chat_outlined);
}
