// router/guards/loading_guard.dart

import '../../notifiers/app_notifier.dart';
import 'route_guard.dart';

class LoadingGuard implements RouteGuard {
  final AppNotifier appNotifier;

  const LoadingGuard({required this.appNotifier});

  @override
  String? redirect(String location) {
    if (appNotifier.isLoading) {
      return location == '/splash' ? null : '/splash';
    }
    // loading done, on splash → go to login
    if (location == '/splash') return '/auth/login';
    return null;
  }
}
