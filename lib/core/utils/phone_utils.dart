import 'env.dart';

/// Phone number normalization helpers.
abstract final class PhoneUtils {
  /// Strips formatting and normalizes local numbers (e.g. `0300-1234567` -> `923001234567`).
  static String normalizeForWhatsApp(
    String rawPhone, {
    String? defaultCountryCode,
  }) {
    final countryCode = (defaultCountryCode ?? Env.defaultCountryCode)
        .replaceAll(RegExp(r'\D'), '');
    var digits = rawPhone.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) return '';

    if (digits.startsWith('00')) {
      digits = digits.substring(2);
    } else if (digits.startsWith('0') && countryCode.isNotEmpty) {
      digits = '$countryCode${digits.substring(1)}';
    }
    return digits;
  }
}
