import 'dart:math';
import 'package:flutter/material.dart';

/// 🎨 EaseX Color Utilities
class EaseXColors {
  /// Convert hex string to Color
  static Color fromHex(String hex) {
    hex = hex.replaceAll('#', '');
    if (hex.length == 3) {
      hex = hex * 2;
    }
    if (hex.length == 6) {
      hex = 'FF' + hex;
    }
    return Color(int.parse(hex, radix: 16));
  }

  /// Convert Color to hex string
  static String toHex(Color color, {bool includeAlpha = false}) {
    String hex = color.value.toRadixString(16).padLeft(8, '0');
    if (!includeAlpha) {
      hex = hex.substring(2);
    }
    return '#$hex';
  }

  /// Generate random color
  static Color random({bool bright = false}) {
    final random = Random();
    if (bright) {
      return Color.fromARGB(
        255,
        128 + random.nextInt(128),
        128 + random.nextInt(128),
        128 + random.nextInt(128),
      );
    } else {
      return Color.fromARGB(
        255,
        random.nextInt(256),
        random.nextInt(256),
        random.nextInt(256),
      );
    }
  }

  /// Generate random pastel color
  static Color randomPastel() {
    final random = Random();
    return Color.fromARGB(
      255,
      200 + random.nextInt(56),
      200 + random.nextInt(56),
      200 + random.nextInt(56),
    );
  }

  /// Darken a color by percentage
  static Color darken(Color color, [double percent = 0.1]) {
    assert(percent >= 0 && percent <= 1);
    final hsl = HSLColor.fromColor(color);
    return hsl
        .withLightness((hsl.lightness * (1 - percent)).clamp(0.0, 1.0))
        .toColor();
  }

  /// Lighten a color by percentage
  static Color lighten(Color color, [double percent = 0.1]) {
    assert(percent >= 0 && percent <= 1);
    final hsl = HSLColor.fromColor(color);
    return hsl
        .withLightness(
            (hsl.lightness + (1 - hsl.lightness) * percent).clamp(0.0, 1.0))
        .toColor();
  }

  /// Adjust color opacity
  static Color withOpacity(Color color, double opacity) {
    assert(opacity >= 0 && opacity <= 1);
    return color.withOpacity(opacity);
  }

  /// Get complementary color
  static Color complementary(Color color) {
    final hsl = HSLColor.fromColor(color);
    return hsl.withHue((hsl.hue + 180) % 360).toColor();
  }

  /// Get analogous color (adjacent on color wheel)
  static Color analogous(Color color, {bool clockwise = true}) {
    final hsl = HSLColor.fromColor(color);
    final newHue =
        clockwise ? (hsl.hue + 30) % 360 : (hsl.hue - 30 + 360) % 360;
    return hsl.withHue(newHue).toColor();
  }

  /// Get triadic colors (3 colors evenly spaced on color wheel)
  static List<Color> triadic(Color color) {
    final hsl = HSLColor.fromColor(color);
    return [
      color,
      hsl.withHue((hsl.hue + 120) % 360).toColor(),
      hsl.withHue((hsl.hue + 240) % 360).toColor(),
    ];
  }

  /// Check if color is light
  static bool isLight(Color color) {
    return ThemeData.estimateBrightnessForColor(color) == Brightness.light;
  }

  /// Check if color is dark
  static bool isDark(Color color) {
    return ThemeData.estimateBrightnessForColor(color) == Brightness.dark;
  }

  /// Get contrasting text color (black or white)
  static Color getContrastingTextColor(Color color) {
    return isLight(color) ? Colors.black : Colors.white;
  }

  /// Blend two colors
  static Color blend(Color color1, Color color2, double ratio) {
    assert(ratio >= 0 && ratio <= 1);
    return Color.lerp(color1, color2, ratio)!;
  }

  /// Create gradient from single color
  static LinearGradient createGradient(
    Color color, {
    Alignment begin = Alignment.topLeft,
    Alignment end = Alignment.bottomRight,
    List<double>? stops,
  }) {
    return LinearGradient(
      colors: [
        lighten(color, 0.2),
        color,
        darken(color, 0.2),
      ],
      begin: begin,
      end: end,
      stops: stops ?? [0.0, 0.5, 1.0],
    );
  }

  /// Material Design color palette generator
  static Map<String, Color> generateMaterialPalette(Color baseColor) {
    return {
      '50': lighten(baseColor, 0.9),
      '100': lighten(baseColor, 0.8),
      '200': lighten(baseColor, 0.6),
      '300': lighten(baseColor, 0.4),
      '400': lighten(baseColor, 0.2),
      '500': baseColor,
      '600': darken(baseColor, 0.1),
      '700': darken(baseColor, 0.2),
      '800': darken(baseColor, 0.3),
      '900': darken(baseColor, 0.4),
    };
  }

  /// Common color constants
  static const Color transparent = Colors.transparent;
  static const Color black = Colors.black;
  static const Color white = Colors.white;
  static const Color red = Colors.red;
  static const Color green = Colors.green;
  static const Color blue = Colors.blue;
  static const Color yellow = Colors.yellow;
  static const Color orange = Colors.orange;
  static const Color purple = Colors.purple;
  static const Color pink = Colors.pink;
  static const Color teal = Colors.teal;
  static const Color cyan = Colors.cyan;
  static const Color indigo = Colors.indigo;
  static const Color lime = Colors.lime;
  static const Color amber = Colors.amber;
  static const Color brown = Colors.brown;
  static const Color grey = Colors.grey;
  static const Color blueGrey = Colors.blueGrey;

  /// Social media brand colors
  static const Color facebook = Color(0xFF1877F2);
  static const Color twitter = Color(0xFF1DA1F2);
  static const Color instagram = Color(0xFFE4405F);
  static const Color linkedin = Color(0xFF0077B5);
  static const Color youtube = Color(0xFFFF0000);
  static const Color whatsapp = Color(0xFF25D366);
  static const Color snapchat = Color(0xFFFFFC00);
  static const Color pinterest = Color(0xFFBD081C);
  static const Color reddit = Color(0xFFFF4500);
  static const Color tiktok = Color(0xFF000000);
}

/// 🎨 Color Extensions for convenience
extension ColorExtensions on Color {
  /// Darken color
  Color darken([double percent = 0.1]) => EaseXColors.darken(this, percent);

  /// Lighten color
  Color lighten([double percent = 0.1]) => EaseXColors.lighten(this, percent);

  /// Get complementary color
  Color get complementary => EaseXColors.complementary(this);

  /// Check if light
  bool get isLight => EaseXColors.isLight(this);

  /// Check if dark
  bool get isDark => EaseXColors.isDark(this);

  /// Get contrasting text color
  Color get contrastingText => EaseXColors.getContrastingTextColor(this);

  /// Convert to hex
  String toHex({bool includeAlpha = false}) =>
      EaseXColors.toHex(this, includeAlpha: includeAlpha);
}
