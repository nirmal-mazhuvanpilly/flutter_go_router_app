// notifiers/app_notifier.dart

import 'package:flutter/foundation.dart';

class AppNotifier extends ChangeNotifier {
  bool _isLoading = true;
  bool _isMaintenance = false;

  bool get isLoading => _isLoading;

  bool get isMaintenance => _isMaintenance;

  Future<void> initialize() async {
    await Future.delayed(const Duration(seconds: 2));
    _isLoading = false;
    notifyListeners();
  }

  void toggleMaintenance() {
    _isMaintenance = !_isMaintenance;
    notifyListeners();
  }
}
