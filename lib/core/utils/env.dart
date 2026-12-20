/// Runtime environment configuration supplied via `--dart-define`.
abstract final class Env {
  /// Supabase project URL, e.g. `https://xyzcompany.supabase.co`.
  static const String supabaseUrl = String.fromEnvironment('SUPABASE_URL');

  /// Supabase publishable / anon key.
  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
  );

  /// Supabase Storage bucket storing member registration form photos.
  static const String supabaseBucket = String.fromEnvironment(
    'SUPABASE_BUCKET',
    defaultValue: 'member-forms',
  );

  /// Default country dial code (without `+`) used when normalizing local phone numbers.
  static const String defaultCountryCode = String.fromEnvironment(
    'COUNTRY_DIAL_CODE',
    defaultValue: '92',
  );

  /// Currency symbol prefix used across fee displays.
  static const String currencySymbol = String.fromEnvironment(
    'CURRENCY_SYMBOL',
    defaultValue: 'Rs',
  );

  /// Whether both Supabase URL and key have been configured.
  static bool get isSupabaseConfigured =>
      supabaseUrl.trim().isNotEmpty && supabaseAnonKey.trim().isNotEmpty;
}
