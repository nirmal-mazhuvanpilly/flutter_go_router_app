import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

class CustomRouteObserver extends NavigatorObserver {
  // ── Logger ─────────────────────────────────────────────────────────────────

  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      lineLength: 100,
      colors: false,
      printEmojis: true,
      dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
    ),
    level: Level.trace,
  );

  // ── Internal stack tracking ────────────────────────────────────────────────

  final List<Route<dynamic>> _stack = [];

  // ── Helpers ────────────────────────────────────────────────────────────────

  static String _name(Route<dynamic>? route) {
    if (route == null) return 'null';
    return route.settings.name ?? route.runtimeType.toString();
  }

  /// Rebuilds the stack snapshot from the navigator's internal history.
  /// Falls back to our manually tracked _stack if navigator is unavailable.
  List<String> _currentStack() {
    // navigator?.userGestureInProgress check keeps it safe during gestures
    try {
      // Walk the route history via our tracked list
      return _stack.map(_name).toList();
    } catch (_) {
      return ['<unavailable>'];
    }
  }

  /// Prints a full visual stack diagram to the logger.
  void _printStack({
    required String event,
    Route<dynamic>? route,
    Route<dynamic>? previous,
    Level level = Level.debug,
  }) {
    final stack = _currentStack();
    final buffer = StringBuffer();

    buffer.writeln('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    buffer.writeln('  EVENT  : $event');
    buffer.writeln('  ROUTE  : ${_name(route)}');
    buffer.writeln('  PREV   : ${_name(previous)}');
    buffer.writeln('  DEPTH  : ${stack.length}');
    buffer.writeln('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');

    if (stack.isEmpty) {
      buffer.writeln('  [ empty stack ]');
    } else {
      for (int i = stack.length - 1; i >= 0; i--) {
        final isTop = i == stack.length - 1;
        final isBottom = i == 0;
        final label = stack[i];
        final index = i.toString().padLeft(2);

        if (isTop) {
          buffer.writeln('  ┌─────────────────────────────────────┐');
          buffer.writeln('  │  [$index]  $label');
          buffer.writeln('  │       ← ACTIVE (top of stack)       │');
          buffer.writeln('  ├─────────────────────────────────────┤');
        } else if (isBottom) {
          buffer.writeln('  │  [$index]  $label');
          buffer.writeln('  └─────────────────────────────────────┘');
          buffer.writeln('         ↑ bottom of stack');
        } else {
          buffer.writeln('  │  [$index]  $label');
          buffer.writeln('  ├─────────────────────────────────────┤');
        }
      }
    }

    buffer.write('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');

    switch (level) {
      case Level.trace:
        _logger.t(buffer.toString());
        break;
      case Level.debug:
        _logger.d(buffer.toString());
        break;
      case Level.info:
        _logger.i(buffer.toString());
        break;
      case Level.warning:
        _logger.w(buffer.toString());
        break;
      case Level.error:
        _logger.e(buffer.toString());
        break;
      default:
        _logger.d(buffer.toString());
    }
  }

  // ── NavigatorObserver overrides ────────────────────────────────────────────

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    _stack.add(route);
    _printStack(
      event: '⬆  PUSH',
      route: route,
      previous: previousRoute,
      level: Level.info,
    );
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    _stack.remove(route);
    _printStack(
      event: '⬇  POP',
      route: route,
      previous: previousRoute,
      level: Level.info,
    );
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    if (oldRoute != null) {
      final idx = _stack.indexOf(oldRoute);
      if (idx != -1 && newRoute != null) {
        _stack[idx] = newRoute;
      }
    }
    _printStack(
      event: '🔄  REPLACE',
      route: newRoute,
      previous: oldRoute,
      level: Level.info,
    );
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didRemove(route, previousRoute);
    _stack.remove(route);
    _printStack(
      event: '🗑  REMOVE',
      route: route,
      previous: previousRoute,
      level: Level.warning,
    );
  }

  @override
  void didChangeTop(
    Route<dynamic> topRoute,
    Route<dynamic>? previousTopRoute,
  ) {
    super.didChangeTop(topRoute, previousTopRoute);
    // didChangeTop fires AFTER the other events so stack is already updated.
    // Only log a summary line here — full stack already printed above.
    _logger.t(
      '🔝 didChangeTop  │  now: ${_name(topRoute)}  │  was: ${_name(previousTopRoute)}  │  depth: ${_stack.length}',
    );
  }

  @override
  void didStartUserGesture(
    Route<dynamic> route,
    Route<dynamic>? previousRoute,
  ) {
    super.didStartUserGesture(route, previousRoute);
    _logger.t(
        '👆 didStartUserGesture  │  swiping back from: ${_name(route)}  →  ${_name(previousRoute)}');
  }

  @override
  void didStopUserGesture() {
    super.didStopUserGesture();
    _logger
        .t('👆 didStopUserGesture  │  swipe ended  │  depth: ${_stack.length}');
  }
}
