import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Selected index for [MainShellScreen] bottom navigation (0–4).
final mainShellTabIndexProvider =
    NotifierProvider<MainShellTabIndex, int>(MainShellTabIndex.new);

class MainShellTabIndex extends Notifier<int> {
  @override
  int build() => 0;

  void setTab(int index) {
    state = index;
  }
}
