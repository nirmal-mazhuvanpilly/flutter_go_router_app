// notifiers/feature_notifier.dart

import 'package:flutter/foundation.dart';

class FeatureNotifier extends ChangeNotifier {
  bool _newFeatureEnabled = false;

  bool get newFeatureEnabled => _newFeatureEnabled;

  void toggleNewFeature() {
    _newFeatureEnabled = !_newFeatureEnabled;
    notifyListeners();
  }
}
