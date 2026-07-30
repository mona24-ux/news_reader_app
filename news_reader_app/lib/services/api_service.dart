import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article_model.dart';

class ApiService {
  // Free public API key test karne ke liye
  static const String _apiKey = 'c9d64d50eb7343e8838a5c3ed6f6f9fa'; 
  static const String _baseUrl = 'https://newsapi.org/v2';

  // 1. Top Headlines fetch karna (Category & Pagination supported)
  static Future<List<ArticleModel>> fetchNews({
    String category = 'general',
    int page = 1,
    int pageSize = 10,
  }) async {
    final url = Uri.parse(
      '$_baseUrl/top-headlines?country=us&category=$category&page=$page&pageSize=$pageSize&apiKey=$_apiKey',
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> articlesJson = data['articles'] ?? [];

        return articlesJson.map((json) => ArticleModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load news: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network Error: $e');
    }
  }

  // 2. Search News by Keyword
  static Future<List<ArticleModel>> searchNews(String query) async {
    if (query.isEmpty) return [];

    final url = Uri.parse(
      '$_baseUrl/everything?q=$query&apiKey=$_apiKey',
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> articlesJson = data['articles'] ?? [];

        return articlesJson.map((json) => ArticleModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to search news');
      }
    } catch (e) {
      throw Exception('Search Error: $e');
    }
  }
}