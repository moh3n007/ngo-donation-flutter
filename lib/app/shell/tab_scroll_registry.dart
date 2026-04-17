import 'package:flutter/widgets.dart';

import 'main_shell_tab_indices.dart';

/// Per-tab callbacks so the shell can scroll a tab’s root list to the top when
/// the tab is selected or a nested route in that tab is popped.
final class TabScrollRegistry {
  TabScrollRegistry._();

  static final List<void Function()?> _scrollToTop =
      List<void Function()?>.filled(MainShellTab.count, null);

  static void register(int tabIndex, void Function() onScrollToTop) {
    assert(tabIndex >= 0 && tabIndex < MainShellTab.count);
    _scrollToTop[tabIndex] = onScrollToTop;
  }

  static void unregister(int tabIndex) {
    assert(tabIndex >= 0 && tabIndex < MainShellTab.count);
    _scrollToTop[tabIndex] = null;
  }

  static void scrollTabToTop(int tabIndex) {
    assert(tabIndex >= 0 && tabIndex < MainShellTab.count);
    _scrollToTop[tabIndex]?.call();
  }
}

/// Calls [TabScrollRegistry.scrollTabToTop] when a route is popped (e.g. detail → list).
final class TabRoutePopScrollObserver extends NavigatorObserver {
  TabRoutePopScrollObserver(this.tabIndex);

  final int tabIndex;

  @override
  void didPop(Route<Object?> route, Route<Object?>? previousRoute) {
    TabScrollRegistry.scrollTabToTop(tabIndex);
  }
}
