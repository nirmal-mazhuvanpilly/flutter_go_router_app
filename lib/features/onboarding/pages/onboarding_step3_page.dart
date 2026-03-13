// features/onboarding/pages/onboarding_step3_page.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../notifiers/user_notifier.dart';

class OnboardingStep3Page extends StatelessWidget {
  const OnboardingStep3Page({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      step: 3,
      icon: Icons.verified_outlined,
      title: 'You\'re All Set!',
      subtitle: 'Start shopping and enjoy the experience.',
      onNext: () {
        context.read<UserNotifier>().completeOnboarding();
        // GoRouter redirect handles navigation to /home automatically
      },
      nextLabel: 'Get Started',
    );
  }
}

// Shared scaffold used by all onboarding steps
class OnboardingScaffold extends StatelessWidget {
  final int step;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onNext;
  final String nextLabel;

  const OnboardingScaffold({
    super.key,
    required this.step,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onNext,
    this.nextLabel = 'Next',
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Step indicator
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (i) {
                  final active = i + 1 == step;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: active ? 32 : 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: active ? color : color.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(5),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 64),
              Icon(icon, size: 100, color: color),
              const SizedBox(height: 32),
              Text(
                title,
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                subtitle,
                style: Theme.of(context)
                    .textTheme
                    .bodyLarge
                    ?.copyWith(color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: onNext,
                child: Text(nextLabel),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
