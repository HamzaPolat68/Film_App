import 'dart:convert';
import 'package:http/http.dart' as http;

const String apiKey = 'eab21f1811219985043a54d51fa4ee39';

Future<void> addFavorite({
  required String sessionId,
  required String accountId,
  required int movieId,
  required bool isFavorite,
}) async {
  final url =
      'https://api.themoviedb.org/3/account/$accountId/favorite?session_id=$sessionId&api_key=$apiKey';

  final response = await http.post(
    Uri.parse(url),
    headers: <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: jsonEncode(<String, dynamic>{
      'media_type': 'movie',
      'media_id': movieId,
      'favorite': isFavorite,
    }),
  );

  if (response.statusCode == 200 || response.statusCode == 201) {
    print('Favori durumu güncellendi: $isFavorite');
  } else {
    print(
      'Favori işlemi başarısız. Status kodu: ${response.statusCode}, Hata: ${response.body}',
    );
    throw Exception('Favori durumu güncellenemedi.');
  }
}

Future<List<int>> fetchFavoriteMovieIds({
  required String sessionId,
  required String accountId,
}) async {
  final url =
      'https://api.themoviedb.org/3/account/$accountId/favorite/movies?session_id=$sessionId&api_key=$apiKey&language=tr-TR&page=1';

  final response = await http.get(Uri.parse(url));

  if (response.statusCode == 200) {
    final jsonData = json.decode(response.body);
    final List<dynamic> results = jsonData['results'];
    return results.map((movie) => movie['id'] as int).toList();
  } else {
    print(
      'Favori filmler alınamadı. Status kodu: ${response.statusCode}, Hata: ${response.body}',
    );
    throw Exception('Favori filmler alınamadı!');
  }
}
