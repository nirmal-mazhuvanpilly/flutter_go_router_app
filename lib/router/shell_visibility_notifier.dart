import 'dart:async';

class ShellVisibilityNotifier {
  // Singleton
  static final ShellVisibilityNotifier instance = ShellVisibilityNotifier._();

  ShellVisibilityNotifier._();

  final _controller = StreamController<bool>.broadcast();

  Stream<bool> get stream => _controller.stream;

  bool _isVisible = true;

  bool get isVisible => _isVisible;

  void show() {
    if (!_isVisible) {
      _isVisible = true;
      _controller.add(_isVisible);
    }
  }

  void hide() {
    if (_isVisible) {
      _isVisible = false;
      _controller.add(_isVisible);
    }
  }

  void toggle() {
    _isVisible = !_isVisible;
    _controller.add(_isVisible);
  }

  void dispose() => _controller.close();
}
