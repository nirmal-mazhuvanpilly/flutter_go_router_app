// router/redirect_pipeline.dart

import 'package:flutter/foundation.dart';

import 'guards/route_guard.dart';

class RedirectPipeline {
  final List<RouteGuard> _guards;

  const RedirectPipeline({required List<RouteGuard> guards}) : _guards = guards;

  /// Runs all guards in order. Returns first non-null redirect or null.
  String? run(String location) {
    for (final guard in _guards) {
      final result = guard.redirect(location);
      debugPrint('[Pipeline] ${guard.runtimeType} → $result');
      if (result != null) {
        debugPrint('[Pipeline] REDIRECTING to $result');
        return result;
      }
    }
    debugPrint('[Pipeline] no redirect for $location');
    return null;
  }
}
