<<<<<<< HEAD
import 'package:flutter/material.dart';

/// Name of the font family as registered in pubspec.yaml.
/// This is a LOCAL asset font — no `google_fonts` or any other
/// pub.dev package is used to load it. See README.md for how to
/// add the .ttf files under assets/fonts/Poppins/.
const String kAppFontFamily = 'Poppins';

/// Central place that builds the full [TextTheme] for a given color pair
/// (body color + heading color). Every style is defined explicitly —
/// nothing here falls back to Flutter's default Material type scale.
class AppTypography {
  AppTypography._();

  static TextTheme buildTextTheme({
    required Color headingColor,
    required Color bodyColor,
    required Color mutedColor,
  }) {
    TextStyle base(
      double size,
      FontWeight weight,
      Color color, {
      double? height,
      double? letterSpacing,
    }) {
      return TextStyle(
        fontFamily: kAppFontFamily,
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );
    }

    return TextTheme(
      // Big splash / hero text, e.g. "MOVIE EXPLORER"
      displayLarge: base(40, FontWeight.w700, headingColor, height: 1.1, letterSpacing: -0.5),
      displayMedium: base(32, FontWeight.w700, headingColor, height: 1.15, letterSpacing: -0.5),
      displaySmall: base(28, FontWeight.w600, headingColor, height: 1.2),

      // Section headers, e.g. "Popular Movies", "Top Rated Movies"
      headlineLarge: base(24, FontWeight.w600, headingColor, height: 1.25),
      headlineMedium: base(20, FontWeight.w600, headingColor, height: 1.25),
      headlineSmall: base(18, FontWeight.w600, headingColor, height: 1.3),

      // Movie titles, card titles
      titleLarge: base(17, FontWeight.w600, headingColor, height: 1.3),
      titleMedium: base(15, FontWeight.w600, headingColor, height: 1.3),
      titleSmall: base(13, FontWeight.w600, headingColor, height: 1.3),

      // Body copy — overview text, descriptions
      bodyLarge: base(15, FontWeight.w400, bodyColor, height: 1.5),
      bodyMedium: base(13, FontWeight.w400, bodyColor, height: 1.5),
      bodySmall: base(12, FontWeight.w400, mutedColor, height: 1.4),

      // Labels — buttons, chips, nav bar labels, tab labels
      labelLarge: base(14, FontWeight.w600, headingColor, letterSpacing: 0.2),
      labelMedium: base(12, FontWeight.w500, bodyColor, letterSpacing: 0.2),
      labelSmall: base(11, FontWeight.w500, mutedColor, letterSpacing: 0.2),
    );
  }
}

/// Extra named styles that don't fit Material's 15-style [TextTheme] but
/// show up repeatedly in this design (rating numbers, genre chip labels,
/// runtime/year captions on poster cards, etc). Registered as a
/// [ThemeExtension] so it's available via `Theme.of(context)` too.
@immutable
class AppTextStyles extends ThemeExtension<AppTextStyles> {
  final TextStyle ratingBadge; // "8.6" next to a star
  final TextStyle metaCaption; // "2010 · 2h 28m · PG-13"
  final TextStyle chipLabel; // genre chip text
  final TextStyle navLabel; // bottom nav bar labels
  final TextStyle sectionSeeAll; // "See All" link
  final TextStyle overline; // small uppercase eyebrow text

  const AppTextStyles({
    required this.ratingBadge,
    required this.metaCaption,
    required this.chipLabel,
    required this.navLabel,
    required this.sectionSeeAll,
    required this.overline,
  });

