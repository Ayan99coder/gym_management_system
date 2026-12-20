import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/providers/firebase_providers.dart';
import '../domain/app_user.dart';

part 'auth_repository.g.dart';

/// User-facing authentication or authorization error.
class AuthFailure implements Exception {
  const AuthFailure(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Handles Firebase Auth sign-in/sign-out and Firestore `users/{uid}` lookups.
class AuthRepository {
  AuthRepository(this._auth, this._firestore);

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _usersRef =>
      _firestore.collection('users');

  /// Emits Firebase Auth state changes.
  Stream<User?> authStateChanges() => _auth.authStateChanges();

  /// Streams the Firestore profile for [uid], returning `null` if missing.
  Stream<AppUser?> watchUserProfile(String uid) {
    return _usersRef.doc(uid).snapshots().map((snapshot) {
      final data = snapshot.data();
      if (!snapshot.exists || data == null) return null;
      return _parseUser(snapshot.id, data);
    });
  }

  /// Signs in with email & password and verifies an active `users/{uid}` doc exists.
  Future<AppUser> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    final UserCredential credential;
    try {
      credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(_mapFirebaseAuthError(e));
    }

    final uid = credential.user?.uid;
    if (uid == null) {
      await _auth.signOut();
      throw const AuthFailure('Unable to complete login. Please try again.');
    }

    try {
      final doc = await _usersRef.doc(uid).get();
      final data = doc.data();
      if (!doc.exists || data == null) {
        await _auth.signOut();
        throw const AuthFailure(
          'Your account is not registered in the system. Contact the Admin.',
        );
      }

      final appUser = _parseUser(doc.id, data);
      if (!appUser.isActive) {
        await _auth.signOut();
        throw const AuthFailure(
          'Your account has been disabled by the Admin.',
        );
      }
      return appUser;
    } on FirebaseException catch (e) {
      await _auth.signOut();
      if (e.code == 'permission-denied') {
        throw const AuthFailure(
          'Access denied: your account may be disabled or missing an active profile.',
        );
      }
      throw AuthFailure(e.message ?? 'Failed to load user profile.');
    }
  }

  /// Signs out the current Firebase Auth user.
  Future<void> signOut() => _auth.signOut();

  AppUser _parseUser(String uid, Map<String, dynamic> data) {
    final normalized = <String, dynamic>{
      ...data,
      'uid': uid,
      if (data['createdAt'] == null) 'createdAt': Timestamp.now(),
    };
    return AppUser.fromJson(normalized);
  }

  String _mapFirebaseAuthError(FirebaseAuthException error) {
    return switch (error.code) {
      'invalid-email' => 'Please enter a valid email address.',
      'user-disabled' => 'This account has been disabled.',
      'user-not-found' ||
      'wrong-password' ||
      'invalid-credential' => 'Incorrect email or password.',
      'too-many-requests' =>
        'Too many failed attempts. Please wait a moment and try again.',
      'network-request-failed' =>
        'Network error. Check your internet connection and try again.',
      _ => error.message ?? 'Sign-in failed. Please try again.',
    };
  }
}

/// [AuthRepository] provider.
@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) => AuthRepository(
  ref.watch(firebaseAuthProvider),
  ref.watch(firestoreProvider),
);
