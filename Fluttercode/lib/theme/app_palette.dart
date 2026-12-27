<<<<<<< HEAD
import 'package:flutter/material.dart';

/// All available color palettes in the app.
/// Add a new value here + entries in [AppPalettes.dark]/[AppPalettes.light]
/// to introduce a new theme option.
enum AppPalette {
  oceanTeal,
  sunsetAmber,
  crimsonNoir,
  emeraldReel,
}

extension AppPaletteLabel on AppPalette {
  String get label {
    switch (this) {
      case AppPalette.oceanTeal:
        return 'Ocean Teal';
      case AppPalette.sunsetAmber:
        return 'Sunset Amber';
      case AppPalette.crimsonNoir:
        return 'Crimson Noir';
      case AppPalette.emeraldReel:
        return 'Emerald Reel';
    }
  }

  /// A small representative color used for palette-picker swatches (dark variant).
  Color get previewColor => AppPalettes.dark[this]!.primary;
}

/// Raw, hand-picked colors for one palette in one brightness.
/// This is the single source of truth every ColorScheme / component
/// theme is derived from — nothing here comes from Flutter's built-in
/// Material seed-color generator.
@immutable
class PaletteSwatch {
  final Color primary;
  final Color onPrimary;
  final Color secondary;
  final Color onSecondary;
  final Color tertiary;
  final Color onTertiary;
  final Color background;
  final Color surface;
  final Color surfaceVariant;
  final Color onBackground;
  final Color onSurface;
  final Color outline;
  final Color error;
  final Color onError;
  final Color success;
  final Color rating;
  final Color bookmark;
  final Color shadow;

  const PaletteSwatch({
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.onSecondary,
    required this.tertiary,
    required this.onTertiary,
    required this.background,
    required this.surface,
    required this.surfaceVariant,
    required this.onBackground,
    required this.onSurface,
    required this.outline,
    required this.error,
    required this.onError,
    required this.success,
    required this.rating,
    required this.bookmark,
    required this.shadow,
  });
}

class AppPalettes {
  AppPalettes._();

  // ---------------------------------------------------------------------
  // DARK variants
  // ---------------------------------------------------------------------
  static const Map<AppPalette, PaletteSwatch> dark = {
    AppPalette.oceanTeal: PaletteSwatch(
      primary: Color(0xFF3EC6B0),
      onPrimary: Color(0xFF00251F),
      secondary: Color(0xFF4A7FC1),
      onSecondary: Color(0xFF001B33),
      tertiary: Color(0xFF7FB8E0),
      onTertiary: Color(0xFF001B33),
      background: Color(0xFF0A1220),
      surface: Color(0xFF101A2E),
      surfaceVariant: Color(0xFF17233B),
      onBackground: Color(0xFFE7ECF3),
      onSurface: Color(0xFFE7ECF3),
      outline: Color(0xFF2C3B57),
      error: Color(0xFFE5484D),
      onError: Color(0xFF2B0006),
      success: Color(0xFF4CC38A),
      rating: Color(0xFFF5C518),
      bookmark: Color(0xFF3EC6B0),
      shadow: Color(0xFF000000),
    ),
    AppPalette.sunsetAmber: PaletteSwatch(
      primary: Color(0xFFE8A33D),
      onPrimary: Color(0xFF2B1900),
      secondary: Color(0xFFC1544A),
      onSecondary: Color(0xFF2B0805),
      tertiary: Color(0xFFF2C879),
      onTertiary: Color(0xFF2B1900),
      background: Color(0xFF1C130A),
      surface: Color(0xFF241A0F),
      surfaceVariant: Color(0xFF302213),
      onBackground: Color(0xFFF3E9DA),
      onSurface: Color(0xFFF3E9DA),
      outline: Color(0xFF4A3A24),
      error: Color(0xFFE5484D),
      onError: Color(0xFF2B0006),
      success: Color(0xFF4CC38A),
      rating: Color(0xFFF5C518),
      bookmark: Color(0xFFE8A33D),
      shadow: Color(0xFF000000),
    ),
    AppPalette.crimsonNoir: PaletteSwatch(
      primary: Color(0xFFD64550),
      onPrimary: Color(0xFF2B0006),
      secondary: Color(0xFF8E2A3B),
      onSecondary: Color(0xFF2B0006),
      tertiary: Color(0xFFF2909B),
      onTertiary: Color(0xFF2B0006),
      background: Color(0xFF170B0D),
      surface: Color(0xFF201113),
      surfaceVariant: Color(0xFF2B181B),
      onBackground: Color(0xFFF3E3E5),
      onSurface: Color(0xFFF3E3E5),
      outline: Color(0xFF4A2429),
      error: Color(0xFFFF6B6B),
      onError: Color(0xFF2B0006),
      success: Color(0xFF4CC38A),
      rating: Color(0xFFF5C518),
      bookmark: Color(0xFFD64550),
      shadow: Color(0xFF000000),
    ),
    AppPalette.emeraldReel: PaletteSwatch(
      primary: Color(0xFF2FBF71),
      onPrimary: Color(0xFF00210F),
      secondary: Color(0xFF1E8F5E),
      onSecondary: Color(0xFF00210F),
      tertiary: Color(0xFF8DE3B0),
      onTertiary: Color(0xFF00210F),
      background: Color(0xFF081713),
      surface: Color(0xFF0F221B),
      surfaceVariant: Color(0xFF163024),
      onBackground: Color(0xFFE3F3EA),
      onSurface: Color(0xFFE3F3EA),
      outline: Color(0xFF244639),
      error: Color(0xFFE5484D),
      onError: Color(0xFF2B0006),
      success: Color(0xFF4CC38A),
      rating: Color(0xFFF5C518),
      bookmark: Color(0xFF2FBF71),
      shadow: Color(0xFF000000),
    ),
  };

