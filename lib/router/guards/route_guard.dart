// router/guards/route_guard.dart

abstract class RouteGuard {
  /// Returns a redirect path string if this guard triggers.
  /// Returns null if the guard passes and navigation should continue.
  String? redirect(String location);
}
