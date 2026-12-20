import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../router/app_router.dart';
import 'offline_banner.dart';

class _ShellDestination {
  const _ShellDestination({
    required this.pathPrefix,
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.onSelect,
  });

  final String pathPrefix;
  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final void Function(BuildContext context) onSelect;
}

/// Bottom navigation shell with Dashboard, Members, Fees, and More tabs.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.child});

  final Widget child;

  static final List<_ShellDestination> _destinations = [
    _ShellDestination(
      pathPrefix: '/dashboard',
      label: 'Dashboard',
      icon: Icons.dashboard_outlined,
      selectedIcon: Icons.dashboard,
      onSelect: (ctx) => const DashboardRoute().go(ctx),
    ),
    _ShellDestination(
      pathPrefix: '/members',
      label: 'Members',
      icon: Icons.groups_outlined,
      selectedIcon: Icons.groups,
      onSelect: (ctx) => const MembersRoute().go(ctx),
    ),
    _ShellDestination(
      pathPrefix: '/payments',
      label: 'Fees',
      icon: Icons.payments_outlined,
      selectedIcon: Icons.payments,
      onSelect: (ctx) => const PaymentsRoute().go(ctx),
    ),
    _ShellDestination(
      pathPrefix: '/more',
      label: 'More',
      icon: Icons.menu_outlined,
      selectedIcon: Icons.menu,
      onSelect: (ctx) => const MoreRoute().go(ctx),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final currentPath = GoRouterState.of(context).uri.path;
    final matchedIndex = _destinations.indexWhere(
      (d) => currentPath.startsWith(d.pathPrefix),
    );
    final selectedIndex = matchedIndex >= 0 ? matchedIndex : 0;

    return Scaffold(
      body: Column(
        children: [
          const OfflineBanner(),
          Expanded(child: child),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) => _destinations[index].onSelect(context),
        destinations: [
          for (final dest in _destinations)
            NavigationDestination(
              icon: Icon(dest.icon),
              selectedIcon: Icon(dest.selectedIcon),
              label: dest.label,
            ),
        ],
      ),
    );
  }
}
