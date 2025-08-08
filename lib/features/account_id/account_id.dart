import 'dart:convert';

import 'package:http/http.dart' as http;

Future<int?> getAccountId(String apiKey, String sessionId) async {
  final url = Uri.parse(
    'https://api.themoviedb.org/3/account?api_key=$apiKey&session_id=$sessionId',
  );

  final response = await http.get(url);

  if (response.statusCode == 200) {
    final jsonBody = json.decode(response.body);
    return jsonBody['id']; // account_id burada geliyor
  } else {
    print('Account bilgisi alınamadı: ${response.body}');
    return null;
  }
}
