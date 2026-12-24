// SafeSpace design settings: the font, every text size, and the main icon sizes,
// bar and button heights, corners and colours. Change a value here, hot restart,
// and every page that uses it follows.

import 'package:flutter/material.dart';

/// Two dials for the whole app. 1.0 is the designed size, 0.95 is 5% smaller and
/// 1.05 is 5% larger.
abstract final class AppScale {
  static const double text = 1.0;
  static const double layout = 1.0;
}

/// The typeface. Null uses the phone's own system font: San Francisco on iPhone
/// and Roboto on Android. To use your own, add it to pubspec.yaml and put its
/// family name here.
abstract final class AppFont {
  static const String? family = null;

  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semibold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
}

/// The only text sizes in the app.
abstract final class AppFontSize {
  /// Name on the home card and on a full profile.
  static const double display = 24 * AppScale.text;

  /// Page titles.
  static const double title = 19 * AppScale.text;

  /// Names in lists, app bars and sheets.
  static const double heading = 16 * AppScale.text;

  /// Reading text, messages and text boxes.
  static const double body = 15 * AppScale.text;

  /// Buttons, filters and "View my picks".
  static const double label = 14 * AppScale.text;

  /// Location, genotype and other supporting facts.
  static const double detail = 13 * AppScale.text;

  /// INTRO count, match line, times and section labels.
  static const double caption = 12 * AppScale.text;

  /// Numbers inside badges.
  static const double badge = 11 * AppScale.text;
}

/// Text styles, built from the sizes above.
abstract final class AppText {
  static const TextStyle display = TextStyle(
    fontFamily: AppFont.family,
    fontSize: AppFontSize.display,
    fontWeight: AppFont.bold,
    height: 1.15,
    letterSpacing: -0.3,
    color: AppColors.text,
  );
  static const TextStyle title = TextStyle(
    fontFamily: AppFont.family,
    fontSize: AppFontSize.title,
    fontWeight: AppFont.bold,
    height: 1.2,
    letterSpacing: -0.2,
    color: AppColors.text,
  );
  static const TextStyle heading = TextStyle(
    fontFamily: AppFont.family,
    fontSize: AppFontSize.heading,
    fontWeight: AppFont.semibold,
    height: 1.3,
    color: AppColors.text,
  );
  static const TextStyle body = TextStyle(
    fontFamily: AppFont.family,
    fontSize: AppFontSize.body,
    fontWeight: AppFont.regular,
    height: 1.45,
    color: AppColors.text,
  );
  static const TextStyle label = TextStyle(
    fontFamily: AppFont.family,
    fontSize: AppFontSize.label,
    fontWeight: AppFont.semibold,
    height: 1.3,
    color: AppColors.text,
  );
  static const TextStyle detail = TextStyle(
    fontFamily: AppFont.family,
    fontSize: AppFontSize.detail,
    fontWeight: AppFont.medium,
    height: 1.3,
    color: AppColors.text,
  );
  static const TextStyle caption = TextStyle(
    fontFamily: AppFont.family,
    fontSize: AppFontSize.caption,
    fontWeight: AppFont.semibold,
    height: 1.3,
    color: AppColors.text,
  );
  static const TextStyle badge = TextStyle(
    fontFamily: AppFont.family,
    fontSize: AppFontSize.badge,
    fontWeight: AppFont.bold,
    height: 1.2,
    color: AppColors.text,
  );

  /// Quiet label above a group of rows.
  static const TextStyle section = TextStyle(
    fontFamily: AppFont.family,
    fontSize: AppFontSize.caption,
    fontWeight: AppFont.semibold,
    height: 1.3,
    letterSpacing: 0.6,
    color: AppColors.textMuted,
  );
}

abstract final class AppColors {
  static const Color background = Color(0xFF000000);
  static const Color surface = Color(0xFF141416);
  static const Color field = Color(0xFF1C1C1E);

  static const Color text = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xB8FFFFFF);
  static const Color textMuted = Color(0x99FFFFFF);

  /// Tab icons that are not selected.
  static const Color tabIdle = Color(0x8CFFFFFF);

  static const Color mint = Color(0xFF6DE5B5);
  static const Color mintSoft = Color(0xFF9DF0D2);
  static const Color pink = Color(0xFFFF2255);
  static const Color verified = Color(0xFF1ABCFE);
}

