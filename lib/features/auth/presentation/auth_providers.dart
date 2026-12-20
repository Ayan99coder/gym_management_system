import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/providers/firebase_providers.dart';
import '../../../core/utils/env.dart';
import '../data/auth_repository.dart';
import '../domain/app_user.dart';

part 'auth_providers.g.dart';

/// Reports whether Firebase has been initialized in the app.
@riverpod
bool isFirebaseConfigured(Ref ref) => ref.watch(isFirebaseInitializedProvider);

/// Reports whether Supabase credentials have been provided via `--dart-define`.
@riverpod
bool isSupabaseConfigured(Ref ref) => Env.isSupabaseConfigured;

/// Holds a forced-sign-out notice (e.g. when a user is disabled mid-session).
@Riverpod(keepAlive: true)
class AuthNotice extends _$AuthNotice {
  @override
  String? build() => null;

  void setMessage(String message) => state = message;

  void clear() => state = null;
}

/// Streams Firebase Auth user changes.
@Riverpod(keepAlive: true)
Stream<User?> authState(Ref ref) {
  if (!ref.watch(isFirebaseInitializedProvider)) {
    return Stream.value(null);
  }
  return ref.watch(authRepositoryProvider).authStateChanges();
}

/// Streams the authenticated user's `users/{uid}` profile.
///
/// If the profile is missing, inactive (`isActive == false`), or blocked by
/// Firestore rules, immediately signs the user out and sets [AuthNotice].
@Riverpod(keepAlive: true)
Stream<AppUser?> currentUser(Ref ref) {
  final authAsync = ref.watch(authStateProvider);
  final authUser = authAsync.asData?.value;
  if (authUser == null) {
    return Stream.value(null);
  }

  final repo = ref.watch(authRepositoryProvider);

  return repo.watchUserProfile(authUser.uid).transform(
    StreamTransformer<AppUser?, AppUser?>.fromHandlers(
      handleData: (profile, sink) {
        if (profile == null) {
          ref
              .read(authNoticeProvider.notifier)
              .setMessage(
                'Your user profile was not found. Contact the Admin.',
              );
          unawaited(repo.signOut());
          sink.add(null);
          return;
        }
        if (!profile.isActive) {
          ref
              .read(authNoticeProvider.notifier)
              .setMessage('Your account has been disabled by the Admin.');
          unawaited(repo.signOut());
          sink.add(null);
          return;
        }
        sink.add(profile);
      },
      handleError: (error, stackTrace, sink) {
        if (error is FirebaseException && error.code == 'permission-denied') {
          ref
              .read(authNoticeProvider.notifier)
              .setMessage(
                'Access denied: your account is disabled or missing an active profile.',
              );
          unawaited(repo.signOut());
          sink.add(null);
          return;
        }
        sink.addError(error, stackTrace);
      },
    ),
  );
}

/// Whether the signed-in user is an active Admin.
@riverpod
bool isAdmin(Ref ref) {
  final user = ref.watch(currentUserProvider).asData?.value;
  return user != null && user.isActive && user.isAdmin;
}

/// Whether the signed-in user can delete members or undo payments (Admin only).
@riverpod
bool canDelete(Ref ref) => ref.watch(isAdminProvider);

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
