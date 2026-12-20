import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import 'date_utils.dart';
import 'phone_utils.dart';

/// Helper for formatting and launching one-tap WhatsApp fee reminders.
abstract final class WhatsAppHelper {
  static final NumberFormat _feeNumberFormat = NumberFormat('#,##0');

  static const String defaultReminderTemplate =
      'Assalam o Alaikum {name}, aap ki {month} ki {gym} ki fee Rs {fee} '
      'pending hai. Meharbani karke jald ada kar dein. Shukriya.';

  /// Renders [template] with `{name}`, `{month}`, `{fee}`, and `{gym}` placeholders.
  static String renderMessage({
    required String template,
    required String memberName,
    required String monthKey,
    required int fee,
    required String gymName,
  }) {
    final effectiveTemplate = template.trim().isEmpty
        ? defaultReminderTemplate
        : template;
    return effectiveTemplate
        .replaceAll('{name}', memberName)
        .replaceAll('{month}', AppDateUtils.formatMonthLabel(monthKey))
        .replaceAll('{fee}', _feeNumberFormat.format(fee))
        .replaceAll('{gym}', gymName.trim().isEmpty ? 'gym' : gymName.trim());
  }

  /// Builds a `https://wa.me/<digits>?text=...` URI.
  static Uri? buildUri({
    required String phone,
    required String message,
  }) {
    final normalized = PhoneUtils.normalizeForWhatsApp(phone);
    if (normalized.isEmpty) return null;
    return Uri.https('wa.me', '/$normalized', {'text': message});
  }

  /// Opens WhatsApp with a prefilled fee reminder; returns `false` if unavailable.
  static Future<bool> sendReminder({
    required String phone,
    required String message,
  }) async {
    final uri = buildUri(phone: phone, message: message);
    if (uri == null) return false;
    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
