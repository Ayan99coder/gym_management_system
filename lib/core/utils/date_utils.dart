import 'package:intl/intl.dart';

import 'env.dart';

/// Date, `yyyy-MM` month-key, and currency formatting helpers.
abstract final class AppDateUtils {
  static final DateFormat _monthKeyFormat = DateFormat('yyyy-MM');
  static final DateFormat _monthLabelFormat = DateFormat('MMMM yyyy');
  static final DateFormat _shortMonthLabelFormat = DateFormat('MMM yyyy');
  static final DateFormat _dateFormat = DateFormat('dd MMM yyyy');
  static final DateFormat _dateTimeFormat = DateFormat('dd MMM yyyy, hh:mm a');
  static final NumberFormat _currencyNumberFormat = NumberFormat('#,##0');

  /// Returns the `yyyy-MM` key for [date].
  static String monthKeyFromDate(DateTime date) =>
      _monthKeyFormat.format(DateTime(date.year, date.month));

  /// Returns the `yyyy-MM` key for the current calendar month.
  static String currentMonthKey() => monthKeyFromDate(DateTime.now());

  /// Parses a `yyyy-MM` string into the first day of that month.
  static DateTime parseMonthKey(String monthKey) {
    final parts = monthKey.split('-');
    if (parts.length != 2) {
      throw FormatException('Invalid month "$monthKey"; expected yyyy-MM.');
    }
    return DateTime(int.parse(parts[0]), int.parse(parts[1]));
  }

  /// Formats `2026-12` as `December 2026`.
  static String formatMonthLabel(String monthKey) =>
      _monthLabelFormat.format(parseMonthKey(monthKey));

  /// Formats `2026-12` as `Dec 2026`.
  static String formatShortMonthLabel(String monthKey) =>
      _shortMonthLabelFormat.format(parseMonthKey(monthKey));

  /// Formats a [DateTime] as `20 Dec 2026`.
  static String formatDate(DateTime date) => _dateFormat.format(date);

  /// Formats a [DateTime] as `20 Dec 2026, 02:05 PM`.
  static String formatDateTime(DateTime date) => _dateTimeFormat.format(date);

  /// Returns the previous month's `yyyy-MM` key.
  static String previousMonth(String monthKey) {
    final date = parseMonthKey(monthKey);
    return monthKeyFromDate(DateTime(date.year, date.month - 1));
  }

  /// Returns the next month's `yyyy-MM` key.
  static String nextMonth(String monthKey) {
    final date = parseMonthKey(monthKey);
    return monthKeyFromDate(DateTime(date.year, date.month + 1));
  }

  /// Returns true if [monthKey] is on or after [joinedAt]'s calendar month.
  static bool isOnOrAfterJoinMonth(String monthKey, DateTime joinedAt) {
    final target = parseMonthKey(monthKey);
    final joinMonth = DateTime(joinedAt.year, joinedAt.month);
    return !target.isBefore(joinMonth);
  }

  /// Formats an integer fee amount (e.g. `Rs. 1,500`).
  static String formatCurrency(int amount) =>
      '${Env.currencySymbol} ${_currencyNumberFormat.format(amount)}';
}
