<<<<<<< HEAD
import 'package:flutter/material.dart';
import 'app_custom_colors.dart';
import 'app_palette.dart';
import 'app_typography.dart';

/// Builds a complete, fully custom [ThemeData] for a given [AppPalette] +
/// [Brightness]. Nothing here uses `ThemeData.from(colorScheme: ...)` or
/// `ColorScheme.fromSeed(...)` — every component theme is set explicitly
/// so the result matches the design pixel-for-pixel rather than whatever
/// Material's generator decides to produce.
class AppTheme {
  AppTheme._();

  static ThemeData light(AppPalette palette) => _build(palette, Brightness.light);
  static ThemeData dark(AppPalette palette) => _build(palette, Brightness.dark);

  static ThemeData _build(AppPalette palette, Brightness brightness) {
    final s = AppPalettes.of(palette, brightness);
    final isDark = brightness == Brightness.dark;

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: s.primary,
      onPrimary: s.onPrimary,
      secondary: s.secondary,
      onSecondary: s.onSecondary,
      tertiary: s.tertiary,
      onTertiary: s.onTertiary,
      error: s.error,
      onError: s.onError,
      surface: s.surface,
      onSurface: s.onSurface,
      surfaceContainerHighest: s.surfaceVariant,
      outline: s.outline,
      shadow: s.shadow,
    );

    final textTheme = AppTypography.buildTextTheme(
      headingColor: s.onBackground,
      bodyColor: s.onSurface.withValues(alpha:0.85),
      mutedColor: s.onSurface.withValues(alpha:0.6),
    );

    final customColors = AppCustomColors.fromSwatch(s, brightness);
    final appTextStyles = AppTextStyles.fromColors(
      headingColor: s.onBackground,
      mutedColor: s.onSurface.withValues(alpha:0.6),
      accentColor: s.primary,
      ratingColor: s.rating,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: s.background,
      canvasColor: s.background,
      fontFamily: kAppFontFamily,
      textTheme: textTheme,
      primaryTextTheme: textTheme,
      splashColor: s.primary.withValues(alpha:0.12),
      highlightColor: s.primary.withValues(alpha:0.08),
      hoverColor: s.primary.withValues(alpha:0.06),
      dividerColor: customColors.dividerSubtle,
      shadowColor: customColors.cardShadow,
      extensions: [customColors, appTextStyles],

      // ---------------- App bar ----------------
      appBarTheme: AppBarTheme(
        backgroundColor: s.background,
        foregroundColor: s.onBackground,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: s.onBackground),
        titleTextStyle: textTheme.headlineSmall,
      ),

