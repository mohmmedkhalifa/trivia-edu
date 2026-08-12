import 'dart:convert';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:http/http.dart' as http;
import '../models/question.dart';
import 'translation_service.dart';

class ApiService {
  static const _baseUrl = 'https://opentdb.com/api.php';
  static const _tokenUrl = 'https://opentdb.com/api_token.php';

  String? _token;

  Future<void> _checkConnectivity() async {
    final result = await Connectivity().checkConnectivity();
    if (result.contains(ConnectivityResult.none)) {
      throw Exception('NO_INTERNET');
    }
  }

  Future<String> fetchToken() async {
    final uri = Uri.parse(
      _tokenUrl,
    ).replace(queryParameters: {'command': 'request'});
    final response = await http.get(uri);
    final body = json.decode(response.body) as Map<String, dynamic>;
    _token = body['token'] as String;
    return _token!;
  }

  Future<void> resetToken() async {
    if (_token == null) return;
    final uri = Uri.parse(
      _tokenUrl,
    ).replace(queryParameters: {'command': 'reset', 'token': _token});
    await http.get(uri);
    _token = null;
  }

  Future<List<Question>> fetchQuestions({
    String? difficulty,
    int? categoryId,
    String? locale,
    int retries = 3,
  }) async {
    await _checkConnectivity();
    if (_token == null) await fetchToken();

    final query = <String, String>{
      'amount': '10',
      'type': 'multiple',
      'encode': 'base64',
      'token': _token!,
    };
    if (difficulty != null) query['difficulty'] = difficulty;
    if (categoryId != null) query['category'] = categoryId.toString();

    final uri = Uri.parse(_baseUrl).replace(queryParameters: query);
    final response = await http.get(uri);
    final body = json.decode(response.body) as Map<String, dynamic>;
    final code = body['response_code'] as int;

    switch (code) {
      case 0:
        final results = body['results'] as List<dynamic>;
        final decoded = results
            .map((e) => _decodeQuestion(e as Map<String, dynamic>))
            .toList();
        if (locale == 'ar') {
          return _translateAndBuild(decoded);
        }
        return decoded.map((e) => Question.fromDecoded(e)).toList();
      case 1:
        throw Exception(
          'No Results - The API does not have enough questions for your query.',
        );
      case 2:
        throw Exception(
          'Invalid Parameter - Arguments passed in are not valid.',
        );
      case 3:
        if (retries > 0) {
          await fetchToken();
          return fetchQuestions(
            difficulty: difficulty,
            categoryId: categoryId,
            locale: locale,
            retries: retries - 1,
          );
        }
        throw Exception('Token Not Found - could not create a valid session.');
      case 4:
        if (retries > 0) {
          await resetToken();
          await fetchToken();
          return fetchQuestions(
            difficulty: difficulty,
            categoryId: categoryId,
            locale: locale,
            retries: retries - 1,
          );
        }
        throw Exception('Token empty - all questions exhausted after retries.');
      case 5:
        if (retries > 0) {
          await Future.delayed(const Duration(seconds: 5));
          return fetchQuestions(
            difficulty: difficulty,
            categoryId: categoryId,
            locale: locale,
            retries: retries - 1,
          );
        }
        throw Exception('Rate limited after retries.');
      default:
        throw Exception('Unknown response code: $code');
    }
  }

  Map<String, dynamic> _decodeQuestion(Map<String, dynamic> json) {
    String decode(String value) => utf8.decode(base64.decode(value));
    return {
      'category': decode(json['category'] as String),
      'difficulty': decode(json['difficulty'] as String),
      'question': decode(json['question'] as String),
      'correct_answer': decode(json['correct_answer'] as String),
      'incorrect_answers': (json['incorrect_answers'] as List<dynamic>)
          .map((e) => decode(e as String))
          .toList(),
    };
  }

  Future<List<Question>> _translateAndBuild(
    List<Map<String, dynamic>> decoded,
  ) async {
    final futures = <Future<Map<String, dynamic>>>[];
    for (final item in decoded) {
      futures.add(_translateSingle(item));
    }
    try {
      final results = await Future.wait(futures).timeout(
        const Duration(seconds: 10),
      );
      return results
          .whereType<Map<String, dynamic>>()
          .map((e) => Question.fromDecoded(e))
          .toList();
    } catch (_) {
      return decoded.map((e) => Question.fromDecoded(e)).toList();
    }
  }

  Future<String> _safeTranslate(String text) async {
    try {
      return await TranslationService.translateText(text);
    } catch (_) {
      return text;
    }
  }

  Future<Map<String, dynamic>> _translateSingle(
    Map<String, dynamic> item,
  ) async {
    final questionText = item['question'] as String;
    final correct = item['correct_answer'] as String;
    final incorrect = List<String>.from(item['incorrect_answers'] as List);

    final allTexts = [questionText, correct, ...incorrect];
    final translated = await Future.wait(allTexts.map(_safeTranslate));

    return {
      'category': item['category'],
      'difficulty': item['difficulty'],
      'question': translated[0],
      'correct_answer': translated[1],
      'incorrect_answers': translated.sublist(2),
    };
  }
}
