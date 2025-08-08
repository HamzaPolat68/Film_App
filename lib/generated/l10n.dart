// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `English`
  String get English {
    return Intl.message('English', name: 'English', desc: '', args: []);
  }

  /// `Turkish`
  String get Turkish {
    return Intl.message('Turkish', name: 'Turkish', desc: '', args: []);
  }

  /// `LogIn Page`
  String get loginPageTitle {
    return Intl.message(
      'LogIn Page',
      name: 'loginPageTitle',
      desc: '',
      args: [],
    );
  }

  /// `Username`
  String get username {
    return Intl.message('Username', name: 'username', desc: '', args: []);
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Login`
  String get loginButton {
    return Intl.message('Login', name: 'loginButton', desc: '', args: []);
  }

  /// `Login Successful`
  String get loginSuccess {
    return Intl.message(
      'Login Successful',
      name: 'loginSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Login failed`
  String get loginFailed {
    return Intl.message(
      'Login failed',
      name: 'loginFailed',
      desc: '',
      args: [],
    );
  }

  /// `Session ID could not be obtained`
  String get sessionError {
    return Intl.message(
      'Session ID could not be obtained',
      name: 'sessionError',
      desc: '',
      args: [],
    );
  }

  /// `Settings`
  String get settings {
    return Intl.message('Settings', name: 'settings', desc: '', args: []);
  }

  /// `Language`
  String get language {
    return Intl.message('Language', name: 'language', desc: '', args: []);
  }

  /// `Theme`
  String get theme {
    return Intl.message('Theme', name: 'theme', desc: '', args: []);
  }

  /// `Light`
  String get light {
    return Intl.message('Light', name: 'light', desc: '', args: []);
  }

  /// `Dark`
  String get dark {
    return Intl.message('Dark', name: 'dark', desc: '', args: []);
  }

  /// `Red`
  String get red {
    return Intl.message('Red', name: 'red', desc: '', args: []);
  }

  /// `Green`
  String get green {
    return Intl.message('Green', name: 'green', desc: '', args: []);
  }

  /// `Blue`
  String get blue {
    return Intl.message('Blue', name: 'blue', desc: '', args: []);
  }

  /// `Favorites`
  String get favorites {
    return Intl.message('Favorites', name: 'favorites', desc: '', args: []);
  }

  /// `Favorite Movies`
  String get favorite_movies {
    return Intl.message(
      'Favorite Movies',
      name: 'favorite_movies',
      desc: '',
      args: [],
    );
  }

  /// `Movies you add to favorites will appear here.`
  String get favorite_movies_info {
    return Intl.message(
      'Movies you add to favorites will appear here.',
      name: 'favorite_movies_info',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `Movie App`
  String get movie_app {
    return Intl.message('Movie App', name: 'movie_app', desc: '', args: []);
  }

  /// `Upcoming Movies`
  String get upcoming_movies {
    return Intl.message(
      'Upcoming Movies',
      name: 'upcoming_movies',
      desc: '',
      args: [],
    );
  }

  /// `Popular Movies`
  String get popular_movies {
    return Intl.message(
      'Popular Movies',
      name: 'popular_movies',
      desc: '',
      args: [],
    );
  }

  /// `Top Rated Movies`
  String get top_rated_movies {
    return Intl.message(
      'Top Rated Movies',
      name: 'top_rated_movies',
      desc: '',
      args: [],
    );
  }

  /// `Release Date`
  String get release_date {
    return Intl.message(
      'Release Date',
      name: 'release_date',
      desc: '',
      args: [],
    );
  }

  /// `Remove from Favorites`
  String get remove_from_favorites {
    return Intl.message(
      'Remove from Favorites',
      name: 'remove_from_favorites',
      desc: '',
      args: [],
    );
  }

  /// `Add to Favorites`
  String get add_to_favorites {
    return Intl.message(
      'Add to Favorites',
      name: 'add_to_favorites',
      desc: '',
      args: [],
    );
  }

  /// `Rate Movie`
  String get rate_movie {
    return Intl.message('Rate Movie', name: 'rate_movie', desc: '', args: []);
  }

  /// `Add to Watchlist`
  String get add_to_watchlist {
    return Intl.message(
      'Add to Watchlist',
      name: 'add_to_watchlist',
      desc: '',
      args: [],
    );
  }

  /// `Remove from Watchlist`
  String get remove_from_watchlist {
    return Intl.message(
      'Remove from Watchlist',
      name: 'remove_from_watchlist',
      desc: '',
      args: [],
    );
  }

  /// `Give Rating`
  String get give_rating {
    return Intl.message('Give Rating', name: 'give_rating', desc: '', args: []);
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Submit Rating`
  String get submit_rating {
    return Intl.message(
      'Submit Rating',
      name: 'submit_rating',
      desc: '',
      args: [],
    );
  }

  /// `Please select a star rating.`
  String get please_select_rating {
    return Intl.message(
      'Please select a star rating.',
      name: 'please_select_rating',
      desc: '',
      args: [],
    );
  }

  /// `You must be logged in to add to favorites.`
  String get not_logged_in {
    return Intl.message(
      'You must be logged in to add to favorites.',
      name: 'not_logged_in',
      desc: '',
      args: [],
    );
  }

  /// `Favorite action failed.`
  String get favorite_failed {
    return Intl.message(
      'Favorite action failed.',
      name: 'favorite_failed',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get exit {
    return Intl.message('Logout', name: 'exit', desc: '', args: []);
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'tr'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
