// features/onboarding/pages/onboarding_step1_page.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'onboarding_step3_page.dart';

class OnboardingStep1Page extends StatelessWidget {
  const OnboardingStep1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      step: 1,
      icon: Icons.explore_outlined,
      title: 'Discover Products',
      subtitle: 'Browse thousands of items curated just for you.',
      onNext: () => context.go('/onboarding/step-2'),
    );
  }
}
