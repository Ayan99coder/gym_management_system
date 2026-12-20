// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Reports whether Firebase has been initialized in the app.

@ProviderFor(isFirebaseConfigured)
final isFirebaseConfiguredProvider = IsFirebaseConfiguredProvider._();

/// Reports whether Firebase has been initialized in the app.

final class IsFirebaseConfiguredProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Reports whether Firebase has been initialized in the app.
  IsFirebaseConfiguredProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isFirebaseConfiguredProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isFirebaseConfiguredHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return isFirebaseConfigured(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isFirebaseConfiguredHash() =>
    r'ffeee0c365a04c4a5d845711338d098e5fef23f7';

/// Reports whether Supabase credentials have been provided via `--dart-define`.

@ProviderFor(isSupabaseConfigured)
final isSupabaseConfiguredProvider = IsSupabaseConfiguredProvider._();

/// Reports whether Supabase credentials have been provided via `--dart-define`.

final class IsSupabaseConfiguredProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Reports whether Supabase credentials have been provided via `--dart-define`.
  IsSupabaseConfiguredProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isSupabaseConfiguredProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isSupabaseConfiguredHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return isSupabaseConfigured(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isSupabaseConfiguredHash() =>
    r'979455ad44839d0295641528c579a004fddd3e77';

/// Holds a forced-sign-out notice (e.g. when a user is disabled mid-session).

@ProviderFor(AuthNotice)
final authNoticeProvider = AuthNoticeProvider._();

/// Holds a forced-sign-out notice (e.g. when a user is disabled mid-session).
final class AuthNoticeProvider extends $NotifierProvider<AuthNotice, String?> {
  /// Holds a forced-sign-out notice (e.g. when a user is disabled mid-session).
  AuthNoticeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authNoticeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authNoticeHash();

  @$internal
  @override
  AuthNotice create() => AuthNotice();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$authNoticeHash() => r'c65cfbfa82c6070eacfd5664c856399143412617';

/// Holds a forced-sign-out notice (e.g. when a user is disabled mid-session).

abstract class _$AuthNotice extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Streams Firebase Auth user changes.

@ProviderFor(authState)
final authStateProvider = AuthStateProvider._();

/// Streams Firebase Auth user changes.

final class AuthStateProvider
    extends $FunctionalProvider<AsyncValue<User?>, User?, Stream<User?>>
    with $FutureModifier<User?>, $StreamProvider<User?> {
  /// Streams Firebase Auth user changes.
  AuthStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authStateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authStateHash();

  @$internal
  @override
  $StreamProviderElement<User?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<User?> create(Ref ref) {
    return authState(ref);
  }
}

String _$authStateHash() => r'dddaf701f062113b26d29a54e42c5ae4a694152e';

/// Streams the authenticated user's `users/{uid}` profile.
///
/// If the profile is missing, inactive (`isActive == false`), or blocked by
/// Firestore rules, immediately signs the user out and sets [AuthNotice].

@ProviderFor(currentUser)
final currentUserProvider = CurrentUserProvider._();

/// Streams the authenticated user's `users/{uid}` profile.
///
/// If the profile is missing, inactive (`isActive == false`), or blocked by
/// Firestore rules, immediately signs the user out and sets [AuthNotice].

final class CurrentUserProvider
    extends
        $FunctionalProvider<AsyncValue<AppUser?>, AppUser?, Stream<AppUser?>>
    with $FutureModifier<AppUser?>, $StreamProvider<AppUser?> {
  /// Streams the authenticated user's `users/{uid}` profile.
  ///
  /// If the profile is missing, inactive (`isActive == false`), or blocked by
  /// Firestore rules, immediately signs the user out and sets [AuthNotice].
  CurrentUserProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentUserProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentUserHash();

  @$internal
  @override
  $StreamProviderElement<AppUser?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<AppUser?> create(Ref ref) {
    return currentUser(ref);
  }
}

String _$currentUserHash() => r'0cb73cacfe2ddd2b1a437b9556e2981d968c71d4';

/// Whether the signed-in user is an active Admin.

@ProviderFor(isAdmin)
final isAdminProvider = IsAdminProvider._();

/// Whether the signed-in user is an active Admin.

final class IsAdminProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether the signed-in user is an active Admin.
  IsAdminProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isAdminProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isAdminHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return isAdmin(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isAdminHash() => r'ce2d2d1b5cec8909f7279ffbd403e9cda0851c53';

/// Whether the signed-in user can delete members or undo payments (Admin only).

@ProviderFor(canDelete)
final canDeleteProvider = CanDeleteProvider._();

/// Whether the signed-in user can delete members or undo payments (Admin only).

final class CanDeleteProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether the signed-in user can delete members or undo payments (Admin only).
  CanDeleteProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'canDeleteProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$canDeleteHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return canDelete(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$canDeleteHash() => r'65049e6c1f24e0c1815bab2072f9d2af6c978143';

/// Whether the signed-in user can delete members (Admin only).

@ProviderFor(canDeleteMembers)
final canDeleteMembersProvider = CanDeleteMembersProvider._();

/// Whether the signed-in user can delete members (Admin only).

final class CanDeleteMembersProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether the signed-in user can delete members (Admin only).
  CanDeleteMembersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'canDeleteMembersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$canDeleteMembersHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return canDeleteMembers(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$canDeleteMembersHash() => r'b4dccb1b656ceacdd2693153989a42c599c4657e';

/// Whether the signed-in user can undo/delete payments (Admin only).

@ProviderFor(canUndoPayments)
final canUndoPaymentsProvider = CanUndoPaymentsProvider._();

/// Whether the signed-in user can undo/delete payments (Admin only).

final class CanUndoPaymentsProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether the signed-in user can undo/delete payments (Admin only).
  CanUndoPaymentsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'canUndoPaymentsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$canUndoPaymentsHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return canUndoPayments(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$canUndoPaymentsHash() => r'716dd84135a9b611e674a31ae10a8b1385fe95c1';

/// Whether the signed-in user can manage staff accounts (Admin only).

@ProviderFor(canManageStaff)
final canManageStaffProvider = CanManageStaffProvider._();

/// Whether the signed-in user can manage staff accounts (Admin only).

final class CanManageStaffProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether the signed-in user can manage staff accounts (Admin only).
  CanManageStaffProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'canManageStaffProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$canManageStaffHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return canManageStaff(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$canManageStaffHash() => r'976d82ea4e5050ca481f70f39ce0181f0eae9c91';

/// Whether the signed-in user can edit gym settings & templates (Admin only).

@ProviderFor(canEditSettings)
final canEditSettingsProvider = CanEditSettingsProvider._();

/// Whether the signed-in user can edit gym settings & templates (Admin only).

final class CanEditSettingsProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether the signed-in user can edit gym settings & templates (Admin only).
  CanEditSettingsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'canEditSettingsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$canEditSettingsHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return canEditSettings(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$canEditSettingsHash() => r'c04a6e8bc65d3ce42b86a8875bc620aab07c993c';
