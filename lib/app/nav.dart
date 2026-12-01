import 'package:flutter/widgets.dart';

import 'routes.dart';

final navigatorKey = GlobalKey<NavigatorState>();

/// Tracks the live route stack so navigation can avoid duplicate pushes and
/// jump back to a screen already in the stack.
class RouteTracker extends NavigatorObserver {
  final List<Route<dynamic>> _stack = [];

  String? get currentName => _stack.isEmpty ? null : _stack.last.settings.name;
  Object? get currentArgs => _stack.isEmpty ? null : _stack.last.settings.arguments;
  bool contains(String name) => _stack.any((r) => r.settings.name == name);

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    // A route with nothing beneath it starts a fresh navigator.
    if (previousRoute == null) _stack.clear();
    if (route is PageRoute) _stack.add(route);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) => _stack.remove(route);

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) => _stack.remove(route);

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    final i = oldRoute == null ? -1 : _stack.indexOf(oldRoute);
    if (newRoute is! PageRoute) {
      if (i >= 0) _stack.removeAt(i);
      return;
    }
    if (i >= 0) {
      _stack[i] = newRoute;
    } else {
      _stack.add(newRoute);
    }
  }
}

final routeTracker = RouteTracker();

/// The prototype's navigation verbs, backed by the root [Navigator].
abstract final class Nav {
  static NavigatorState get _nav => navigatorKey.currentState!;

  /// Push a screen (no-op when it is already on top with the same arguments).
  static Future<T?> go<T>(String name, [Object? args]) {
    if (routeTracker.currentName == name && routeTracker.currentArgs == args) return Future.value();
    return _nav.pushNamed<T>(name, arguments: args);
  }

  /// Replace the whole stack — used by the tab bar and flow exits.
  static void jump(String name, [Object? args]) => _nav.pushNamedAndRemoveUntil(name, (_) => false, arguments: args);

  static void back() => _nav.maybePop();

  static void replace(String name, [Object? args]) => _nav.pushReplacementNamed(name, arguments: args);

  /// Pop back to [name] if it is in the stack; otherwise push it.
  static void backTo(String name, [Object? args]) {
    if (routeTracker.contains(name)) {
      _nav.popUntil(ModalRoute.withName(name));
    } else {
      go(name, args);
    }
  }

  /// Home at the root with [name] on top, so Back lands on Home.
  static void homeThen(String name, [Object? args]) {
    _nav.pushNamedAndRemoveUntil(Routes.home, (_) => false);
    _nav.pushNamed(name, arguments: args);
  }

  /// Rebuild the stack from a list of screens (first is the root).
  static void rebuild(List<(String, Object?)> screens) {
    _nav.pushNamedAndRemoveUntil(screens.first.$1, (_) => false, arguments: screens.first.$2);
    for (final s in screens.skip(1)) {
      _nav.pushNamed(s.$1, arguments: s.$2);
    }
  }
}
