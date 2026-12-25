import 'package:material_ui/material_ui.dart';

/// Professional festival-themed Material 3 palette and theme for Coordina.
class AppColors {
  AppColors._();

  // Brand & Festival Palette
  static const Color royalIndigo = Color(0xFF3E2C7A);
  static const Color deepPlum = Color(0xFF2B1E5C);
  static const Color saffronGold = Color(0xFFE88D14);
  static const Color marigoldLight = Color(0xFFFFB74D);
  static const Color festivalCoral = Color(0xFFE05A47);
  static const Color tealAccent = Color(0xFF0E8F86);
  static const Color warmCream = Color(0xFFFFFBF5);
  static const Color softSurface = Color(0xFFF6F2EC);
  static const Color borderLight = Color(0xFFE8E0D5);

  // Dark Mode Surfaces
  static const Color darkBackground = Color(0xFF14111F);
  static const Color darkSurface = Color(0xFF1E192E);
  static const Color darkCard = Color(0xFF262039);
  static const Color darkBorder = Color(0xFF362E4F);
}

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.royalIndigo,
      brightness: Brightness.light,
      primary: AppColors.royalIndigo,
      onPrimary: Colors.white,
      secondary: AppColors.saffronGold,
      onSecondary: Colors.white,
      tertiary: AppColors.tealAccent,
      onTertiary: Colors.white,
      surface: AppColors.warmCream,
      surfaceContainerHighest: AppColors.softSurface,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.warmCream,
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 1,
        backgroundColor: AppColors.warmCream,
        foregroundColor: AppColors.deepPlum,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: AppColors.borderLight),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        elevation: 3,
        indicatorColor: AppColors.royalIndigo.withValues(alpha: 0.14),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.royalIndigo,
            );
          }
          return TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: colorScheme.onSurfaceVariant,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: AppColors.royalIndigo);
          }
          return IconThemeData(color: colorScheme.onSurfaceVariant);
        }),
      ),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          fontWeight: FontWeight.w800,
          letterSpacing: -0.3,
          color: AppColors.deepPlum,
        ),
        titleLarge: TextStyle(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
          color: AppColors.deepPlum,
        ),
        titleMedium: TextStyle(
          fontWeight: FontWeight.w700,
          color: AppColors.deepPlum,
        ),
        bodyMedium: TextStyle(
          color: Color(0xFF4A4458),
          height: 1.35,
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.royalIndigo,
      brightness: Brightness.dark,
      primary: const Color(0xFFB7A6FF),
      onPrimary: AppColors.deepPlum,
      secondary: AppColors.marigoldLight,
      onSecondary: const Color(0xFF2B1800),
      tertiary: const Color(0xFF66D6CE),
      surface: AppColors.darkSurface,
      surfaceContainerHighest: AppColors.darkCard,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.darkBackground,
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 1,
        backgroundColor: AppColors.darkBackground,
        foregroundColor: Colors.white,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: AppColors.darkCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: AppColors.darkBorder),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.darkSurface,
        elevation: 3,
        indicatorColor: colorScheme.primary.withValues(alpha: 0.2),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: colorScheme.primary,
            );
          }
          return TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: colorScheme.onSurfaceVariant,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return IconThemeData(color: colorScheme.primary);
          }
          return IconThemeData(color: colorScheme.onSurfaceVariant);
        }),
      ),
    );
  }
}
