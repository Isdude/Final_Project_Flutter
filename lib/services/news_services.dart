// lib/services/news_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_article.dart';

class NewsService {
  // API key dari newsapi.org
  static const String apiKey = 'ec35abde205e4197ace17af7836a0bb8';
  static const String _base = 'newsapi.org';

  // Ambil top headlines (country default 'id', category default 'sports')
  Future<List<NewsArticle>> fetchTopHeadlines({
    String country = 'us',
    String category = 'sports',
    int pageSize = 20,
  }) async {

    final uri = Uri.https(_base, '/v2/top-headlines', {
      'country': country,
      'category': category,
      'pageSize': pageSize.toString(),
      'apiKey': apiKey,
    });

    final res = await http.get(uri);
    if (res.statusCode == 200) {
      final Map<String, dynamic> j = json.decode(res.body);
      if ((j['status'] ?? '') != 'ok') {
        throw Exception('API error: ${j['message'] ?? 'unknown'}');
      }
      final List articles = j['articles'] ?? [];
      return articles.map((a) => NewsArticle.fromJson(a)).toList();
    } else {
      throw Exception('Failed to fetch news (status ${res.statusCode})');
    }
  }
}