  factory AppTextStyles.fromColors({
    required Color headingColor,
    required Color mutedColor,
    required Color accentColor,
    required Color ratingColor,
  }) {
    return AppTextStyles(
      ratingBadge: TextStyle(
        fontFamily: kAppFontFamily,
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: ratingColor,
      ),
      metaCaption: TextStyle(
        fontFamily: kAppFontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: mutedColor,
        height: 1.4,
      ),
      chipLabel: TextStyle(
        fontFamily: kAppFontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.2,
      ),
      navLabel: TextStyle(
        fontFamily: kAppFontFamily,
        fontSize: 11,
        fontWeight: FontWeight.w500,
      ),
      sectionSeeAll: TextStyle(
        fontFamily: kAppFontFamily,
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: accentColor,
      ),
      overline: TextStyle(
        fontFamily: kAppFontFamily,
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.2,
        color: mutedColor,
      ),
    );
  }

  @override
  AppTextStyles copyWith({
    TextStyle? ratingBadge,
    TextStyle? metaCaption,
    TextStyle? chipLabel,
    TextStyle? navLabel,
    TextStyle? sectionSeeAll,
    TextStyle? overline,
  }) {
    return AppTextStyles(
      ratingBadge: ratingBadge ?? this.ratingBadge,
      metaCaption: metaCaption ?? this.metaCaption,
      chipLabel: chipLabel ?? this.chipLabel,
      navLabel: navLabel ?? this.navLabel,
      sectionSeeAll: sectionSeeAll ?? this.sectionSeeAll,
      overline: overline ?? this.overline,
    );
  }

  @override
  AppTextStyles lerp(ThemeExtension<AppTextStyles>? other, double t) {
    if (other is! AppTextStyles) return this;
    return AppTextStyles(
      ratingBadge: TextStyle.lerp(ratingBadge, other.ratingBadge, t)!,
      metaCaption: TextStyle.lerp(metaCaption, other.metaCaption, t)!,
      chipLabel: TextStyle.lerp(chipLabel, other.chipLabel, t)!,
      navLabel: TextStyle.lerp(navLabel, other.navLabel, t)!,
      sectionSeeAll: TextStyle.lerp(sectionSeeAll, other.sectionSeeAll, t)!,
      overline: TextStyle.lerp(overline, other.overline, t)!,
    );
  }
=======
import 'package:flutter/material.dart';

/// Name of the font family as registered in pubspec.yaml.
/// This is a LOCAL asset font — no `google_fonts` or any other
/// pub.dev package is used to load it. See README.md for how to
/// add the .ttf files under assets/fonts/Poppins/.
const String kAppFontFamily = 'Poppins';

/// Central place that builds the full [TextTheme] for a given color pair
/// (body color + heading color). Every style is defined explicitly —
/// nothing here falls back to Flutter's default Material type scale.
class AppTypography {
  AppTypography._();

  static TextTheme buildTextTheme({
    required Color headingColor,
    required Color bodyColor,
    required Color mutedColor,
  }) {
    TextStyle base(
      double size,
      FontWeight weight,
      Color color, {
      double? height,
      double? letterSpacing,
    }) {
      return TextStyle(
        fontFamily: kAppFontFamily,
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );
    }

    return TextTheme(
      // Big splash / hero text, e.g. "MOVIE EXPLORER"
      displayLarge: base(40, FontWeight.w700, headingColor, height: 1.1, letterSpacing: -0.5),
      displayMedium: base(32, FontWeight.w700, headingColor, height: 1.15, letterSpacing: -0.5),
      displaySmall: base(28, FontWeight.w600, headingColor, height: 1.2),

      // Section headers, e.g. "Popular Movies", "Top Rated Movies"
      headlineLarge: base(24, FontWeight.w600, headingColor, height: 1.25),
      headlineMedium: base(20, FontWeight.w600, headingColor, height: 1.25),
      headlineSmall: base(18, FontWeight.w600, headingColor, height: 1.3),

      // Movie titles, card titles
      titleLarge: base(17, FontWeight.w600, headingColor, height: 1.3),
      titleMedium: base(15, FontWeight.w600, headingColor, height: 1.3),
      titleSmall: base(13, FontWeight.w600, headingColor, height: 1.3),

      // Body copy — overview text, descriptions
      bodyLarge: base(15, FontWeight.w400, bodyColor, height: 1.5),
      bodyMedium: base(13, FontWeight.w400, bodyColor, height: 1.5),
      bodySmall: base(12, FontWeight.w400, mutedColor, height: 1.4),

      // Labels — buttons, chips, nav bar labels, tab labels
      labelLarge: base(14, FontWeight.w600, headingColor, letterSpacing: 0.2),
      labelMedium: base(12, FontWeight.w500, bodyColor, letterSpacing: 0.2),
      labelSmall: base(11, FontWeight.w500, mutedColor, letterSpacing: 0.2),
    );
  }
}

/// Extra named styles that don't fit Material's 15-style [TextTheme] but
/// show up repeatedly in this design (rating numbers, genre chip labels,
/// runtime/year captions on poster cards, etc). Registered as a
/// [ThemeExtension] so it's available via `Theme.of(context)` too.
@immutable
class AppTextStyles extends ThemeExtension<AppTextStyles> {
  final TextStyle ratingBadge; // "8.6" next to a star
  final TextStyle metaCaption; // "2010 · 2h 28m · PG-13"
  final TextStyle chipLabel; // genre chip text
  final TextStyle navLabel; // bottom nav bar labels
  final TextStyle sectionSeeAll; // "See All" link
  final TextStyle overline; // small uppercase eyebrow text

