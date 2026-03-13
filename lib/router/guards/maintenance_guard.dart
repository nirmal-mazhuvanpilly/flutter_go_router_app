// router/guards/maintenance_guard.dart

import '../../notifiers/app_notifier.dart';
import 'route_guard.dart';

class MaintenanceGuard implements RouteGuard {
  final AppNotifier appNotifier;

  const MaintenanceGuard({required this.appNotifier});

  @override
  String? redirect(String location) {
    if (!appNotifier.isMaintenance) return null;
    return location == '/maintenance' ? null : '/maintenance';
  }
}