  // ---------------------------------------------------------------------
  // LIGHT variants
  // ---------------------------------------------------------------------
  static const Map<AppPalette, PaletteSwatch> light = {
    AppPalette.oceanTeal: PaletteSwatch(
      primary: Color(0xFF1E9E8B),
      onPrimary: Color(0xFFFFFFFF),
      secondary: Color(0xFF2F5FA0),
      onSecondary: Color(0xFFFFFFFF),
      tertiary: Color(0xFF4C90C4),
      onTertiary: Color(0xFFFFFFFF),
      background: Color(0xFFFFFFFF),
      surface: Color(0xFFF4F7FB),
      surfaceVariant: Color(0xFFE7EDF5),
      onBackground: Color(0xFF10151F),
      onSurface: Color(0xFF10151F),
      outline: Color(0xFFCBD5E3),
      error: Color(0xFFD9363E),
      onError: Color(0xFFFFFFFF),
      success: Color(0xFF1E9E5C),
      rating: Color(0xFFB8860B),
      bookmark: Color(0xFF1E9E8B),
      shadow: Color(0xFF9AA5B4),
    ),
    AppPalette.sunsetAmber: PaletteSwatch(
      primary: Color(0xFFC97F1B),
      onPrimary: Color(0xFFFFFFFF),
      secondary: Color(0xFFA23F37),
      onSecondary: Color(0xFFFFFFFF),
      tertiary: Color(0xFFCB9A45),
      onTertiary: Color(0xFFFFFFFF),
      background: Color(0xFFFFFDF9),
      surface: Color(0xFFFBF3E8),
      surfaceVariant: Color(0xFFF2E3CC),
      onBackground: Color(0xFF1F160A),
      onSurface: Color(0xFF1F160A),
      outline: Color(0xFFDFCBA8),
      error: Color(0xFFD9363E),
      onError: Color(0xFFFFFFFF),
      success: Color(0xFF1E9E5C),
      rating: Color(0xFFB8860B),
      bookmark: Color(0xFFC97F1B),
      shadow: Color(0xFFB4A48C),
    ),
    AppPalette.crimsonNoir: PaletteSwatch(
      primary: Color(0xFFB8323C),
      onPrimary: Color(0xFFFFFFFF),
      secondary: Color(0xFF6E1F2B),
      onSecondary: Color(0xFFFFFFFF),
      tertiary: Color(0xFFC96570),
      onTertiary: Color(0xFFFFFFFF),
      background: Color(0xFFFFFAFA),
      surface: Color(0xFFF7EBEC),
      surfaceVariant: Color(0xFFEDD6D8),
      onBackground: Color(0xFF1F0F11),
      onSurface: Color(0xFF1F0F11),
      outline: Color(0xFFE0C3C5),
      error: Color(0xFFD9363E),
      onError: Color(0xFFFFFFFF),
      success: Color(0xFF1E9E5C),
      rating: Color(0xFFB8860B),
      bookmark: Color(0xFFB8323C),
      shadow: Color(0xFFB49298),
    ),
    AppPalette.emeraldReel: PaletteSwatch(
      primary: Color(0xFF1E9E5C),
      onPrimary: Color(0xFFFFFFFF),
      secondary: Color(0xFF17754A),
      onSecondary: Color(0xFFFFFFFF),
      tertiary: Color(0xFF5FBE8C),
      onTertiary: Color(0xFFFFFFFF),
      background: Color(0xFFFAFFFC),
      surface: Color(0xFFEAF6EF),
      surfaceVariant: Color(0xFFD6EBDE),
      onBackground: Color(0xFF0C1C14),
      onSurface: Color(0xFF0C1C14),
      outline: Color(0xFFC4DED0),
      error: Color(0xFFD9363E),
      onError: Color(0xFFFFFFFF),
      success: Color(0xFF1E9E5C),
      rating: Color(0xFFB8860B),
      bookmark: Color(0xFF1E9E5C),
      shadow: Color(0xFFA9C7B7),
    ),
  };

