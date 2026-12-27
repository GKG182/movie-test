<<<<<<< HEAD
import 'package:flutter/material.dart';
import 'app_palette.dart';

/// Semantic colors the design uses that don't map cleanly onto Flutter's
/// built-in [ColorScheme] (rating stars, bookmark icon, poster gradient
/// overlays, genre chips, bottom-nav indicator, etc).
///
/// Registered as a [ThemeExtension] so it flows through `Theme.of(context)`
/// exactly like any built-in theme property, and animates automatically
/// on theme/palette changes.
@immutable
class AppCustomColors extends ThemeExtension<AppCustomColors> {
  final Color ratingStar;
  final Color bookmarkActive;
  final Color bookmarkInactive;
  final Color badgeBackground;
  final Color badgeText;
  final Color posterOverlayStart;
  final Color posterOverlayEnd;
  final Color chipSelectedBackground;
  final Color chipSelectedText;
  final Color chipUnselectedBackground;
  final Color chipUnselectedText;
  final Color cardShadow;
  final Color dividerSubtle;
  final Color navSelected;
  final Color navUnselected;
  final Color success;
  final Color posterPlaceholder;
  final List<Color> brandGradient;

  const AppCustomColors({
    required this.ratingStar,
    required this.bookmarkActive,
    required this.bookmarkInactive,
    required this.badgeBackground,
    required this.badgeText,
    required this.posterOverlayStart,
    required this.posterOverlayEnd,
    required this.chipSelectedBackground,
    required this.chipSelectedText,
    required this.chipUnselectedBackground,
    required this.chipUnselectedText,
    required this.cardShadow,
    required this.dividerSubtle,
    required this.navSelected,
    required this.navUnselected,
    required this.success,
    required this.posterPlaceholder,
    required this.brandGradient,
  });

  /// Derives every custom color from the same [PaletteSwatch] used to build
  /// the rest of the theme, so a single source of truth drives everything.
  factory AppCustomColors.fromSwatch(PaletteSwatch s, Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    return AppCustomColors(
      ratingStar: s.rating,
      bookmarkActive: s.bookmark,
      bookmarkInactive: s.onSurface.withValues(alpha:isDark ? 0.40 : 0.35),
      badgeBackground: s.surfaceVariant,
      badgeText: s.onSurface,
      posterOverlayStart: Colors.transparent,
      posterOverlayEnd: s.background.withValues(alpha:0.92),
      chipSelectedBackground: s.primary,
      chipSelectedText: s.onPrimary,
      chipUnselectedBackground: s.surfaceVariant,
      chipUnselectedText: s.onSurface.withValues(alpha:0.7),
      cardShadow: s.shadow.withValues(alpha:isDark ? 0.5 : 0.15),
      dividerSubtle: s.outline.withValues(alpha:0.5),
      navSelected: s.primary,
      navUnselected: s.onSurface.withValues(alpha:0.5),
      success: s.success,
      posterPlaceholder: s.surfaceVariant,
      brandGradient: [s.primary, s.secondary],
    );
  }

  @override
  AppCustomColors copyWith({
    Color? ratingStar,
    Color? bookmarkActive,
    Color? bookmarkInactive,
    Color? badgeBackground,
    Color? badgeText,
    Color? posterOverlayStart,
    Color? posterOverlayEnd,
    Color? chipSelectedBackground,
    Color? chipSelectedText,
    Color? chipUnselectedBackground,
    Color? chipUnselectedText,
    Color? cardShadow,
    Color? dividerSubtle,
    Color? navSelected,
    Color? navUnselected,
    Color? success,
    Color? posterPlaceholder,
    List<Color>? brandGradient,
  }) {
    return AppCustomColors(
      ratingStar: ratingStar ?? this.ratingStar,
      bookmarkActive: bookmarkActive ?? this.bookmarkActive,
      bookmarkInactive: bookmarkInactive ?? this.bookmarkInactive,
      badgeBackground: badgeBackground ?? this.badgeBackground,
      badgeText: badgeText ?? this.badgeText,
      posterOverlayStart: posterOverlayStart ?? this.posterOverlayStart,
      posterOverlayEnd: posterOverlayEnd ?? this.posterOverlayEnd,
      chipSelectedBackground: chipSelectedBackground ?? this.chipSelectedBackground,
      chipSelectedText: chipSelectedText ?? this.chipSelectedText,
      chipUnselectedBackground: chipUnselectedBackground ?? this.chipUnselectedBackground,
      chipUnselectedText: chipUnselectedText ?? this.chipUnselectedText,
      cardShadow: cardShadow ?? this.cardShadow,
      dividerSubtle: dividerSubtle ?? this.dividerSubtle,
      navSelected: navSelected ?? this.navSelected,
      navUnselected: navUnselected ?? this.navUnselected,
      success: success ?? this.success,
      posterPlaceholder: posterPlaceholder ?? this.posterPlaceholder,
      brandGradient: brandGradient ?? this.brandGradient,
    );
  }

