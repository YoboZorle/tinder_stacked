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

  static const FontWeight light = FontWeight.w300;
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semibold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
  static const FontWeight heavy = FontWeight.w800;
}

/// The only text sizes in the app.
abstract final class AppFontSize {
  /// Name on a full profile.
  static const double display = 24 * AppScale.text;

  /// Name and age on the home card.
  static const double cardName = 24 * AppScale.text;

  /// Location, genotype, "Likes you" and "View my picks" on the home card.
  static const double cardDetail = 11 * AppScale.text;

  /// Match line and INTRO count on the home card.
  static const double cardCaption = 10 * AppScale.text;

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
  static const TextStyle cardName = TextStyle(
    fontFamily: AppFont.family,
    fontSize: AppFontSize.cardName,
    fontWeight: AppFont.heavy,
    height: 1.15,
    letterSpacing: -0.4,
    color: AppColors.text,
  );
  static const TextStyle cardDetail = TextStyle(
    fontFamily: AppFont.family,
    fontSize: AppFontSize.cardDetail,
    fontWeight: AppFont.regular,
    height: 1.3,
    color: AppColors.text,
  );
  static const TextStyle cardCaption = TextStyle(
    fontFamily: AppFont.family,
    fontSize: AppFontSize.cardCaption,
    fontWeight: AppFont.semibold,
    height: 1.3,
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

  /// Panels, fields and message bubbles: light laid over the background.
  static const Color panel = Color(0x17FFFFFF);
  static const Color field = Color(0x1FFFFFFF);
  static const Color bubble = Color(0x26FFFFFF);

  static const Color text = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xB8FFFFFF);
  static const Color textMuted = Color(0x99FFFFFF);

  /// Tab icons that are not selected.
  static const Color tabIdle = Color(0x4DFFFFFF);

  static const Color mint = Color(0xFF6DE5B5);
  static const Color mintSoft = Color(0xFF9DF0D2);
  static const Color pink = Color(0xFFFF2255);
  static const Color verified = Color(0xFF1ABCFE);
}

abstract final class AppRadius {
  /// The cards on the home page, and a full profile photo.
  static const double card = 25;
  static const double sheet = 26;
  static const double panel = 20;
  static const double tile = 18;
  static const double bubble = 18;
  static const double field = 14;
  static const double pill = 999;
}

abstract final class AppSizes {
  // ---- Every page
  static const double panelPadding = 16 * AppScale.layout;
  static const double icon = 22 * AppScale.layout;
  static const double iconSmall = 16 * AppScale.layout;
  static const double searchBox = 44 * AppScale.layout;
  static const double filter = 34 * AppScale.layout;

  // ---- Top bar
  static const double topBar = 36 * AppScale.layout;
  static const double topAvatar = 30 * AppScale.layout;
  static const double logoHeight = 21 * AppScale.layout;
  static const Size bookmark = Size(14, 15.5);

  /// Height of the red "3/3" badge.
  static const double picksBadge = 14;

  /// From the edge of the screen to the profile photo.
  static const double topSide = 20;

  // ---- Bottom tabs
  /// Width of the widest tab icon. The others keep their proportions.
  static const double tabIcon = 28 * AppScale.layout;

  /// Middle of each icon, as a share of the screen width.
  static const List<double> tabCentres = [0.1616, 0.3389, 0.5013, 0.6837, 0.8346];

  /// Width and height a finger can hit around each icon.
  static const double tabTouch = 56 * AppScale.layout;

  /// Set to true to show a name under each tab icon.
  static const bool tabLabels = false;

  /// From the safe area at the bottom of the screen to the middle of the icons,
  /// times two. The home card ends on that middle line.
  static const double tabBar = 35 * AppScale.layout;

  // ---- Home card, top
  static const double cardSide = 4 * AppScale.layout;
  static const double cardInset = 12.5 * AppScale.layout;
  static const double matchBarWidth = 35.5 * AppScale.layout;
  static const double matchBarHeight = 8 * AppScale.layout;
  static const double cardPill = 24.5 * AppScale.layout;

  static const double cardVerified = 18 * AppScale.layout;

  // ---- Home card, bottom
  static const double likesPill = 27.5 * AppScale.layout;
  static const double heartButton = 69 * AppScale.layout;
  static const double heartIcon = 25 * AppScale.layout;
  static const double picksPill = 40 * AppScale.layout;
  static const double picksWidth = 210 * AppScale.layout;
  static const double picksPhoto = 31 * AppScale.layout;

  /// How far each photo in "View my picks" shows past the one before it.
  static const double picksStep = 21.4 * AppScale.layout;

  /// From the line where the card ends up to "View my picks".
  static const double picksLift = 24.5 * AppScale.layout;

  /// From that same line up to the INTRO count, and up to the heart.
  static const double introLift = 69 * AppScale.layout;
  static const double heartLift = 62 * AppScale.layout;

  /// Height of the background blur above the line where the card ends.
  static const double blurHeight = 130 * AppScale.layout;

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