import 'package:material_ui/material_ui.dart';

/// Paleta oficial ORTHO LIFE.
abstract final class OrthoColors {
  static const emerald = Color(0xFF289775);
  static const emeraldDark = Color(0xFF145D47);
  static const emeraldSoft = Color(0xFFE7F5EF);
  static const white = Color(0xFFFFFFFF);
  static const background = Color(0xFFF7F9FB);
  static const ink = Color(0xFF172B36);
  static const gold = Color(0xFFF4B942);
  static const purple = Color(0xFF8B5CF6);
  static const blue = Color(0xFF60A5FA);
  static const flame = Color(0xFFFF7A2F);
  static const danger = Color(0xFFD64545);
}

/// Temas personalizados gratuitos.
enum ThemeSeed {
  emerald('Esmeralda', OrthoColors.emerald),
  purple('Lavanda', OrthoColors.purple),
  blue('Céu', OrthoColors.blue),
  gold('Dourado', OrthoColors.gold);

  const ThemeSeed(this.label, this.color);
  final String label;
  final Color color;
  static ThemeSeed byName(String? n) => ThemeSeed.values.firstWhere((e) => e.name == n, orElse: () => emerald);
}

class AppTheme {
  static ThemeData build({required Brightness brightness, ThemeSeed seed = ThemeSeed.emerald}) {
    final isDark = brightness == Brightness.dark;
    var scheme = ColorScheme.fromSeed(seedColor: seed.color, brightness: brightness);
    if (seed == ThemeSeed.emerald) {
      scheme = scheme.copyWith(
        primary: isDark ? const Color(0xFF5CC9A1) : OrthoColors.emerald,
        onPrimary: isDark ? const Color(0xFF00382A) : OrthoColors.white,
        primaryContainer: isDark ? OrthoColors.emeraldDark : OrthoColors.emeraldSoft,
        onPrimaryContainer: isDark ? OrthoColors.emeraldSoft : OrthoColors.emeraldDark,
        secondary: OrthoColors.gold,
        tertiary: OrthoColors.purple,
      );
    }
    scheme = scheme.copyWith(
      surface: isDark ? const Color(0xFF0F1B22) : OrthoColors.background,
      onSurface: isDark ? const Color(0xFFE6EEF2) : OrthoColors.ink,
      surfaceContainerLowest: isDark ? const Color(0xFF14232B) : OrthoColors.white,
      surfaceContainerLow: isDark ? const Color(0xFF172932) : OrthoColors.white,
      error: OrthoColors.danger,
    );

    final base = ThemeData(useMaterial3: true, colorScheme: scheme, brightness: brightness);
    final text = base.textTheme.copyWith(
      headlineLarge: base.textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -0.5),
      headlineMedium: base.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -0.4),
      headlineSmall: base.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
      titleLarge: base.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
      titleMedium: base.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
      labelLarge: base.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
    );

    return base.copyWith(
      textTheme: text,
      scaffoldBackgroundColor: scheme.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleTextStyle: text.titleLarge?.copyWith(color: scheme.onSurface),
      ),
      cardTheme: CardThemeData(
        color: scheme.surfaceContainerLowest,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(color: scheme.outlineVariant.withValues(alpha: isDark ? 0.25 : 0.45)),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, 52),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: text.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(64, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerLowest,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      chipTheme: base.chipTheme.copyWith(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surfaceContainerLowest,
        indicatorColor: scheme.primaryContainer,
        elevation: 2,
        labelTextStyle: WidgetStatePropertyAll(text.labelSmall?.copyWith(fontWeight: FontWeight.w600)),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        showDragHandle: true,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      ),
      snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
      pageTransitionsTheme: const PageTransitionsTheme(builders: {
        TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
      }),
    );
  }
}
