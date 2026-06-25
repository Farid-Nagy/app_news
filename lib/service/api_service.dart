import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';

class ApiService {
  static const String _baseUrl = 'https://newsapi.org/v2/top-headlines';
  static const String _apiKey = '4a227bc8fa5540f389918c85be70cd8d';
  static const String _defaultCountry = 'us';

  static Future<List<NewsModel>> getData({
    String? category,
    String country = _defaultCountry,
  }) async {
    final uri = Uri.parse(_baseUrl).replace(
      queryParameters: {
        'country': country,
        'apiKey': _apiKey,
        if (category != null && category.isNotEmpty) 'category': category,
      },
    );

    try {
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        if (data['status'] == 'ok') {
          List<dynamic> articles = data['articles'] ?? [];
          return articles.map((json) => NewsModel.fromJson(json)).toList();
        } else {
          throw Exception('API error: ${data['message'] ?? 'Unknown error'}');
        }
      } else {
        throw Exception('Failed to load news (HTTP ${response.statusCode})');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}
