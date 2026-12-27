<<<<<<< HEAD
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app_palette.dart';
import 'app_theme.dart';

/// Which color palette is currently active (Ocean Teal, Sunset Amber, ...).
final appPaletteProvider = NotifierProvider<AppPaletteNotifier, AppPalette>(
  AppPaletteNotifier.new,
);

class AppPaletteNotifier extends Notifier<AppPalette> {
  @override
  AppPalette build() => AppPalette.oceanTeal;

  void setPalette(AppPalette palette) => state = palette;
}

/// Whether the app is in light, dark, or system mode.
final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ThemeMode.dark;

  void setThemeMode(ThemeMode mode) => state = mode;

  void toggle() {
    state = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
  }
}

/// The fully-built light ThemeData for the currently selected palette.
/// Recomputes automatically whenever [appPaletteProvider] changes.
final lightThemeDataProvider = Provider<ThemeData>((ref) {
  final palette = ref.watch(appPaletteProvider);
  return AppTheme.light(palette);
});

/// The fully-built dark ThemeData for the currently selected palette.
final darkThemeDataProvider = Provider<ThemeData>((ref) {
  final palette = ref.watch(appPaletteProvider);
  return AppTheme.dark(palette);
});

/// Convenience: the ThemeData that is actually visible right now, taking
/// the current [themeModeProvider] value into account. Handy for widgets
/// that need "the active theme" without caring whether it's light or dark.
final activeThemeDataProvider = Provider<ThemeData>((ref) {
  final mode = ref.watch(themeModeProvider);
  final brightness = mode == ThemeMode.light
      ? Brightness.light
      : mode == ThemeMode.dark
          ? Brightness.dark
          : WidgetsBinding.instance.platformDispatcher.platformBrightness;
  return brightness == Brightness.dark
      ? ref.watch(darkThemeDataProvider)
      : ref.watch(lightThemeDataProvider);
=======
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app_palette.dart';
import 'app_theme.dart';

/// Which color palette is currently active (Ocean Teal, Sunset Amber, ...).
final appPaletteProvider = NotifierProvider<AppPaletteNotifier, AppPalette>(
  AppPaletteNotifier.new,
);

class AppPaletteNotifier extends Notifier<AppPalette> {
  @override
  AppPalette build() => AppPalette.oceanTeal;

  void setPalette(AppPalette palette) => state = palette;
}

/// Whether the app is in light, dark, or system mode.
final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ThemeMode.dark;

  void setThemeMode(ThemeMode mode) => state = mode;

  void toggle() {
    state = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
  }
}

/// The fully-built light ThemeData for the currently selected palette.
/// Recomputes automatically whenever [appPaletteProvider] changes.
final lightThemeDataProvider = Provider<ThemeData>((ref) {
  final palette = ref.watch(appPaletteProvider);
  return AppTheme.light(palette);
});

/// The fully-built dark ThemeData for the currently selected palette.
final darkThemeDataProvider = Provider<ThemeData>((ref) {
  final palette = ref.watch(appPaletteProvider);
  return AppTheme.dark(palette);
});

/// Convenience: the ThemeData that is actually visible right now, taking
/// the current [themeModeProvider] value into account. Handy for widgets
/// that need "the active theme" without caring whether it's light or dark.
final activeThemeDataProvider = Provider<ThemeData>((ref) {
  final mode = ref.watch(themeModeProvider);
  final brightness = mode == ThemeMode.light
      ? Brightness.light
      : mode == ThemeMode.dark
          ? Brightness.dark
          : WidgetsBinding.instance.platformDispatcher.platformBrightness;
  return brightness == Brightness.dark
      ? ref.watch(darkThemeDataProvider)
      : ref.watch(lightThemeDataProvider);
>>>>>>> origin/main
});