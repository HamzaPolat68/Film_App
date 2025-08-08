import 'dart:convert';

import 'package:film_app/features/Films/film_app.dart';
import 'package:film_app/features/account_id/account_id.dart';
import 'package:film_app/features/request_token/request_token.dart';
import 'package:film_app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final String apiKey = 'eab21f1811219985043a54d51fa4ee39';

  Future<bool> validateWithLogin({
    required String username,
    required String password,
    required String requestToken,
  }) async {
    final url = Uri.parse(
      'https://api.themoviedb.org/3/authentication/token/validate_with_login?api_key=$apiKey',
    );

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'username': username,
        'password': password,
        'request_token': requestToken,
      }),
    );

    if (response.statusCode == 200) {
      return true;
    } else {
      print('Login doğrulama hatası: ${response.body}');
      return false;
    }
  }

  Future<void> handleLogin() async {
    final s = S.of(context);
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();

    final token = await getRequestToken();
    if (token == null) return;

    final success = await validateWithLogin(
      username: username,
      password: password,
      requestToken: token,
    );

    if (success) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(s.loginSuccess)));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(s.loginFailed)));
      return;
    }

    final sessionId = await createSession(token);
    if (sessionId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(s.sessionError)));
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('session_id', sessionId);

    final accountId = await getAccountId(apiKey, sessionId);
    if (accountId != null) {
      await prefs.setInt('account_id', accountId);
      print('Account ID: $accountId');
    } else {
      print('Account ID alınamadı');
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => FilmPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final s = S.of(context);

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text(
          s.loginPageTitle,
          style: TextStyle(color: colorScheme.tertiary, fontSize: 28),
        ),
        centerTitle: true,
        backgroundColor: colorScheme.onSurface,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TextField(
              controller: _usernameController,
              decoration: InputDecoration(hintText: s.username),
            ),
            const SizedBox(height: 20.0),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: InputDecoration(hintText: s.password),
            ),
            const SizedBox(height: 30.0),
            SizedBox(
              width: double.infinity,
              height: 50.0,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorScheme.primary,
                  foregroundColor: colorScheme.onPrimary,
                ),
                onPressed: handleLogin,
                child: Text(
                  s.loginButton,
                  style: const TextStyle(fontSize: 20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
