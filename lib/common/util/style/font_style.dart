import 'package:flutter/material.dart';

const fontFamily = 'Ruda-VariableFont_wght';

TextTheme textTheme = const TextTheme(
  /// Display
  displayLarge: TextStyle(fontFamily: fontFamily, fontSize: 50.0, fontWeight: FontWeight.w400, height: 1.12),
  displayMedium: TextStyle(fontFamily: fontFamily, fontSize: 40.0, fontWeight: FontWeight.w400, height: 1.15),
  displaySmall: TextStyle(fontFamily: fontFamily, fontSize: 30.0, fontWeight: FontWeight.w400, height: 1.2),

  /// Headline
  headlineLarge: TextStyle(fontFamily: fontFamily, fontSize: 25, fontWeight: FontWeight.w400, height: 1.25),
  headlineMedium: TextStyle(fontFamily: fontFamily, fontSize: 22.0, fontWeight: FontWeight.w400, height: 1.28),
  headlineSmall: TextStyle(fontFamily: fontFamily, fontSize: 20.0, fontWeight: FontWeight.w200, height: 1.3),

  /// Title
  titleLarge: TextStyle(fontFamily: fontFamily, fontSize: 20.0, fontWeight: FontWeight.w700, height: 1.27),
  titleMedium: TextStyle(fontFamily: fontFamily, fontSize: 18.0, fontWeight: FontWeight.w700, height: 1.5),
  titleSmall: TextStyle(fontFamily: fontFamily, fontSize: 14.0, fontWeight: FontWeight.w500, height: 1.4),

  /// Body, bodyMedium is the default text style
  bodyLarge: TextStyle(fontFamily: fontFamily, fontSize: 17.0, fontWeight: FontWeight.w500, height: 1.4),
  bodyMedium: TextStyle(fontFamily: fontFamily, fontSize: 14.0, fontWeight: FontWeight.w400, height: 1.3),
  bodySmall: TextStyle(fontFamily: fontFamily, fontSize: 12.0, fontWeight: FontWeight.w400, height: 1.45),

  /// Label
  labelLarge: TextStyle(fontFamily: fontFamily, fontSize: 15.0, fontWeight: FontWeight.w300, height: 1.5),
  labelMedium: TextStyle(fontFamily: fontFamily, fontSize: 12.0, fontWeight: FontWeight.w300, height: 1.4),
  labelSmall: TextStyle(fontFamily: fontFamily, fontSize: 10.0, fontWeight: FontWeight.w300, height: 1.3),
);