      // ---------------- Buttons ----------------
      // Primary filled button — e.g. full-width "Watch Trailer"
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: s.primary,
          foregroundColor: s.onPrimary,
          disabledBackgroundColor: s.surfaceVariant,
          disabledForegroundColor: s.onSurface.withValues(alpha:0.4),
          minimumSize: const Size.fromHeight(52),
          elevation: 0,
          textStyle: textTheme.labelLarge,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: s.primary,
          side: BorderSide(color: s.outline, width: 1.2),
          minimumSize: const Size.fromHeight(52),
          textStyle: textTheme.labelLarge,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: s.primary,
          textStyle: textTheme.labelLarge,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: s.onSurface,
          backgroundColor: s.surface,
          hoverColor: s.primary.withValues(alpha:0.1),
        ),
      ),
      iconTheme: IconThemeData(color: s.onSurface, size: 22),

      // ---------------- Inputs (search bar) ----------------
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: s.surface,
        hintStyle: textTheme.bodyMedium?.copyWith(color: s.onSurface.withValues(alpha:0.45)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: s.primary, width: 1.5),
        ),
      ),

      // ---------------- Cards (movie posters, sections) ----------------
      cardTheme: CardThemeData(
        color: s.surface,
        surfaceTintColor: Colors.transparent,
        elevation: isDark ? 0 : 2,
        shadowColor: customColors.cardShadow,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.antiAlias,
        margin: EdgeInsets.zero,
      ),

      // ---------------- Chips (genre tags: Action / Sci-Fi / Adventure) ----------------
      chipTheme: ChipThemeData(
        backgroundColor: customColors.chipUnselectedBackground,
        selectedColor: customColors.chipSelectedBackground,
        disabledColor: s.surfaceVariant.withValues(alpha:0.5),
        labelStyle: appTextStyles.chipLabel.copyWith(color: customColors.chipUnselectedText),
        secondaryLabelStyle: appTextStyles.chipLabel.copyWith(color: customColors.chipSelectedText),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        side: BorderSide.none,
        showCheckmark: false,
      ),

      // ---------------- Bottom navigation (Home / Search / Watchlist / Profile) ----------------
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: s.surface,
        indicatorColor: s.primary.withValues(alpha:0.15),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 64,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return appTextStyles.navLabel.copyWith(
            color: selected ? customColors.navSelected : customColors.navUnselected,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? customColors.navSelected : customColors.navUnselected,
            size: 24,
          );
        }),
      ),

      // ---------------- Tabs (Movies/People, Cast/Crew/Trailers/Similar) ----------------
      tabBarTheme: TabBarThemeData(
        labelColor: s.primary,
        unselectedLabelColor: s.onSurface.withValues(alpha:0.5),
        labelStyle: textTheme.labelLarge,
        unselectedLabelStyle: textTheme.labelLarge,
        indicatorColor: s.primary,
        indicatorSize: TabBarIndicatorSize.label,
        dividerColor: customColors.dividerSubtle,
      ),

      // ---------------- Misc ----------------
      dividerTheme: DividerThemeData(color: customColors.dividerSubtle, thickness: 1, space: 1),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: s.primary),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? s.primary : s.onSurface.withValues(alpha:0.6),
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? s.primary.withValues(alpha:0.4) : s.surfaceVariant,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: s.surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: s.surfaceVariant,
        contentTextStyle: textTheme.bodyMedium,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

/// Convenience getters so you don't have to write
/// `Theme.of(context).extension<AppCustomColors>()!` everywhere.
extension ThemeContextX on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get textStyles => Theme.of(this).textTheme;
  AppCustomColors get customColors => Theme.of(this).extension<AppCustomColors>()!;
  AppTextStyles get appTextStyles => Theme.of(this).extension<AppTextStyles>()!;
=======
import 'package:flutter/material.dart';
import 'app_custom_colors.dart';
import 'app_palette.dart';
import 'app_typography.dart';

/// Builds a complete, fully custom [ThemeData] for a given [AppPalette] +
/// [Brightness]. Nothing here uses `ThemeData.from(colorScheme: ...)` or
/// `ColorScheme.fromSeed(...)` — every component theme is set explicitly
/// so the result matches the design pixel-for-pixel rather than whatever
/// Material's generator decides to produce.
class AppTheme {
  AppTheme._();

  static ThemeData light(AppPalette palette) => _build(palette, Brightness.light);
  static ThemeData dark(AppPalette palette) => _build(palette, Brightness.dark);

  static ThemeData _build(AppPalette palette, Brightness brightness) {
    final s = AppPalettes.of(palette, brightness);
    final isDark = brightness == Brightness.dark;

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: s.primary,
      onPrimary: s.onPrimary,
      secondary: s.secondary,
      onSecondary: s.onSecondary,
      tertiary: s.tertiary,
      onTertiary: s.onTertiary,
      error: s.error,
      onError: s.onError,
      surface: s.surface,
      onSurface: s.onSurface,
      surfaceContainerHighest: s.surfaceVariant,
      outline: s.outline,
      shadow: s.shadow,
    );

    final textTheme = AppTypography.buildTextTheme(
      headingColor: s.onBackground,
      bodyColor: s.onSurface.withValues(alpha:0.85),
      mutedColor: s.onSurface.withValues(alpha:0.6),
    );

    final customColors = AppCustomColors.fromSwatch(s, brightness);
    final appTextStyles = AppTextStyles.fromColors(
      headingColor: s.onBackground,
      mutedColor: s.onSurface.withValues(alpha:0.6),
      accentColor: s.primary,
      ratingColor: s.rating,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: s.background,
      canvasColor: s.background,
      fontFamily: kAppFontFamily,
      textTheme: textTheme,
      primaryTextTheme: textTheme,
      splashColor: s.primary.withValues(alpha:0.12),
      highlightColor: s.primary.withValues(alpha:0.08),
      hoverColor: s.primary.withValues(alpha:0.06),
      dividerColor: customColors.dividerSubtle,
      shadowColor: customColors.cardShadow,
      extensions: [customColors, appTextStyles],

      // ---------------- App bar ----------------
      appBarTheme: AppBarTheme(
        backgroundColor: s.background,
        foregroundColor: s.onBackground,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: s.onBackground),
        titleTextStyle: textTheme.headlineSmall,
      ),

