import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// GuardianTheme — Glassmorphism variant.
///
/// All original field names are preserved so every screen/component that
/// already references GuardianTheme.* keeps compiling unchanged. What changed
/// is the palette itself (now translucent/glass-friendly) plus a few new
/// helpers (`backgroundGradient`, `glassDecoration`, `glassBorder`) needed to
/// actually render the frosted-glass look. The emergency-red reservation
/// rule from the spec is untouched — `emergency` still maps only to
/// SOS/Police Help usage elsewhere in the app.
class GuardianTheme {
  // ---- Base palette (kept as solid fallbacks for text/icons/contrast) ----
  static const Color background = Color(0xFFEFF3F6); // fallback flat bg
  static const Color primaryText = Color(0xFF16232E); // slightly deeper for
  // contrast against lighter glass panels
  static const Color secondaryText = Color(0xFF5C7A88);
  static const Color success = Color(0xFF6F9C7D);
  static const Color trust = Color(0xFFC9A24B);
  static const Color emergency = Color(0xFFD9584C); // reserved: SOS/Police only

  // ---- Neon cyberpunk accents ----
  static const Color neonPurple = Color(0xFF8B5CF6);
  static const Color neonPink = Color(0xFFEC4899);
  static const Color neonBlue = Color(0xFF3B82F6);
  static const Color neonCyan = Color(0xFF06B6D4);
  static const Color neonGreen = Color(0xFF22C55E);
  static const Color neonRose = Color(0xFFFB7185);

  // ---- Glass surface colors (translucent, for frosted panels) ----
  static const Color surface = Color(0xCCFFFFFF); // ~80% opaque white glass
  static const Color surfaceGlassLight = Color(0x99FFFFFF); // ~60% opaque
  static const Color surfaceGlassLow = Color(0x66FFFFFF); // ~40% opaque
  static const Color glassFill = surfaceGlassLight;
  static const Color emergencySurface = Color(0xE6FDE7E2);
  static const Color successSurface = Color(0xE6EFF7F2);
  static const Color borderColor = Color(0x33FFFFFF); // translucent white edge
  static const Color glassBorder = Color(0x4DFFFFFF); // hairline glass border

  static const Color surfaceContainerLowest = Color(0xE6FFFFFF);
  static const Color surfaceContainerLow = Color(0xCCF7FAF8);
  static const Color surfaceContainer = Color(0xB3E9EFEA);
  static const Color surfaceContainerHigh = Color(0xB3EEF4F1);
  static const Color surfaceContainerHighest = Color(0xB3E6F0EC);

