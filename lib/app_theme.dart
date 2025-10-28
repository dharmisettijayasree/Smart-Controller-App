import 'package:flutter/material.dart';

class AppTheme {
  static final Color primary = const Color(0xFF3A86FF);
  static final Color bg = const Color(0xFFF7F9FF);

  static final ThemeData lightTheme = ThemeData(
    primaryColor: primary,
    scaffoldBackgroundColor: bg,
    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.black,
    ),
    colorScheme: ColorScheme.fromSwatch().copyWith(primary: primary),
  );
}
