import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

/// Placeholder Firebase options until `flutterfire configure` generates real values.
///
/// Replace this file by running:
/// `flutterfire configure`
abstract final class DefaultFirebaseOptions {
  /// Whether valid Firebase configuration values are present.
  static bool get isConfigured =>
      android.apiKey != 'PLACEHOLDER_API_KEY' &&
      android.projectId != 'PLACEHOLDER_PROJECT_ID';

  /// Returns platform-specific [FirebaseOptions] for initialization.
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'Web is not configured. Run `flutterfire configure` to enable it.',
      );
    }
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => android,
      TargetPlatform.iOS => ios,
      _ => throw UnsupportedError(
        'DefaultFirebaseOptions are not supported for this platform.',
      ),
    };
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDpvVgmDWj-F9qR0XcrRYB1y3_D-YKtBd0',
    appId: '1:329023305393:android:01849fc4c9be0ec07d9490',
    messagingSenderId: '329023305393',
    projectId: 'gymm-cba81',
    storageBucket: 'gymm-cba81.firebasestorage.app',
  );
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'PLACEHOLDER_API_KEY',
    appId: '1:000000000000:ios:0000000000000000000000',
    messagingSenderId: '000000000000',
    projectId: 'PLACEHOLDER_PROJECT_ID',
    storageBucket: 'PLACEHOLDER_PROJECT_ID.firebasestorage.app',
    iosBundleId: 'com.example.gymManagementSystem',
  );
}
