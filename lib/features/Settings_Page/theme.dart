import 'package:flutter/material.dart';

final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  colorScheme: const ColorScheme.light(
    primary: Color.fromARGB(255, 74, 213, 241),
    secondary: Color.fromARGB(255, 240, 57, 6),
    tertiary: Color.fromARGB(255, 246, 245, 244),
    surface: Colors.white,
    onSurface: Color.fromARGB(255, 162, 224, 239),
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onTertiary: Colors.white,
    error: Colors.red,
    onError: Colors.white,
  ),
  scaffoldBackgroundColor: Colors.white,
);

final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  colorScheme: ColorScheme.dark(
    primary: const Color.fromARGB(255, 239, 238, 238),
    secondary: const Color.fromARGB(255, 246, 245, 245),
    tertiary: const Color.fromARGB(255, 243, 204, 204),
    surface: const Color.fromARGB(255, 67, 64, 64),
    onSurface: const Color.fromARGB(255, 0, 14, 14),
    onPrimary: const Color.fromARGB(255, 157, 5, 46),
    onSecondary: const Color.fromARGB(255, 247, 244, 244),
    onTertiary: const Color.fromARGB(255, 251, 250, 250),
    error: Colors.red.shade300,
    onError: Colors.black,
  ),
  scaffoldBackgroundColor: Colors.grey[900],
);

final ThemeData redTheme = ThemeData(
  brightness: Brightness.light,
  colorScheme: const ColorScheme.light(
    primary: Color.fromARGB(255, 255, 253, 253),
    secondary: Color.fromARGB(255, 10, 10, 10),
    tertiary: Color.fromARGB(255, 232, 9, 9),
    surface: Color.fromARGB(255, 213, 58, 58),
    onSurface: Color.fromARGB(255, 232, 88, 88),
    onPrimary: Color.fromARGB(255, 32, 60, 218),
    onSecondary: Colors.white,
    onTertiary: Colors.white,
    error: Colors.red,
    onError: Colors.white,
  ),
  scaffoldBackgroundColor: Colors.white,
);

final ThemeData greenTheme = ThemeData(
  brightness: Brightness.light,
  colorScheme: const ColorScheme.light(
    primary: Color.fromARGB(255, 244, 245, 244),
    secondary: Color.fromARGB(255, 14, 14, 14),
    tertiary: Colors.lightGreen,
    surface: Colors.lightGreen,
    onSurface: Color.fromARGB(255, 9, 79, 20),
    onPrimary: Color.fromARGB(255, 15, 14, 14),
    onSecondary: Color.fromARGB(255, 239, 236, 236),
    onTertiary: Colors.black,
    error: Colors.red,
    onError: Colors.white,
  ),
  scaffoldBackgroundColor: Colors.white,
);

final ThemeData blueTheme = ThemeData(
  brightness: Brightness.light,
  colorScheme: const ColorScheme.light(
    primary: Color.fromARGB(255, 249, 249, 249),
    secondary: Color.fromARGB(255, 35, 63, 224),
    tertiary: Color.fromARGB(255, 35, 63, 224),
    surface: Color.fromARGB(255, 118, 134, 221),
    onSurface: Color.fromARGB(255, 23, 2, 102),
    onPrimary: Color.fromARGB(255, 5, 12, 34),
    onSecondary: Color.fromARGB(255, 25, 65, 212),
    onTertiary: Colors.black,
    error: Colors.red,
    onError: Colors.white,
  ),
  scaffoldBackgroundColor: Colors.white,
);
