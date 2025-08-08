import 'dart:convert';
import 'package:http/http.dart' as http;

const String apiKey = 'eab21f1811219985043a54d51fa4ee39';

Future<String?> getRequestToken() async {
  final url = Uri.parse(
    'https://api.themoviedb.org/3/authentication/token/new?api_key=$apiKey',
  );

  final response = await http.get(url);

  if (response.statusCode == 200) {
    final data = json.decode(response.body);
    print('Request Token: ${data['request_token']}');
    return data['request_token'];
  } else {
    print('Request token alma hatası: ${response.body}');
    return null;
  }
}

Future<String?> createSession(String requestToken) async {
  final url = Uri.parse(
    'https://api.themoviedb.org/3/authentication/session/new?api_key=$apiKey',
  );

  final response = await http.post(
    url,
    headers: {'Content-Type': 'application/json'},
    body: json.encode({'request_token': requestToken}),
  );

  if (response.statusCode == 200) {
    final data = json.decode(response.body);
    print('Session ID: ${data['session_id']}');
    return data['session_id'];
  } else {
    print('Session ID alma hatası: ${response.body}');
    return null;
  }
}
