import 'dart:convert';
import 'package:http/http.dart' as http;

class TranslationService {
  static Future<String> translateText(String text) async {
    final uri = Uri.parse(
      'https://translate.googleapis.com/translate_a/single',
    ).replace(queryParameters: {
      'client': 'gtx',
      'sl': 'en',
      'tl': 'ar',
      'dt': 't',
      'q': text,
    });

    final response = await http.get(uri).timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw Exception('Translation API error: ${response.statusCode}');
    }

    final body = json.decode(response.body);
    if (body is List && body.isNotEmpty) {
      final sentences = body[0];
      if (sentences is List && sentences.isNotEmpty) {
        return (sentences.first as List).first as String;
      }
    }
    return text;
  }
}
