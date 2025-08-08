import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme.dart';

class ThemeProvider extends ChangeNotifier {
  static const platform = MethodChannel('app.channel.theme');

  ThemeData _themeData = lightTheme;

  ThemeData get themeData => _themeData;

  ThemeProvider() {
    _loadSystemTheme();
  }

  Future<void> _loadSystemTheme() async {
    try {
      final bool isDarkMode = await platform.invokeMethod('isDarkMode');
      if (isDarkMode) {
        _themeData = darkTheme;
      } else {
        _themeData = lightTheme;
      }
      notifyListeners();
    } on PlatformException catch (e) {
      print("Failed to get system theme: '${e.message}'.");
    }
  }

  void setThemeByName(String themeName) {
    switch (themeName) {
      case 'Dark':
        _themeData = darkTheme;
        break;
      case 'Red':
        _themeData = redTheme;
        break;
      case 'Green':
        _themeData = greenTheme;
        break;
      case 'Blue':
        _themeData = blueTheme;
        break;
      case 'Light':
      default:
        _themeData = lightTheme;
    }
    notifyListeners();
  }
}