  static PaletteSwatch of(AppPalette palette, Brightness brightness) {
    return brightness == Brightness.dark ? dark[palette]! : light[palette]!;
  }
=======
import 'package:flutter/material.dart';

/// All available color palettes in the app.
/// Add a new value here + entries in [AppPalettes.dark]/[AppPalettes.light]
/// to introduce a new theme option.
enum AppPalette {
  oceanTeal,
  sunsetAmber,
  crimsonNoir,
  emeraldReel,
}

extension AppPaletteLabel on AppPalette {
  String get label {
    switch (this) {
      case AppPalette.oceanTeal:
        return 'Ocean Teal';
      case AppPalette.sunsetAmber:
        return 'Sunset Amber';
      case AppPalette.crimsonNoir:
        return 'Crimson Noir';
      case AppPalette.emeraldReel:
        return 'Emerald Reel';
    }
  }

  /// A small representative color used for palette-picker swatches (dark variant).
  Color get previewColor => AppPalettes.dark[this]!.primary;
}

/// Raw, hand-picked colors for one palette in one brightness.
/// This is the single source of truth every ColorScheme / component
/// theme is derived from — nothing here comes from Flutter's built-in
/// Material seed-color generator.
@immutable
class PaletteSwatch {
  final Color primary;
  final Color onPrimary;
  final Color secondary;
  final Color onSecondary;
  final Color tertiary;
  final Color onTertiary;
  final Color background;
  final Color surface;
  final Color surfaceVariant;
  final Color onBackground;
  final Color onSurface;
  final Color outline;
  final Color error;
  final Color onError;
  final Color success;
  final Color rating;
  final Color bookmark;
  final Color shadow;

  const PaletteSwatch({
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.onSecondary,
    required this.tertiary,
    required this.onTertiary,
    required this.background,
    required this.surface,
    required this.surfaceVariant,
    required this.onBackground,
    required this.onSurface,
    required this.outline,
    required this.error,
    required this.onError,
    required this.success,
    required this.rating,
    required this.bookmark,
    required this.shadow,
  });
}

class AppPalettes {
  AppPalettes._();

