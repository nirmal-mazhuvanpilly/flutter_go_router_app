// router/guards/onboarding_guard.dart

import '../../notifiers/auth_notifier.dart';
import '../../notifiers/user_notifier.dart';
import 'route_guard.dart';

class OnboardingGuard implements RouteGuard {
  final AuthNotifier authNotifier;
  final UserNotifier userNotifier;

  const OnboardingGuard({
    required this.authNotifier,
    required this.userNotifier,
  });

  @override
  String? redirect(String location) {
    if (!authNotifier.isLoggedIn) return null;

    if (!userNotifier.onboardingDone && !location.startsWith('/onboarding')) {
      return '/onboarding/step-1';
    }

    // onboarding done but still on onboarding route → go home
    if (userNotifier.onboardingDone && location.startsWith('/onboarding')) {
      return '/home';
    }

    return null;
  }
}