  static const Color primary = primaryText;
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xCCDDE7EA);
  static const Color onPrimaryContainer = primaryText;
  static const Color secondary = Color(0xFF5C7A88);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color secondaryContainer = Color(0xCCE7EEF1);
  static const Color onSecondaryContainer = secondaryText;
  static const Color error = emergency;
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xE6FDE7E2);
  static const Color onErrorContainer = emergency;
  static const Color warning = trust;
  static const Color onWarning = Color(0xFF3C2C00);
  static const Color warningContainer = Color(0xE6F7E7C9);
  static const Color onSuccess = Color(0xFFFFFFFF);
  static const Color successContainer = Color(0xE6E6F3EB);
  static const Color onSuccessContainer = success;
  static const Color onBackground = primaryText;
  static const Color onSurface = primaryText;
  static const Color surfaceVariant = Color(0xB3E9EFEA);
  static const Color onSurfaceVariant = secondaryText;
  static const Color outline = secondaryText;
  static const Color outlineVariant = Color(0x59C9D5DA);

  // ---- Dynamic background gradient (the "glass sits on top of this") ----
  // Soft, calm, slowly-shifting-feeling gradient — no harsh contrast, keeps
  // the "quiet room" tone while giving the glass panels something to refract.
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFE8EEF3), // soft blue-mist
      Color(0xFFEFF3EC), // soft sage-mist
      Color(0xFFF6F1E9), // soft warm-mist
    ],
    stops: [0.0, 0.55, 1.0],
  );

  // Alternate gradient for the SOS/emergency screen only — same restraint
  // rule as before: this warmer/more saturated variant is reserved for that
  // one screen, not used as a general background elsewhere.
  static const LinearGradient emergencyBackgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFFDEDE9),
      Color(0xFFF4E6E2),
    ],
  );

  static const double cardRadius = 20.0; // slightly larger for a softer glass look
  static const double borderSm = 8.0;
  static const double borderDefault = 12.0;
  static const double borderMd = 16.0;
  static const double borderLg = 24.0;
  static const double borderPill = 999.0;
  static const double borderFull = 999.0;
  static const double spacingXs = 4.0;
  static const double spacingSm = 8.0;
  static const double spacingMd = 16.0;
  static const double spacingLg = 24.0;
  static const double spacingXl = 32.0;
  static const double spacing2xl = 48.0;

  // Blur radius to use with BackdropFilter(ImageFilter.blur(...)) in the
  // shared glass card widget — defined here so it's one source of truth.
  static const double glassBlurSigma = 16.0;

  static const LinearGradient gradientPrimary = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [neonBlue, neonPurple, neonPink],
  );

  static const LinearGradient gradientAccent = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [neonCyan, neonBlue],
  );

  static const LinearGradient gradientEmergency = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [neonRose, neonPink],
  );

  static List<BoxShadow> get softShadow => [
        const BoxShadow(color: Color(0x1416232E), blurRadius: 24, offset: Offset(0, 10)),
      ];

  static List<BoxShadow> get guardianShadow => softShadow;
  static List<BoxShadow> get cardShadow => softShadow;

  static List<BoxShadow> glow(
    Color color, {
    double opacity = 0.35,
    double blur = 20,
    double spread = 1,
  }) {
    return [
      BoxShadow(
        color: color.withOpacity(opacity),
        blurRadius: blur,
        spreadRadius: spread,
      ),
    ];
  }

  /// Decoration to apply to the *inner* container of a glass card, after
  /// it's wrapped in a BackdropFilter (see guardian_components.dart change
  /// needed alongside this file). This alone will not blur what's behind
  /// it — that requires the BackdropFilter wrapper.
  static BoxDecoration glassDecoration({double radius = cardRadius}) {
    return BoxDecoration(
      color: surfaceGlassLight,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: glassBorder, width: 1.2),
      boxShadow: softShadow,
    );
  }

  static TextTheme get textTheme {
    return TextTheme(
      headlineLarge: GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.w700, color: primaryText, height: 1.2),
      headlineMedium: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w700, color: primaryText, height: 1.2),
      titleLarge: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w700, color: primaryText),
      titleMedium: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600, color: primaryText),
      bodyLarge: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w400, color: primaryText, height: 1.5),
      bodyMedium: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w400, color: primaryText, height: 1.5),
      bodySmall: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w400, color: secondaryText, height: 1.4),
      labelLarge: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: primaryText),
      labelMedium: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: primaryText),
      labelSmall: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: secondaryText),
    );
  }

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: primary,
        onPrimary: onPrimary,
        primaryContainer: primaryContainer,
        onPrimaryContainer: onPrimaryContainer,
        secondary: secondary,
        onSecondary: onSecondary,
        secondaryContainer: secondaryContainer,
        onSecondaryContainer: onSecondaryContainer,
        tertiary: trust,
        onTertiary: onPrimary,
        error: error,
        onError: onError,
        errorContainer: errorContainer,
        onErrorContainer: onErrorContainer,
        surface: surface,
        onSurface: onSurface,
        onSurfaceVariant: onSurfaceVariant,
        outline: outline,
        outlineVariant: outlineVariant,
      ),
      // Kept as a flat fallback; the actual dynamic gradient is applied by
      // wrapping page content in `backgroundGradient` inside
      // GuardianPageScaffold (see the follow-up snippet).
      scaffoldBackgroundColor: background,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: primaryText,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      textTheme: textTheme,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceGlassLight, // translucent input fields, glass-consistent
        hintStyle: const TextStyle(color: secondaryText),
        labelStyle: const TextStyle(color: primaryText, fontWeight: FontWeight.w600, fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(cardRadius), borderSide: const BorderSide(color: glassBorder)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(cardRadius), borderSide: const BorderSide(color: glassBorder)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(cardRadius), borderSide: const BorderSide(color: primaryText, width: 2)),
        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(cardRadius), borderSide: const BorderSide(color: emergency, width: 1.5)),
        focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(cardRadius), borderSide: const BorderSide(color: emergency, width: 2)),
      ),
    );
  }
}