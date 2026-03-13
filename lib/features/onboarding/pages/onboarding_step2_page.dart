// features/onboarding/pages/onboarding_step2_page.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'onboarding_step3_page.dart';

class OnboardingStep2Page extends StatelessWidget {
  const OnboardingStep2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      step: 2,
      icon: Icons.local_shipping_outlined,
      title: 'Fast Delivery',
      subtitle: 'Get your orders delivered right to your door.',
      onNext: () => context.go('/onboarding/step-3'),
    );
  }
}
