import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/utils/env.dart';
import '../../../firebase_options.dart';
import '../domain/app_user.dart';
import '../domain/user_role.dart';

part 'auth_providers.g.dart';

/// Reports whether Firebase options have been configured via `flutterfire configure`.
@riverpod
bool isFirebaseConfigured(Ref ref) => DefaultFirebaseOptions.isConfigured;

/// Reports whether Supabase credentials have been provided via `--dart-define`.
@riverpod
bool isSupabaseConfigured(Ref ref) => Env.isSupabaseConfigured;

/// Temporary Phase 1 preview session state.
///
/// Replaced by Firebase Auth + Firestore `users/{uid}` stream in Phase 2.
@Riverpod(keepAlive: true)
class PreviewSession extends _$PreviewSession {
  @override
  AppUser? build() => null;

  void enterAsAdmin() {
    state = AppUser(
      uid: 'preview-admin',
      name: 'Gym Owner (Preview)',
      email: 'admin@gym.local',
      role: UserRole.admin,
      isActive: true,
      createdAt: DateTime(2026),
      createdBy: 'console',
    );
  }

  void enterAsStaff() {
    state = AppUser(
      uid: 'preview-staff',
      name: 'Front Desk Staff (Preview)',
      email: 'staff@gym.local',
      role: UserRole.staff,
      isActive: true,
      createdAt: DateTime(2026),
      createdBy: 'preview-admin',
    );
  }

  void signOut() => state = null;
}

/// Streams the currently authenticated [AppUser] from `users/{uid}`.
@Riverpod(keepAlive: true)
Stream<AppUser?> currentUser(Ref ref) {
  final previewUser = ref.watch(previewSessionProvider);
  return Stream.value(previewUser);
}

/// Whether the signed-in user is an active Admin.
@riverpod
bool isAdmin(Ref ref) {
  final user = ref.watch(currentUserProvider).asData?.value;
  return user != null && user.isActive && user.isAdmin;
}

/// Whether the signed-in user can delete members (Admin only).
@riverpod
bool canDeleteMembers(Ref ref) => ref.watch(isAdminProvider);

/// Whether the signed-in user can undo/delete payments (Admin only).
@riverpod
bool canUndoPayments(Ref ref) => ref.watch(isAdminProvider);

/// Whether the signed-in user can manage staff accounts (Admin only).
@riverpod
bool canManageStaff(Ref ref) => ref.watch(isAdminProvider);

/// Whether the signed-in user can edit gym settings & templates (Admin only).
@riverpod
bool canEditSettings(Ref ref) => ref.watch(isAdminProvider);
