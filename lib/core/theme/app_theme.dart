import 'package:cms/core/theme/app_theme_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// Application Material 3 light and dark themes.
abstract final class AppTheme {
  static ThemeData get light =>
      _buildTheme(brightness: Brightness.light, palette: NoticePalette.light);

  static ThemeData get dark =>
      _buildTheme(brightness: Brightness.dark, palette: NoticePalette.dark);

  static ThemeData _buildTheme({
    required Brightness brightness,
    required NoticePalette palette,
  }) {
    const spacing = AppSpacing.standard;
    const radii = AppRadii.standard;
    final isLight = brightness == Brightness.light;

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: palette.primary,
      onPrimary: isLight ? Colors.white : const Color(0xFF06202A),
      primaryContainer: palette.primarySoft,
      onPrimaryContainer: palette.ink,
      secondary: palette.primary,
      onSecondary: isLight ? Colors.white : const Color(0xFF06202A),
      secondaryContainer: palette.primarySoft,
      onSecondaryContainer: palette.ink,
      error: palette.error,
      onError: Colors.white,
      errorContainer: palette.errorSoft,
      onErrorContainer: palette.error,
      surface: palette.unreadCardSurface,
      onSurface: palette.ink,
      onSurfaceVariant: palette.inkMuted,
      outline: palette.unreadCardBorder,
      outlineVariant: palette.readCardBorder,
    );

    final baseTextTheme = ThemeData(brightness: brightness).textTheme
        .apply(bodyColor: palette.ink, displayColor: palette.ink);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: palette.scaffoldBg,
      textTheme: baseTextTheme.copyWith(
        headlineSmall: baseTextTheme.headlineSmall?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
          color: palette.ink,
        ),
        titleMedium: baseTextTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
          height: 1.3,
        ),
        bodyMedium: baseTextTheme.bodyMedium?.copyWith(
          height: 1.5,
          color: palette.ink,
        ),
        bodySmall: baseTextTheme.bodySmall?.copyWith(
          height: 1.35,
          color: palette.inkMuted,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: palette.scaffoldBg,
        foregroundColor: palette.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: palette.snackbarBg,
        contentTextStyle: baseTextTheme.bodyMedium?.copyWith(
          color: palette.snackbarText,
          fontWeight: FontWeight.w500,
        ),
        actionTextColor: palette.snackbarAction,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radii.md),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: palette.primary,
          foregroundColor: isLight ? Colors.white : const Color(0xFF06202A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radii.pill),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: spacing.xl,
            vertical: spacing.sm,
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: palette.readCardBorder,
        thickness: 1,
      ),
      extensions: [spacing, radii, palette],
    );
  }
}