  @override
  AppCustomColors lerp(ThemeExtension<AppCustomColors>? other, double t) {
    if (other is! AppCustomColors) return this;
    return AppCustomColors(
      ratingStar: Color.lerp(ratingStar, other.ratingStar, t)!,
      bookmarkActive: Color.lerp(bookmarkActive, other.bookmarkActive, t)!,
      bookmarkInactive: Color.lerp(bookmarkInactive, other.bookmarkInactive, t)!,
      badgeBackground: Color.lerp(badgeBackground, other.badgeBackground, t)!,
      badgeText: Color.lerp(badgeText, other.badgeText, t)!,
      posterOverlayStart: Color.lerp(posterOverlayStart, other.posterOverlayStart, t)!,
      posterOverlayEnd: Color.lerp(posterOverlayEnd, other.posterOverlayEnd, t)!,
      chipSelectedBackground: Color.lerp(chipSelectedBackground, other.chipSelectedBackground, t)!,
      chipSelectedText: Color.lerp(chipSelectedText, other.chipSelectedText, t)!,
      chipUnselectedBackground: Color.lerp(chipUnselectedBackground, other.chipUnselectedBackground, t)!,
      chipUnselectedText: Color.lerp(chipUnselectedText, other.chipUnselectedText, t)!,
      cardShadow: Color.lerp(cardShadow, other.cardShadow, t)!,
      dividerSubtle: Color.lerp(dividerSubtle, other.dividerSubtle, t)!,
      navSelected: Color.lerp(navSelected, other.navSelected, t)!,
      navUnselected: Color.lerp(navUnselected, other.navUnselected, t)!,
      success: Color.lerp(success, other.success, t)!,
      posterPlaceholder: Color.lerp(posterPlaceholder, other.posterPlaceholder, t)!,
      brandGradient: [
        Color.lerp(brandGradient[0], other.brandGradient[0], t)!,
        Color.lerp(brandGradient[1], other.brandGradient[1], t)!,
      ],
    );
  }
=======
import 'package:flutter/material.dart';
import 'app_palette.dart';

/// Semantic colors the design uses that don't map cleanly onto Flutter's
/// built-in [ColorScheme] (rating stars, bookmark icon, poster gradient
/// overlays, genre chips, bottom-nav indicator, etc).
///
/// Registered as a [ThemeExtension] so it flows through `Theme.of(context)`
/// exactly like any built-in theme property, and animates automatically
/// on theme/palette changes.
@immutable
class AppCustomColors extends ThemeExtension<AppCustomColors> {
  final Color ratingStar;
  final Color bookmarkActive;
  final Color bookmarkInactive;
  final Color badgeBackground;
  final Color badgeText;
  final Color posterOverlayStart;
  final Color posterOverlayEnd;
  final Color chipSelectedBackground;
  final Color chipSelectedText;
  final Color chipUnselectedBackground;
  final Color chipUnselectedText;
  final Color cardShadow;
  final Color dividerSubtle;
  final Color navSelected;
  final Color navUnselected;
  final Color success;
  final Color posterPlaceholder;
  final List<Color> brandGradient;

  const AppCustomColors({
    required this.ratingStar,
    required this.bookmarkActive,
    required this.bookmarkInactive,
    required this.badgeBackground,
    required this.badgeText,
    required this.posterOverlayStart,
    required this.posterOverlayEnd,
    required this.chipSelectedBackground,
    required this.chipSelectedText,
    required this.chipUnselectedBackground,
    required this.chipUnselectedText,
    required this.cardShadow,
    required this.dividerSubtle,
    required this.navSelected,
    required this.navUnselected,
    required this.success,
    required this.posterPlaceholder,
    required this.brandGradient,
  });

