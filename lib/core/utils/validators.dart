/// Reusable form field validators across auth, staff, member, and settings forms.
abstract final class Validators {
  static final RegExp _emailPattern = RegExp(
    r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
  );

  /// Validates that a text field is non-empty after trimming.
  static String? requiredField(String? value, {String label = 'This field'}) {
    if (value == null || value.trim().isEmpty) {
      return '$label is required';
    }
    return null;
  }

  /// Validates an email address.
  static String? email(String? value) {
    final requiredError = requiredField(value, label: 'Email');
    if (requiredError != null) return requiredError;
    if (!_emailPattern.hasMatch(value!.trim())) {
      return 'Enter a valid email address';
    }
    return null;
  }

  /// Validates a password with a minimum length (default 6 for Firebase Auth).
  static String? password(String? value, {int minLength = 6}) {
    final requiredError = requiredField(value, label: 'Password');
    if (requiredError != null) return requiredError;
    if (value!.length < minLength) {
      return 'Password must be at least $minLength characters';
    }
    return null;
  }

  /// Validates a phone number contains at least 7 digits.
  static String? phone(String? value) {
    final requiredError = requiredField(value, label: 'Phone number');
    if (requiredError != null) return requiredError;
    final digits = value!.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 7) {
      return 'Enter a valid phone number';
    }
    return null;
  }

  /// Validates a positive integer amount (e.g. monthly fee).
  static String? positiveInt(String? value, {String label = 'Amount'}) {
    final requiredError = requiredField(value, label: label);
    if (requiredError != null) return requiredError;
    final parsed = int.tryParse(value!.trim());
    if (parsed == null || parsed <= 0) {
      return '$label must be a positive whole number';
    }
    return null;
  }
}
