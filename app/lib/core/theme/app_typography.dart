
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'designer_tokens.dart';

class AppType {
  static TextStyle poppins({
    double size = 14,
    FontWeight weight = FontWeight.w400,
    Color? color,
    double? height,
    double? letterSpacing,
  }) =>
      GoogleFonts.poppins(
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );

  static TextStyle playfair({
    double size = 32,
    FontWeight weight = FontWeight.w700,
    Color? color,
    FontStyle style = FontStyle.normal,
    double? height,
  }) =>
      GoogleFonts.playfairDisplay(
        fontSize: size,
        fontWeight: weight,
        color: color,
        fontStyle: style,
        height: height,
      );

  static TextStyle inter({
    double size = 14,
    FontWeight weight = FontWeight.w400,
    Color? color,
    double? height,
  }) =>
      GoogleFonts.inter(
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
      );

  static Widget wordmark({double size = 28, Color? oneColor, Color? babyColor}) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: 'One ',
            style: GoogleFonts.poppins(
              fontSize: size,
              fontWeight: FontWeight.w800,
              color: oneColor ?? td(const Color(0xFF3A2A24), const Color(0xFFF2E9DF)),
              letterSpacing: 0,
            ),
          ),
          TextSpan(
            text: 'Baby',
            style: GoogleFonts.poppins(
              fontSize: size,
              fontWeight: FontWeight.w800,
              color: babyColor ?? const Color(0xFFB8744B),
              letterSpacing: 0,
            ),
          ),
        ],
      ),
    );
  }

  static TextStyle pageTitleLarge({Color? color}) =>
      poppins(size: 52, weight: FontWeight.w800, color: color);

  static TextStyle pageTitle({Color? color}) =>
      poppins(size: 32, weight: FontWeight.w800, color: color);

  static TextStyle sectionHeading({Color? color}) =>
      poppins(size: 20, weight: FontWeight.w600, color: color);

  static TextStyle subtitle({Color? color}) =>
      poppins(size: 18, weight: FontWeight.w500, color: color, height: 1.4);

  static TextStyle body({Color? color}) =>
      poppins(size: 14, weight: FontWeight.w400, color: color);

  static TextStyle button({Color? color, double size = 18}) =>
      poppins(size: size, weight: FontWeight.w600, color: color);

  static TextStyle tag({Color? color}) =>
      poppins(size: 12, weight: FontWeight.w500, color: color);
}