      // ---------------- Buttons ----------------
      // Primary filled button — e.g. full-width "Watch Trailer"
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: s.primary,
          foregroundColor: s.onPrimary,
          disabledBackgroundColor: s.surfaceVariant,
          disabledForegroundColor: s.onSurface.withValues(alpha:0.4),
          minimumSize: const Size.fromHeight(52),
          elevation: 0,
          textStyle: textTheme.labelLarge,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: s.primary,
          side: BorderSide(color: s.outline, width: 1.2),
          minimumSize: const Size.fromHeight(52),
          textStyle: textTheme.labelLarge,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: s.primary,
          textStyle: textTheme.labelLarge,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: s.onSurface,
          backgroundColor: s.surface,
          hoverColor: s.primary.withValues(alpha:0.1),
        ),
      ),
      iconTheme: IconThemeData(color: s.onSurface, size: 22),

      // ---------------- Inputs (search bar) ----------------
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: s.surface,
        hintStyle: textTheme.bodyMedium?.copyWith(color: s.onSurface.withValues(alpha:0.45)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: s.primary, width: 1.5),
        ),
      ),

      // ---------------- Cards (movie posters, sections) ----------------
      cardTheme: CardThemeData(
        color: s.surface,
        surfaceTintColor: Colors.transparent,
        elevation: isDark ? 0 : 2,
        shadowColor: customColors.cardShadow,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.antiAlias,
        margin: EdgeInsets.zero,
      ),

      // ---------------- Chips (genre tags: Action / Sci-Fi / Adventure) ----------------
      chipTheme: ChipThemeData(
        backgroundColor: customColors.chipUnselectedBackground,
        selectedColor: customColors.chipSelectedBackground,
        disabledColor: s.surfaceVariant.withValues(alpha:0.5),
        labelStyle: appTextStyles.chipLabel.copyWith(color: customColors.chipUnselectedText),
        secondaryLabelStyle: appTextStyles.chipLabel.copyWith(color: customColors.chipSelectedText),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        side: BorderSide.none,
        showCheckmark: false,
      ),

      // ---------------- Bottom navigation (Home / Search / Watchlist / Profile) ----------------
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: s.surface,
        indicatorColor: s.primary.withValues(alpha:0.15),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 64,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return appTextStyles.navLabel.copyWith(
            color: selected ? customColors.navSelected : customColors.navUnselected,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? customColors.navSelected : customColors.navUnselected,
            size: 24,
          );
        }),
      ),

      // ---------------- Tabs (Movies/People, Cast/Crew/Trailers/Similar) ----------------
      tabBarTheme: TabBarThemeData(
        labelColor: s.primary,
        unselectedLabelColor: s.onSurface.withValues(alpha:0.5),
        labelStyle: textTheme.labelLarge,
        unselectedLabelStyle: textTheme.labelLarge,
        indicatorColor: s.primary,
        indicatorSize: TabBarIndicatorSize.label,
        dividerColor: customColors.dividerSubtle,
      ),

      // ---------------- Misc ----------------
      dividerTheme: DividerThemeData(color: customColors.dividerSubtle, thickness: 1, space: 1),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: s.primary),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? s.primary : s.onSurface.withValues(alpha:0.6),
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? s.primary.withValues(alpha:0.4) : s.surfaceVariant,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: s.surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: s.surfaceVariant,
        contentTextStyle: textTheme.bodyMedium,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

/// Convenience getters so you don't have to write
/// `Theme.of(context).extension<AppCustomColors>()!` everywhere.
extension ThemeContextX on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get textStyles => Theme.of(this).textTheme;
  AppCustomColors get customColors => Theme.of(this).extension<AppCustomColors>()!;
  AppTextStyles get appTextStyles => Theme.of(this).extension<AppTextStyles>()!;
>>>>>>> origin/main
}