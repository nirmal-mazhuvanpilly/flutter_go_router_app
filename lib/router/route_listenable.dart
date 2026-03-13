// router/router_listenable.dart

import 'package:flutter/foundation.dart';

import '../notifiers/app_notifier.dart';
import '../notifiers/auth_notifier.dart';
import '../notifiers/feature_notifier.dart';
import '../notifiers/user_notifier.dart';

/// A single [ChangeNotifier] that listens to ALL app notifiers
/// and re-notifies GoRouter whenever any of them change.
///
/// Why not Listenable.merge()?
/// - Listenable.merge() returns a plain Listenable, not a ChangeNotifier.
/// - GoRouter's refreshListenable needs a Listenable, but if notifiers
///   are recreated or disposed, the merged reference goes stale silently.
/// - This class gives you full control: add/remove listeners safely,
///   dispose cleanly, and debug exactly which notifier triggered a refresh.
class RouterListenable extends ChangeNotifier {
  final AuthNotifier authNotifier;
  final AppNotifier appNotifier;
  final UserNotifier userNotifier;
  final FeatureNotifier featureNotifier;

  RouterListenable({
    required this.authNotifier,
    required this.appNotifier,
    required this.userNotifier,
    required this.featureNotifier,
  }) {
    // Each notifier forwards its change to GoRouter via this single notifier.
    authNotifier.addListener(_onAuthChanged);
    appNotifier.addListener(_onAppChanged);
    userNotifier.addListener(_onUserChanged);
    featureNotifier.addListener(_onFeatureChanged);
  }

  // ── Per-notifier callbacks (named so you can debug which one fired) ────────

  void _onAuthChanged() {
    debugPrint('[RouterListenable] authNotifier changed → refreshing router');
    notifyListeners();
  }

  void _onAppChanged() {
    debugPrint('[RouterListenable] appNotifier changed → refreshing router');
    notifyListeners();
  }

  void _onUserChanged() {
    debugPrint('[RouterListenable] userNotifier changed → refreshing router');
    notifyListeners();
  }

  void _onFeatureChanged() {
    debugPrint(
        '[RouterListenable] featureNotifier changed → refreshing router');
    notifyListeners();
  }

  // ── Must dispose cleanly to avoid memory leaks ────────────────────────────

  @override
  void dispose() {
    authNotifier.removeListener(_onAuthChanged);
    appNotifier.removeListener(_onAppChanged);
    userNotifier.removeListener(_onUserChanged);
    featureNotifier.removeListener(_onFeatureChanged);
    super.dispose();
  }
}
