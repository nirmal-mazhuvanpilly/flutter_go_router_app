// router/guards/feature_flag_guard.dart

import '../../notifiers/auth_notifier.dart';
import 'route_guard.dart';

class FeatureFlagGuard implements RouteGuard {
  final AuthNotifier authNotifier;

  const FeatureFlagGuard({required this.authNotifier});

  @override
  String? redirect(String location) {
    // Admin routes require admin role
    if (location.startsWith('/admin') && !authNotifier.isAdmin) {
      return '/home';
    }
    return null;
  }
}
