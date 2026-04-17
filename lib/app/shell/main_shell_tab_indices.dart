/// Bottom navigation order in [MainShellScreen] (matches [mainShellTabIndexProvider]).
abstract final class MainShellTab {
  MainShellTab._();

  static const int home = 0;
  static const int aidRequests = 1;
  static const int inventory = 2;
  static const int donations = 3;
  static const int profile = 4;

  static const int count = 5;
}
