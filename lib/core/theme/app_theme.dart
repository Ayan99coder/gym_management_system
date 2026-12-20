import 'package:flutter/material.dart';

/// Semantic color tokens beyond Material's default [ColorScheme].
@immutable
class AppStatusColors extends ThemeExtension<AppStatusColors> {
  const AppStatusColors({
    required this.paid,
    required this.paidContainer,
    required this.unpaid,
    required this.unpaidContainer,
    required this.whatsapp,
  });

  final Color paid;
  final Color paidContainer;
  final Color unpaid;
  final Color unpaidContainer;
  final Color whatsapp;

  static const light = AppStatusColors(
    paid: Color(0xFF0E7A4E),
    paidContainer: Color(0xFFD7F5E6),
    unpaid: Color(0xFFB3261E),
    unpaidContainer: Color(0xFFFDE8E6),
    whatsapp: Color(0xFF1F8A4C),
  );

  static const dark = AppStatusColors(
    paid: Color(0xFF66DFAA),
    paidContainer: Color(0xFF0B462E),
    unpaid: Color(0xFFF2B8B5),
    unpaidContainer: Color(0xFF601410),
    whatsapp: Color(0xFF25D366),
  );

  @override
  AppStatusColors copyWith({
    Color? paid,
    Color? paidContainer,
    Color? unpaid,
    Color? unpaidContainer,
    Color? whatsapp,
  }) {
    return AppStatusColors(
      paid: paid ?? this.paid,
      paidContainer: paidContainer ?? this.paidContainer,
      unpaid: unpaid ?? this.unpaid,
      unpaidContainer: unpaidContainer ?? this.unpaidContainer,
      whatsapp: whatsapp ?? this.whatsapp,
    );
  }

  @override
  AppStatusColors lerp(covariant ThemeExtension<AppStatusColors>? other, double t) {
    if (other is! AppStatusColors) return this;
    return AppStatusColors(
      paid: Color.lerp(paid, other.paid, t) ?? paid,
      paidContainer: Color.lerp(paidContainer, other.paidContainer, t) ?? paidContainer,
      unpaid: Color.lerp(unpaid, other.unpaid, t) ?? unpaid,
      unpaidContainer:
          Color.lerp(unpaidContainer, other.unpaidContainer, t) ?? unpaidContainer,
      whatsapp: Color.lerp(whatsapp, other.whatsapp, t) ?? whatsapp,
    );
  }
}

/// Application-wide Material 3 theme builder.
abstract final class AppTheme {
  static const _seedColor = Color(0xFF0F766E);

  /// Light Material 3 theme.
  static ThemeData get light => _buildTheme(Brightness.light, AppStatusColors.light);

  /// Dark Material 3 theme.
  static ThemeData get dark => _buildTheme(Brightness.dark, AppStatusColors.dark);

  static ThemeData _buildTheme(
    Brightness brightness,
    AppStatusColors statusColors,
  ) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _seedColor,
      brightness: brightness,
    );
    final isLight = brightness == Brightness.light;

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: isLight
          ? const Color(0xFFF6F8FA)
          : colorScheme.surface,
      extensions: [statusColors],
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 1,
        backgroundColor: isLight ? const Color(0xFFF6F8FA) : colorScheme.surface,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: isLight ? Colors.white : colorScheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: colorScheme.outlineVariant.withValues(alpha: 0.6),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isLight
            ? Colors.white
            : colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 44),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        indicatorColor: colorScheme.primaryContainer,
      ),
    );
  }
}

/// Convenience accessor for [AppStatusColors] from [BuildContext].
extension AppStatusColorsContext on BuildContext {
  AppStatusColors get statusColors =>
      Theme.of(this).extension<AppStatusColors>() ?? AppStatusColors.light;
}
