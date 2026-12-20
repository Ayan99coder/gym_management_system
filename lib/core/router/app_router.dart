import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/presentation/auth_providers.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/splash_screen.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/members/presentation/member_detail_screen.dart';
import '../../features/members/presentation/member_form_screen.dart';
import '../../features/members/presentation/members_list_screen.dart';
import '../../features/payments/presentation/payments_screen.dart';
import '../../features/payments/presentation/remind_unpaid_screen.dart';
import '../../features/settings/presentation/more_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/staff/presentation/add_staff_screen.dart';
import '../../features/staff/presentation/staff_detail_screen.dart';
import '../../features/staff/presentation/staff_list_screen.dart';
import '../widgets/app_shell.dart';
import '../widgets/error_view.dart';

part 'app_router.g.dart';

/// Root navigator key for full-screen routes rendered above the bottom bar.
final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

/// Shell navigator key for tab routes inside [AppShell].
final GlobalKey<NavigatorState> shellNavigatorKey = GlobalKey<NavigatorState>();

@TypedGoRoute<SplashRoute>(path: '/splash')
class SplashRoute extends GoRouteData with $SplashRoute {
  const SplashRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SplashScreen();
}

@TypedGoRoute<LoginRoute>(path: '/login')
class LoginRoute extends GoRouteData with $LoginRoute {
  const LoginRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const LoginScreen();
}

@TypedShellRoute<AppShellRoute>(
  routes: <TypedRoute<RouteData>>[
    TypedGoRoute<DashboardRoute>(path: '/dashboard'),
    TypedGoRoute<MembersRoute>(
      path: '/members',
      routes: <TypedRoute<RouteData>>[
        TypedGoRoute<AddMemberRoute>(path: 'new'),
        TypedGoRoute<MemberDetailRoute>(
          path: ':memberId',
          routes: <TypedRoute<RouteData>>[
            TypedGoRoute<EditMemberRoute>(path: 'edit'),
          ],
        ),
      ],
    ),
    TypedGoRoute<PaymentsRoute>(
      path: '/payments',
      routes: <TypedRoute<RouteData>>[
        TypedGoRoute<RemindUnpaidRoute>(path: 'remind'),
      ],
    ),
    TypedGoRoute<MoreRoute>(
      path: '/more',
      routes: <TypedRoute<RouteData>>[
        TypedGoRoute<StaffRoute>(
          path: 'staff',
          routes: <TypedRoute<RouteData>>[
            TypedGoRoute<AddStaffRoute>(path: 'new'),
            TypedGoRoute<StaffDetailRoute>(path: ':uid'),
          ],
        ),
        TypedGoRoute<SettingsRoute>(path: 'settings'),
      ],
    ),
  ],
)
class AppShellRoute extends ShellRouteData {
  const AppShellRoute();

  static final GlobalKey<NavigatorState> $navigatorKey = shellNavigatorKey;

  @override
  Widget builder(BuildContext context, GoRouterState state, Widget navigator) {
    return AppShell(child: navigator);
  }
}

class DashboardRoute extends GoRouteData with $DashboardRoute {
  const DashboardRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const DashboardScreen();
}

class MembersRoute extends GoRouteData with $MembersRoute {
  const MembersRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const MembersListScreen();
}

class AddMemberRoute extends GoRouteData with $AddMemberRoute {
  const AddMemberRoute();

  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const MemberFormScreen();
}

class MemberDetailRoute extends GoRouteData with $MemberDetailRoute {
  const MemberDetailRoute({required this.memberId});

  final String memberId;

  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      MemberDetailScreen(memberId: memberId);
}

class EditMemberRoute extends GoRouteData with $EditMemberRoute {
  const EditMemberRoute({required this.memberId});

  final String memberId;

  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      MemberFormScreen(memberId: memberId);
}

class PaymentsRoute extends GoRouteData with $PaymentsRoute {
  const PaymentsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const PaymentsScreen();
}

class RemindUnpaidRoute extends GoRouteData with $RemindUnpaidRoute {
  const RemindUnpaidRoute();

  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const RemindUnpaidScreen();
}

class MoreRoute extends GoRouteData with $MoreRoute {
  const MoreRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const MoreScreen();
}

class StaffRoute extends GoRouteData with $StaffRoute {
  const StaffRoute();

  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const StaffListScreen();
}

class AddStaffRoute extends GoRouteData with $AddStaffRoute {
  const AddStaffRoute();

  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const AddStaffScreen();
}

class StaffDetailRoute extends GoRouteData with $StaffDetailRoute {
  const StaffDetailRoute({required this.uid});

  final String uid;

  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      StaffDetailScreen(uid: uid);
}

class SettingsRoute extends GoRouteData with $SettingsRoute {
  const SettingsRoute();

  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SettingsScreen();
}

/// Application [GoRouter] configured with type-safe routes and auth/role guards.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final refreshNotifier = ValueNotifier<int>(0);
  ref.listen(authStateProvider, (_, _) {
    refreshNotifier.value++;
  });
  ref.listen(currentUserProvider, (_, _) {
    refreshNotifier.value++;
  });
  ref.onDispose(refreshNotifier.dispose);

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: const SplashRoute().location,
    refreshListenable: refreshNotifier,
    routes: $appRoutes,
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Page Not Found')),
      body: ErrorView(
        title: 'Route not found',
        message: state.error?.toString() ?? 'Unable to open ${state.uri}.',
        onRetry: () => const DashboardRoute().go(context),
      ),
    ),
    redirect: (context, state) {
      final authAsync = ref.read(authStateProvider);
      final userAsync = ref.read(currentUserProvider);
      final location = state.matchedLocation;
      final onSplash = location == const SplashRoute().location;
      final onLogin = location == const LoginRoute().location;

      if (authAsync.isLoading) {
        return onSplash ? null : const SplashRoute().location;
      }

      if (authAsync.asData?.value != null && userAsync.isLoading) {
        return onSplash ? null : const SplashRoute().location;
      }

      final user = userAsync.asData?.value;
      final isLoggedIn = user != null && user.isActive;
      final isAdmin = user?.isAdmin ?? false;

      if (!isLoggedIn) {
        return onLogin ? null : const LoginRoute().location;
      }

      if (onLogin || onSplash) {
        return const DashboardRoute().location;
      }

      if (location.startsWith('/more/staff') && !isAdmin) {
        return const DashboardRoute().location;
      }

      return null;
    },
  );
}
