import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/auth_repository.dart';
import 'auth_providers.dart';

part 'login_controller.g.dart';

/// Handles email/password sign-in and logout actions.
@riverpod
class LoginController extends _$LoginController {
  @override
  FutureOr<void> build() {}

  /// Signs in with [email] and [password] via [AuthRepository].
  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    if (state.isLoading) return;
    ref.read(authNoticeProvider.notifier).clear();
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref
          .read(authRepositoryProvider)
          .signInWithEmailAndPassword(email: email, password: password);
    });
  }

  /// Signs out the current user.
  Future<void> signOut() async {
    ref.read(authNoticeProvider.notifier).clear();
    await ref.read(authRepositoryProvider).signOut();
  }
}
