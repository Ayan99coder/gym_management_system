// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_router.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$splashRoute, $loginRoute, $appShellRoute];

RouteBase get $splashRoute => GoRouteData.$route(
  path: '/splash',
  hasOverriddenOnExit: false,
  factory: $SplashRoute._fromState,
);

mixin $SplashRoute on GoRouteData {
  static SplashRoute _fromState(GoRouterState state) => const SplashRoute();

  @override
  String get location => GoRouteData.$location('/splash');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $loginRoute => GoRouteData.$route(
  path: '/login',
  hasOverriddenOnExit: false,
  factory: $LoginRoute._fromState,
);

mixin $LoginRoute on GoRouteData {
  static LoginRoute _fromState(GoRouterState state) => const LoginRoute();

  @override
  String get location => GoRouteData.$location('/login');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $appShellRoute => ShellRouteData.$route(
  navigatorKey: AppShellRoute.$navigatorKey,
  factory: $AppShellRouteExtension._fromState,
  routes: [
    GoRouteData.$route(
      path: '/dashboard',
      hasOverriddenOnExit: false,
      factory: $DashboardRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/members',
      hasOverriddenOnExit: false,
      factory: $MembersRoute._fromState,
      routes: [
        GoRouteData.$route(
          path: 'new',
          hasOverriddenOnExit: false,
          parentNavigatorKey: AddMemberRoute.$parentNavigatorKey,
          factory: $AddMemberRoute._fromState,
        ),
        GoRouteData.$route(
          path: ':memberId',
          hasOverriddenOnExit: false,
          parentNavigatorKey: MemberDetailRoute.$parentNavigatorKey,
          factory: $MemberDetailRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'edit',
              hasOverriddenOnExit: false,
              parentNavigatorKey: EditMemberRoute.$parentNavigatorKey,
              factory: $EditMemberRoute._fromState,
            ),
          ],
        ),
      ],
    ),
    GoRouteData.$route(
      path: '/payments',
      hasOverriddenOnExit: false,
      factory: $PaymentsRoute._fromState,
      routes: [
        GoRouteData.$route(
          path: 'remind',
          hasOverriddenOnExit: false,
          parentNavigatorKey: RemindUnpaidRoute.$parentNavigatorKey,
          factory: $RemindUnpaidRoute._fromState,
        ),
      ],
    ),
    GoRouteData.$route(
      path: '/more',
      hasOverriddenOnExit: false,
      factory: $MoreRoute._fromState,
      routes: [
        GoRouteData.$route(
          path: 'staff',
          hasOverriddenOnExit: false,
          parentNavigatorKey: StaffRoute.$parentNavigatorKey,
          factory: $StaffRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'new',
              hasOverriddenOnExit: false,
              parentNavigatorKey: AddStaffRoute.$parentNavigatorKey,
              factory: $AddStaffRoute._fromState,
            ),
            GoRouteData.$route(
              path: ':uid',
              hasOverriddenOnExit: false,
              parentNavigatorKey: StaffDetailRoute.$parentNavigatorKey,
              factory: $StaffDetailRoute._fromState,
            ),
          ],
        ),
        GoRouteData.$route(
          path: 'settings',
          hasOverriddenOnExit: false,
          parentNavigatorKey: SettingsRoute.$parentNavigatorKey,
          factory: $SettingsRoute._fromState,
        ),
      ],
    ),
  ],
);

extension $AppShellRouteExtension on AppShellRoute {
  static AppShellRoute _fromState(GoRouterState state) => const AppShellRoute();
}

mixin $DashboardRoute on GoRouteData {
  static DashboardRoute _fromState(GoRouterState state) =>
      const DashboardRoute();

  @override
  String get location => GoRouteData.$location('/dashboard');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $MembersRoute on GoRouteData {
  static MembersRoute _fromState(GoRouterState state) => const MembersRoute();

  @override
  String get location => GoRouteData.$location('/members');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $AddMemberRoute on GoRouteData {
  static AddMemberRoute _fromState(GoRouterState state) =>
      const AddMemberRoute();

  @override
  String get location => GoRouteData.$location('/members/new');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $MemberDetailRoute on GoRouteData {
  static MemberDetailRoute _fromState(GoRouterState state) =>
      MemberDetailRoute(memberId: state.pathParameters['memberId']!);

  MemberDetailRoute get _self => this as MemberDetailRoute;

  @override
  String get location =>
      GoRouteData.$location('/members/${Uri.encodeComponent(_self.memberId)}');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $EditMemberRoute on GoRouteData {
  static EditMemberRoute _fromState(GoRouterState state) =>
      EditMemberRoute(memberId: state.pathParameters['memberId']!);

  EditMemberRoute get _self => this as EditMemberRoute;

  @override
  String get location => GoRouteData.$location(
    '/members/${Uri.encodeComponent(_self.memberId)}/edit',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $PaymentsRoute on GoRouteData {
  static PaymentsRoute _fromState(GoRouterState state) => const PaymentsRoute();

  @override
  String get location => GoRouteData.$location('/payments');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $RemindUnpaidRoute on GoRouteData {
  static RemindUnpaidRoute _fromState(GoRouterState state) =>
      const RemindUnpaidRoute();

  @override
  String get location => GoRouteData.$location('/payments/remind');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $MoreRoute on GoRouteData {
  static MoreRoute _fromState(GoRouterState state) => const MoreRoute();

  @override
  String get location => GoRouteData.$location('/more');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StaffRoute on GoRouteData {
  static StaffRoute _fromState(GoRouterState state) => const StaffRoute();

  @override
  String get location => GoRouteData.$location('/more/staff');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $AddStaffRoute on GoRouteData {
  static AddStaffRoute _fromState(GoRouterState state) => const AddStaffRoute();

  @override
  String get location => GoRouteData.$location('/more/staff/new');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StaffDetailRoute on GoRouteData {
  static StaffDetailRoute _fromState(GoRouterState state) =>
      StaffDetailRoute(uid: state.pathParameters['uid']!);

  StaffDetailRoute get _self => this as StaffDetailRoute;

  @override
  String get location =>
      GoRouteData.$location('/more/staff/${Uri.encodeComponent(_self.uid)}');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $SettingsRoute on GoRouteData {
  static SettingsRoute _fromState(GoRouterState state) => const SettingsRoute();

  @override
  String get location => GoRouteData.$location('/more/settings');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Application [GoRouter] configured with type-safe routes and auth/role guards.

@ProviderFor(appRouter)
final appRouterProvider = AppRouterProvider._();

/// Application [GoRouter] configured with type-safe routes and auth/role guards.

final class AppRouterProvider
    extends $FunctionalProvider<GoRouter, GoRouter, GoRouter>
    with $Provider<GoRouter> {
  /// Application [GoRouter] configured with type-safe routes and auth/role guards.
  AppRouterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appRouterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appRouterHash();

  @$internal
  @override
  $ProviderElement<GoRouter> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GoRouter create(Ref ref) {
    return appRouter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoRouter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoRouter>(value),
    );
  }
}

String _$appRouterHash() => r'8c4bcc24c4abc4b5de36b35d01b811a595afecbb';