  const AppTextStyles({
    required this.ratingBadge,
    required this.metaCaption,
    required this.chipLabel,
    required this.navLabel,
    required this.sectionSeeAll,
    required this.overline,
  });

  factory AppTextStyles.fromColors({
    required Color headingColor,
    required Color mutedColor,
    required Color accentColor,
    required Color ratingColor,
  }) {
    return AppTextStyles(
      ratingBadge: TextStyle(
        fontFamily: kAppFontFamily,
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: ratingColor,
      ),
      metaCaption: TextStyle(
        fontFamily: kAppFontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: mutedColor,
        height: 1.4,
      ),
      chipLabel: TextStyle(
        fontFamily: kAppFontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.2,
      ),
      navLabel: TextStyle(
        fontFamily: kAppFontFamily,
        fontSize: 11,
        fontWeight: FontWeight.w500,
      ),
      sectionSeeAll: TextStyle(
        fontFamily: kAppFontFamily,
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: accentColor,
      ),
      overline: TextStyle(
        fontFamily: kAppFontFamily,
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.2,
        color: mutedColor,
      ),
    );
  }

  @override
  AppTextStyles copyWith({
    TextStyle? ratingBadge,
    TextStyle? metaCaption,
    TextStyle? chipLabel,
    TextStyle? navLabel,
    TextStyle? sectionSeeAll,
    TextStyle? overline,
  }) {
    return AppTextStyles(
      ratingBadge: ratingBadge ?? this.ratingBadge,
      metaCaption: metaCaption ?? this.metaCaption,
      chipLabel: chipLabel ?? this.chipLabel,
      navLabel: navLabel ?? this.navLabel,
      sectionSeeAll: sectionSeeAll ?? this.sectionSeeAll,
      overline: overline ?? this.overline,
    );
  }

  @override
  AppTextStyles lerp(ThemeExtension<AppTextStyles>? other, double t) {
    if (other is! AppTextStyles) return this;
    return AppTextStyles(
      ratingBadge: TextStyle.lerp(ratingBadge, other.ratingBadge, t)!,
      metaCaption: TextStyle.lerp(metaCaption, other.metaCaption, t)!,
      chipLabel: TextStyle.lerp(chipLabel, other.chipLabel, t)!,
      navLabel: TextStyle.lerp(navLabel, other.navLabel, t)!,
      sectionSeeAll: TextStyle.lerp(sectionSeeAll, other.sectionSeeAll, t)!,
      overline: TextStyle.lerp(overline, other.overline, t)!,
    );
  }
>>>>>>> origin/main
}