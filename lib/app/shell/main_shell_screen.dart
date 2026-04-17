import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../localization/l10n/app_localizations.dart';
import 'main_shell_tab_indices.dart';
import 'main_shell_tab_provider.dart';
import 'tab_scroll_registry.dart';
import 'tabs/aid_requests_tab_screen.dart';
import 'tabs/donations_tab_screen.dart';
import 'tabs/home_tab_screen.dart';
import 'tabs/inventory_tab_screen.dart';
import 'tabs/profile_tab_screen.dart';

/// Main donor app: bottom navigation with an independent stack per tab.
class MainShellScreen extends ConsumerStatefulWidget {
  const MainShellScreen({super.key});

  @override
  ConsumerState<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends ConsumerState<MainShellScreen> {
  final List<GlobalKey<NavigatorState>> _tabNavigatorKeys =
      List<GlobalKey<NavigatorState>>.generate(
        MainShellTab.count,
        (_) => GlobalKey(),
      );

  late final List<NavigatorObserver> _tabScrollObservers =
      List<NavigatorObserver>.generate(
        MainShellTab.count,
        TabRoutePopScrollObserver.new,
      );

  static const List<Widget> _tabRoots = [
    HomeTabScreen(),
    AidRequestsTabScreen(),
    InventoryTabScreen(),
    DonationsTabScreen(),
    ProfileTabScreen(),
  ];

  Future<void> _onWillPop() async {
    final index = ref.read(mainShellTabIndexProvider);
    final nav = _tabNavigatorKeys[index].currentState;
    if (nav != null && nav.canPop()) {
      nav.pop();
      return;
    }
    await SystemNavigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final index = ref.watch(mainShellTabIndexProvider);
    final scheme = Theme.of(context).colorScheme;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, dynamic result) async {
        if (didPop) {
          return;
        }
        await _onWillPop();
      },
      child: Scaffold(
        backgroundColor: scheme.surfaceContainer,
        body: IndexedStack(
          index: index,
          children: List<Widget>.generate(MainShellTab.count, (int i) {
            return Navigator(
              key: _tabNavigatorKeys[i],
              observers: <NavigatorObserver>[_tabScrollObservers[i]],
              onGenerateRoute: (RouteSettings settings) {
                return MaterialPageRoute<void>(
                  settings: settings,
                  builder: (BuildContext context) => _tabRoots[i],
                );
              },
            );
          }),
        ),
        bottomNavigationBar: NavigationBar(
          backgroundColor: scheme.surfaceContainer,
          selectedIndex: index,
          onDestinationSelected: (int i) {
            final previous = ref.read(mainShellTabIndexProvider);
            if (i != previous) {
              // Each tab has its own [Navigator]; without this, pushed routes
              // (e.g. create donation) stay on the stack when switching tabs.
              _tabNavigatorKeys[previous].currentState?.popUntil(
                (Route<dynamic> route) => route.isFirst,
              );
            }
            ref.read(mainShellTabIndexProvider.notifier).setTab(i);
          },
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              selectedIcon: const Icon(Icons.home),
              label: l10n.navHome,
            ),
            NavigationDestination(
              icon: const Icon(Icons.campaign_outlined),
              selectedIcon: const Icon(Icons.campaign),
              label: l10n.navAidRequests,
            ),
            NavigationDestination(
              icon: const Icon(Icons.inventory_2_outlined),
              selectedIcon: const Icon(Icons.inventory_2),
              label: l10n.navInventory,
            ),
            NavigationDestination(
              icon: const Icon(Icons.volunteer_activism_outlined),
              selectedIcon: const Icon(Icons.volunteer_activism),
              label: l10n.navDonations,
            ),
            NavigationDestination(
              icon: const Icon(Icons.person_outline),
              selectedIcon: const Icon(Icons.person),
              label: l10n.navProfile,
            ),
          ],
        ),
      ),
    );
  }
}