  // ---------------------------------------------------------------------
  // DARK variants
  // ---------------------------------------------------------------------
  static const Map<AppPalette, PaletteSwatch> dark = {
    AppPalette.oceanTeal: PaletteSwatch(
      primary: Color(0xFF3EC6B0),
      onPrimary: Color(0xFF00251F),
      secondary: Color(0xFF4A7FC1),
      onSecondary: Color(0xFF001B33),
      tertiary: Color(0xFF7FB8E0),
      onTertiary: Color(0xFF001B33),
      background: Color(0xFF0A1220),
      surface: Color(0xFF101A2E),
      surfaceVariant: Color(0xFF17233B),
      onBackground: Color(0xFFE7ECF3),
      onSurface: Color(0xFFE7ECF3),
      outline: Color(0xFF2C3B57),
      error: Color(0xFFE5484D),
      onError: Color(0xFF2B0006),
      success: Color(0xFF4CC38A),
      rating: Color(0xFFF5C518),
      bookmark: Color(0xFF3EC6B0),
      shadow: Color(0xFF000000),
    ),
    AppPalette.sunsetAmber: PaletteSwatch(
      primary: Color(0xFFE8A33D),
      onPrimary: Color(0xFF2B1900),
      secondary: Color(0xFFC1544A),
      onSecondary: Color(0xFF2B0805),
      tertiary: Color(0xFFF2C879),
      onTertiary: Color(0xFF2B1900),
      background: Color(0xFF1C130A),
      surface: Color(0xFF241A0F),
      surfaceVariant: Color(0xFF302213),
      onBackground: Color(0xFFF3E9DA),
      onSurface: Color(0xFFF3E9DA),
      outline: Color(0xFF4A3A24),
      error: Color(0xFFE5484D),
      onError: Color(0xFF2B0006),
      success: Color(0xFF4CC38A),
      rating: Color(0xFFF5C518),
      bookmark: Color(0xFFE8A33D),
      shadow: Color(0xFF000000),
    ),
    AppPalette.crimsonNoir: PaletteSwatch(
      primary: Color(0xFFD64550),
      onPrimary: Color(0xFF2B0006),
      secondary: Color(0xFF8E2A3B),
      onSecondary: Color(0xFF2B0006),
      tertiary: Color(0xFFF2909B),
      onTertiary: Color(0xFF2B0006),
      background: Color(0xFF170B0D),
      surface: Color(0xFF201113),
      surfaceVariant: Color(0xFF2B181B),
      onBackground: Color(0xFFF3E3E5),
      onSurface: Color(0xFFF3E3E5),
      outline: Color(0xFF4A2429),
      error: Color(0xFFFF6B6B),
      onError: Color(0xFF2B0006),
      success: Color(0xFF4CC38A),
      rating: Color(0xFFF5C518),
      bookmark: Color(0xFFD64550),
      shadow: Color(0xFF000000),
    ),
    AppPalette.emeraldReel: PaletteSwatch(
      primary: Color(0xFF2FBF71),
      onPrimary: Color(0xFF00210F),
      secondary: Color(0xFF1E8F5E),
      onSecondary: Color(0xFF00210F),
      tertiary: Color(0xFF8DE3B0),
      onTertiary: Color(0xFF00210F),
      background: Color(0xFF081713),
      surface: Color(0xFF0F221B),
      surfaceVariant: Color(0xFF163024),
      onBackground: Color(0xFFE3F3EA),
      onSurface: Color(0xFFE3F3EA),
      outline: Color(0xFF244639),
      error: Color(0xFFE5484D),
      onError: Color(0xFF2B0006),
      success: Color(0xFF4CC38A),
      rating: Color(0xFFF5C518),
      bookmark: Color(0xFF2FBF71),
      shadow: Color(0xFF000000),
    ),
  };

