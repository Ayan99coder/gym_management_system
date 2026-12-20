import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../firebase_options.dart';
import '../utils/env.dart';

part 'firebase_providers.g.dart';

/// Whether Firebase has been initialized in the current app process.
@Riverpod(keepAlive: true)
bool isFirebaseInitialized(Ref ref) =>
    DefaultFirebaseOptions.isConfigured && Firebase.apps.isNotEmpty;

/// Primary [FirebaseAuth] instance.
@Riverpod(keepAlive: true)
FirebaseAuth firebaseAuth(Ref ref) => FirebaseAuth.instance;

/// Primary [FirebaseFirestore] instance.
@Riverpod(keepAlive: true)
FirebaseFirestore firestore(Ref ref) => FirebaseFirestore.instance;

/// Initialized [SupabaseClient], or `null` when Supabase env keys are absent.
@Riverpod(keepAlive: true)
SupabaseClient? supabaseClient(Ref ref) {
  if (!Env.isSupabaseConfigured) return null;
  return Supabase.instance.client;
}

/// Emits `true` when Firestore reports cached-only metadata while signed in.
@riverpod
Stream<bool> isOffline(Ref ref) {
  if (!ref.watch(isFirebaseInitializedProvider)) {
    return Stream.value(false);
  }
  final firestore = ref.watch(firestoreProvider);
  final auth = ref.watch(firebaseAuthProvider);
  if (auth.currentUser == null) {
    return Stream.value(false);
  }

  return firestore
      .collection('settings')
      .doc('app')
      .snapshots(includeMetadataChanges: true)
      .map((snapshot) => snapshot.metadata.isFromCache)
      .handleError((_, _) => false);
}