abstract final class AppRadius {
  /// The three cards on the home page, and a full profile photo.
  static const double card = 26;
  static const double sheet = 26;
  static const double panel = 20;
  static const double tile = 18;
  static const double bubble = 18;
  static const double field = 14;
  static const double pill = 999;
}

abstract final class AppSizes {
  // ---- Every page
  static const double pagePadding = 16;
  static const double panelPadding = 16 * AppScale.layout;
  static const double icon = 22 * AppScale.layout;
  static const double iconSmall = 16 * AppScale.layout;
  static const double button = 40 * AppScale.layout;
  static const double searchBox = 44 * AppScale.layout;
  static const double filter = 34 * AppScale.layout;

  // ---- Top bar
  static const double topBar = 50 * AppScale.layout;
  static const double topAvatar = 34 * AppScale.layout;
  static const double logoHeight = 24 * AppScale.layout;
  static const double bookmark = 22 * AppScale.layout;

  // ---- Bottom tabs
  /// Width of the widest tab icon. The others keep their proportions.
  static const double tabIcon = 24 * AppScale.layout;

  /// Height a finger can hit around each icon.
  static const double tabTouch = 48 * AppScale.layout;

  /// Set to true to show a name under each tab icon.
  static const bool tabLabels = false;

  /// From the safe area at the bottom of the screen to the middle of the icons,
  /// times two. The home card ends on that middle line.
  static const double tabBar = 36 * AppScale.layout;

  // ---- Home card, top
  static const double cardSide = 4 * AppScale.layout;
  static const double cardInset = 14 * AppScale.layout;
  static const double matchBarWidth = 34 * AppScale.layout;
  static const double matchBarHeight = 6 * AppScale.layout;
  static const double cardPill = 26 * AppScale.layout;

  // ---- Home card, bottom
  static const double likesPill = 28 * AppScale.layout;
  static const double heartButton = 60 * AppScale.layout;
  static const double heartIcon = 24 * AppScale.layout;
  static const double picksPill = 42 * AppScale.layout;
  static const double picksPhoto = 34 * AppScale.layout;

  /// How far each photo in "View my picks" shows past the one before it.
  static const double picksStep = 23 * AppScale.layout;

  /// From the line where the card ends up to "View my picks".
  static const double picksLift = 28 * AppScale.layout;

  /// Height of the background blur above the line where the card ends.
  static const double blurHeight = 225 * AppScale.layout;

  // ---- Verified badge
  static const double verifiedLarge = 19 * AppScale.layout;
  static const double verifiedSmall = 15 * AppScale.layout;

  // ---- Photos
  static const double chatPhoto = 52 * AppScale.layout;
  static const double matchPhoto = 60 * AppScale.layout;
  static const double profilePhoto = 96 * AppScale.layout;
}

/// Material defaults for buttons, switches, text boxes and settings rows.
abstract final class AppTheme {
  static ThemeData get dark => ThemeData(
    brightness: Brightness.dark,
    fontFamily: AppFont.family,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.mint,
      onPrimary: Colors.black,
      surface: AppColors.surface,
      onSurfaceVariant: AppColors.textSecondary,
    ),
    textTheme: const TextTheme(
      titleLarge: AppText.heading,
      titleMedium: AppText.heading,
      bodyLarge: AppText.body,
      bodyMedium: AppText.detail,
      labelLarge: AppText.label,
    ),
    iconTheme: const IconThemeData(
      size: AppSizes.icon,
      color: AppColors.text,
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(textStyle: AppText.label),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(textStyle: AppText.body.semibold),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(textStyle: AppText.body.semibold),
    ),
  );
}

extension AppTextVariants on TextStyle {
  TextStyle get regular => copyWith(fontWeight: AppFont.regular);
  TextStyle get semibold => copyWith(fontWeight: AppFont.semibold);
  TextStyle get secondary => copyWith(color: AppColors.textSecondary);
}