  // ---------------------------------------------------------------------
  // LIGHT variants
  // ---------------------------------------------------------------------
  static const Map<AppPalette, PaletteSwatch> light = {
    AppPalette.oceanTeal: PaletteSwatch(
      primary: Color(0xFF1E9E8B),
      onPrimary: Color(0xFFFFFFFF),
      secondary: Color(0xFF2F5FA0),
      onSecondary: Color(0xFFFFFFFF),
      tertiary: Color(0xFF4C90C4),
      onTertiary: Color(0xFFFFFFFF),
      background: Color(0xFFFFFFFF),
      surface: Color(0xFFF4F7FB),
      surfaceVariant: Color(0xFFE7EDF5),
      onBackground: Color(0xFF10151F),
      onSurface: Color(0xFF10151F),
      outline: Color(0xFFCBD5E3),
      error: Color(0xFFD9363E),
      onError: Color(0xFFFFFFFF),
      success: Color(0xFF1E9E5C),
      rating: Color(0xFFB8860B),
      bookmark: Color(0xFF1E9E8B),
      shadow: Color(0xFF9AA5B4),
    ),
    AppPalette.sunsetAmber: PaletteSwatch(
      primary: Color(0xFFC97F1B),
      onPrimary: Color(0xFFFFFFFF),
      secondary: Color(0xFFA23F37),
      onSecondary: Color(0xFFFFFFFF),
      tertiary: Color(0xFFCB9A45),
      onTertiary: Color(0xFFFFFFFF),
      background: Color(0xFFFFFDF9),
      surface: Color(0xFFFBF3E8),
      surfaceVariant: Color(0xFFF2E3CC),
      onBackground: Color(0xFF1F160A),
      onSurface: Color(0xFF1F160A),
      outline: Color(0xFFDFCBA8),
      error: Color(0xFFD9363E),
      onError: Color(0xFFFFFFFF),
      success: Color(0xFF1E9E5C),
      rating: Color(0xFFB8860B),
      bookmark: Color(0xFFC97F1B),
      shadow: Color(0xFFB4A48C),
    ),
    AppPalette.crimsonNoir: PaletteSwatch(
      primary: Color(0xFFB8323C),
      onPrimary: Color(0xFFFFFFFF),
      secondary: Color(0xFF6E1F2B),
      onSecondary: Color(0xFFFFFFFF),
      tertiary: Color(0xFFC96570),
      onTertiary: Color(0xFFFFFFFF),
      background: Color(0xFFFFFAFA),
      surface: Color(0xFFF7EBEC),
      surfaceVariant: Color(0xFFEDD6D8),
      onBackground: Color(0xFF1F0F11),
      onSurface: Color(0xFF1F0F11),
      outline: Color(0xFFE0C3C5),
      error: Color(0xFFD9363E),
      onError: Color(0xFFFFFFFF),
      success: Color(0xFF1E9E5C),
      rating: Color(0xFFB8860B),
      bookmark: Color(0xFFB8323C),
      shadow: Color(0xFFB49298),
    ),
    AppPalette.emeraldReel: PaletteSwatch(
      primary: Color(0xFF1E9E5C),
      onPrimary: Color(0xFFFFFFFF),
      secondary: Color(0xFF17754A),
      onSecondary: Color(0xFFFFFFFF),
      tertiary: Color(0xFF5FBE8C),
      onTertiary: Color(0xFFFFFFFF),
      background: Color(0xFFFAFFFC),
      surface: Color(0xFFEAF6EF),
      surfaceVariant: Color(0xFFD6EBDE),
      onBackground: Color(0xFF0C1C14),
      onSurface: Color(0xFF0C1C14),
      outline: Color(0xFFC4DED0),
      error: Color(0xFFD9363E),
      onError: Color(0xFFFFFFFF),
      success: Color(0xFF1E9E5C),
      rating: Color(0xFFB8860B),
      bookmark: Color(0xFF1E9E5C),
      shadow: Color(0xFFA9C7B7),
    ),
  };

  static PaletteSwatch of(AppPalette palette, Brightness brightness) {
    return brightness == Brightness.dark ? dark[palette]! : light[palette]!;
  }
>>>>>>> origin/main
}