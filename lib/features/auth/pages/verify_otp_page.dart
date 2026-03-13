// features/auth/pages/verify_otp_page.dart

import 'package:flutter/material.dart';

import '../../../widgets/placeholder_page.dart';

class VerifyOtpPage extends StatelessWidget {
  final String phone;

  const VerifyOtpPage({super.key, required this.phone});

  @override
  Widget build(BuildContext context) {
    return PlaceholderPage(
      title: 'Verify OTP',
      icon: Icons.sms_outlined,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.sms_outlined, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text('OTP sent to $phone',
                style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      ),
    );
  }
}
