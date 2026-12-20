// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Reports whether Firebase options have been configured via `flutterfire configure`.

@ProviderFor(isFirebaseConfigured)
final isFirebaseConfiguredProvider = IsFirebaseConfiguredProvider._();

/// Reports whether Firebase options have been configured via `flutterfire configure`.

final class IsFirebaseConfiguredProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Reports whether Firebase options have been configured via `flutterfire configure`.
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
    r'df118547198d1f2e7d31abbb287e4ae51092e434';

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

/// Temporary Phase 1 preview session state.
///
/// Replaced by Firebase Auth + Firestore `users/{uid}` stream in Phase 2.

@ProviderFor(PreviewSession)
final previewSessionProvider = PreviewSessionProvider._();

/// Temporary Phase 1 preview session state.
///
/// Replaced by Firebase Auth + Firestore `users/{uid}` stream in Phase 2.
final class PreviewSessionProvider
    extends $NotifierProvider<PreviewSession, AppUser?> {
  /// Temporary Phase 1 preview session state.
  ///
  /// Replaced by Firebase Auth + Firestore `users/{uid}` stream in Phase 2.
  PreviewSessionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'previewSessionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$previewSessionHash();

  @$internal
  @override
  PreviewSession create() => PreviewSession();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppUser? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppUser?>(value),
    );
  }
}

String _$previewSessionHash() => r'e0493e9272d21c5718c8cd3c3b3c59269d931ec2';

/// Temporary Phase 1 preview session state.
///
/// Replaced by Firebase Auth + Firestore `users/{uid}` stream in Phase 2.

abstract class _$PreviewSession extends $Notifier<AppUser?> {
  AppUser? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AppUser?, AppUser?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AppUser?, AppUser?>,
              AppUser?,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Streams the currently authenticated [AppUser] from `users/{uid}`.

@ProviderFor(currentUser)
final currentUserProvider = CurrentUserProvider._();

/// Streams the currently authenticated [AppUser] from `users/{uid}`.

final class CurrentUserProvider
    extends
        $FunctionalProvider<AsyncValue<AppUser?>, AppUser?, Stream<AppUser?>>
    with $FutureModifier<AppUser?>, $StreamProvider<AppUser?> {
  /// Streams the currently authenticated [AppUser] from `users/{uid}`.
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

String _$currentUserHash() => r'c0193f713d08148d40854845d3f02760a1a0be32';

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
