// notifiers/user_notifier.dart

import 'package:flutter/foundation.dart';

class UserNotifier extends ChangeNotifier {
  bool _onboardingDone = false;

  bool get onboardingDone => _onboardingDone;

  void completeOnboarding() {
    _onboardingDone = true;
    notifyListeners();
  }

  void resetOnboarding() {
    _onboardingDone = false;
    notifyListeners();
  }
}