  /// Derives every custom color from the same [PaletteSwatch] used to build
  /// the rest of the theme, so a single source of truth drives everything.
  factory AppCustomColors.fromSwatch(PaletteSwatch s, Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    return AppCustomColors(
      ratingStar: s.rating,
      bookmarkActive: s.bookmark,
      bookmarkInactive: s.onSurface.withValues(alpha:isDark ? 0.40 : 0.35),
      badgeBackground: s.surfaceVariant,
      badgeText: s.onSurface,
      posterOverlayStart: Colors.transparent,
      posterOverlayEnd: s.background.withValues(alpha:0.92),
      chipSelectedBackground: s.primary,
      chipSelectedText: s.onPrimary,
      chipUnselectedBackground: s.surfaceVariant,
      chipUnselectedText: s.onSurface.withValues(alpha:0.7),
      cardShadow: s.shadow.withValues(alpha:isDark ? 0.5 : 0.15),
      dividerSubtle: s.outline.withValues(alpha:0.5),
      navSelected: s.primary,
      navUnselected: s.onSurface.withValues(alpha:0.5),
      success: s.success,
      posterPlaceholder: s.surfaceVariant,
      brandGradient: [s.primary, s.secondary],
    );
  }

  @override
  AppCustomColors copyWith({
    Color? ratingStar,
    Color? bookmarkActive,
    Color? bookmarkInactive,
    Color? badgeBackground,
    Color? badgeText,
    Color? posterOverlayStart,
    Color? posterOverlayEnd,
    Color? chipSelectedBackground,
    Color? chipSelectedText,
    Color? chipUnselectedBackground,
    Color? chipUnselectedText,
    Color? cardShadow,
    Color? dividerSubtle,
    Color? navSelected,
    Color? navUnselected,
    Color? success,
    Color? posterPlaceholder,
    List<Color>? brandGradient,
  }) {
    return AppCustomColors(
      ratingStar: ratingStar ?? this.ratingStar,
      bookmarkActive: bookmarkActive ?? this.bookmarkActive,
      bookmarkInactive: bookmarkInactive ?? this.bookmarkInactive,
      badgeBackground: badgeBackground ?? this.badgeBackground,
      badgeText: badgeText ?? this.badgeText,
      posterOverlayStart: posterOverlayStart ?? this.posterOverlayStart,
      posterOverlayEnd: posterOverlayEnd ?? this.posterOverlayEnd,
      chipSelectedBackground: chipSelectedBackground ?? this.chipSelectedBackground,
      chipSelectedText: chipSelectedText ?? this.chipSelectedText,
      chipUnselectedBackground: chipUnselectedBackground ?? this.chipUnselectedBackground,
      chipUnselectedText: chipUnselectedText ?? this.chipUnselectedText,
      cardShadow: cardShadow ?? this.cardShadow,
      dividerSubtle: dividerSubtle ?? this.dividerSubtle,
      navSelected: navSelected ?? this.navSelected,
      navUnselected: navUnselected ?? this.navUnselected,
      success: success ?? this.success,
      posterPlaceholder: posterPlaceholder ?? this.posterPlaceholder,
      brandGradient: brandGradient ?? this.brandGradient,
    );
  }

  @override
  AppCustomColors lerp(ThemeExtension<AppCustomColors>? other, double t) {
    if (other is! AppCustomColors) return this;
    return AppCustomColors(
      ratingStar: Color.lerp(ratingStar, other.ratingStar, t)!,
      bookmarkActive: Color.lerp(bookmarkActive, other.bookmarkActive, t)!,
      bookmarkInactive: Color.lerp(bookmarkInactive, other.bookmarkInactive, t)!,
      badgeBackground: Color.lerp(badgeBackground, other.badgeBackground, t)!,
      badgeText: Color.lerp(badgeText, other.badgeText, t)!,
      posterOverlayStart: Color.lerp(posterOverlayStart, other.posterOverlayStart, t)!,
      posterOverlayEnd: Color.lerp(posterOverlayEnd, other.posterOverlayEnd, t)!,
      chipSelectedBackground: Color.lerp(chipSelectedBackground, other.chipSelectedBackground, t)!,
      chipSelectedText: Color.lerp(chipSelectedText, other.chipSelectedText, t)!,
      chipUnselectedBackground: Color.lerp(chipUnselectedBackground, other.chipUnselectedBackground, t)!,
      chipUnselectedText: Color.lerp(chipUnselectedText, other.chipUnselectedText, t)!,
      cardShadow: Color.lerp(cardShadow, other.cardShadow, t)!,
      dividerSubtle: Color.lerp(dividerSubtle, other.dividerSubtle, t)!,
      navSelected: Color.lerp(navSelected, other.navSelected, t)!,
      navUnselected: Color.lerp(navUnselected, other.navUnselected, t)!,
      success: Color.lerp(success, other.success, t)!,
      posterPlaceholder: Color.lerp(posterPlaceholder, other.posterPlaceholder, t)!,
      brandGradient: [
        Color.lerp(brandGradient[0], other.brandGradient[0], t)!,
        Color.lerp(brandGradient[1], other.brandGradient[1], t)!,
      ],
    );
  }
>>>>>>> origin/main
}