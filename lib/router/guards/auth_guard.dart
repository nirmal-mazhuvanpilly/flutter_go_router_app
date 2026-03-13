// router/guards/auth_guard.dart

import 'package:flutter_gorouter_app/notifiers/app_notifier.dart';
import 'package:flutter_gorouter_app/router/guards/route_guard.dart';

import '../../notifiers/auth_notifier.dart';
import '../../notifiers/user_notifier.dart';

class AuthGuard implements RouteGuard {
  final AppNotifier appNotifier;
  final AuthNotifier authNotifier;
  final UserNotifier userNotifier;

  const AuthGuard({
    required this.appNotifier,
    required this.authNotifier,
    required this.userNotifier,
  });

  static const _publicRoutes = ['/auth', '/splash', '/maintenance'];

  static bool isPublicRoute(String location) =>
      _publicRoutes.any((value) => location.startsWith(value));

  @override
  String? redirect(String location) {
    if (appNotifier.isLoading) return null;

    final loggedIn = authNotifier.isLoggedIn;
    final isPublic = isPublicRoute(location);

    if (!loggedIn && !isPublic) return '/auth/login';

    if (loggedIn && isPublic) {
      return userNotifier.onboardingDone ? '/home' : '/onboarding/step-1';
    }

    return null;
  }
}
