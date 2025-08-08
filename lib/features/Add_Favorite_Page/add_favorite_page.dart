import 'package:film_app/features/Films/film_app.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:film_app/generated/l10n.dart';

const String apiKey = 'eab21f1811219985043a54d51fa4ee39';

class AddFavoritePage extends StatefulWidget {
  @override
  _AddFavoritePageState createState() => _AddFavoritePageState();
}

class _AddFavoritePageState extends State<AddFavoritePage> {
  late Future<List<dynamic>> _favoriteMovies;

  @override
  void initState() {
    super.initState();
    _favoriteMovies = _fetchFavoriteMovies();
  }

  Future<List<dynamic>> _fetchFavoriteMovies() async {
    final prefs = await SharedPreferences.getInstance();
    final sessionId = prefs.getString('session_id') ?? '';
    final accountId = prefs.getInt('account_id')?.toString() ?? '';

    if (sessionId.isEmpty || accountId.isEmpty) {
      return [];
    }

    try {
      final favoriteMovieIds = await fetchFavoriteMovieIds(
        sessionId: sessionId,
        accountId: accountId,
      );

      List<dynamic> movies = [];
      for (int movieId in favoriteMovieIds) {
        final url =
            'https://api.themoviedb.org/3/movie/$movieId?api_key=$apiKey&language=tr-TR';
        final response = await http.get(Uri.parse(url));

        if (response.statusCode == 200) {
          movies.add(json.decode(response.body));
        } else {
          print('Film detayları alınamadı: $movieId');
        }
      }
      return movies;
    } catch (e) {
      print('Favori filmler alınırken hata oluştu: $e');
      throw Exception('Favori filmler alınırken bir hata oluştu.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          s.favorite_movies,
          style: TextStyle(color: Colors.red, fontSize: 28),
        ),
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: FutureBuilder<List<dynamic>>(
        future: _favoriteMovies,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Text('${snapshot.error}', textAlign: TextAlign.center),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, color: Colors.red, size: 80),
                  SizedBox(height: 20),
                  Text(
                    s.favorite_movies,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black54,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          } else {
            final movies = snapshot.data!;
            return GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.58,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: movies.length,
              itemBuilder: (context, index) {
                final movie = movies[index];
                return MovieCard(movie: movie);
              },
            );
          }
        },
      ),
    );
  }
}

Future<List<int>> fetchFavoriteMovieIds({
  required String sessionId,
  required String accountId,
}) async {
  final url =
      'https://api.themoviedb.org/3/account/$accountId/favorite/movies?api_key=$apiKey&session_id=$sessionId';
  final response = await http.get(Uri.parse(url));

  if (response.statusCode == 200) {
    final jsonData = json.decode(response.body);
    final List<dynamic> results = jsonData['results'];
    return results.map((movie) => movie['id'] as int).toList();
  } else {
    throw Exception('Favori filmler alınamadı: ${response.statusCode}');
  }
}
