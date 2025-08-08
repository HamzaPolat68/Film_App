import 'dart:ui' as ui;

import 'package:film_app/features/Settings_Page/LocaleProvider/locale_provider.dart';
import 'package:film_app/features/Settings_Page/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:film_app/generated/l10n.dart';
import 'package:film_app/features/authentication/login/login.dart';

class L10n {
  static final all = [const Locale('en'), const Locale('tr')];
}

class SettingsPage extends StatefulWidget {
  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String _selectedTheme = 'Light';

  final List<String> _themes = ['Light', 'Dark', 'Red', 'Green', 'Blue'];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final localeProvider = Provider.of<LocaleProvider>(context, listen: false);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final s = S.of(context);

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text(
          s.settings,
          style: TextStyle(color: colorScheme.primary, fontSize: 28),
        ),
        backgroundColor: colorScheme.onSurface,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            tooltip: s.exit,
            onPressed: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => const LoginPage()),
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    s.language,
                    style: TextStyle(
                      fontSize: 18,
                      color: colorScheme.secondary,
                    ),
                  ),
                  DropdownButton<Locale>(
                    value: L10n.all.firstWhere(
                      (locale) =>
                          locale.languageCode ==
                          localeProvider.locale.languageCode,
                      orElse: () => ui.PlatformDispatcher.instance.locale,
                    ),
                    items: L10n.all.map((locale) {
                      return DropdownMenuItem(
                        value: locale,
                        child: Text(locale.languageName),
                      );
                    }).toList(),
                    onChanged: (locale) {
                      if (locale != null) {
                        localeProvider.setLocale(locale);
                      }
                    },
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    s.theme,
                    style: TextStyle(
                      fontSize: 18,
                      color: colorScheme.secondary,
                    ),
                  ),
                  DropdownButton<String>(
                    value: _selectedTheme,
                    items: _themes.map((String value) {
                      String themeLabel;
                      switch (value) {
                        case 'Light':
                          themeLabel = s.light;
                          break;
                        case 'Dark':
                          themeLabel = s.dark;
                          break;
                        case 'Red':
                          themeLabel = s.red;
                          break;
                        case 'Green':
                          themeLabel = s.green;
                          break;
                        case 'Blue':
                          themeLabel = s.blue;
                          break;
                        default:
                          themeLabel = value;
                      }
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(themeLabel),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        _selectedTheme = newValue!;
                        themeProvider.setThemeByName(newValue);
                      });
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
