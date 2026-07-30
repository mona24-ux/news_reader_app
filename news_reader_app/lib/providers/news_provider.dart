import 'package:flutter/material.dart';
import '../models/article_model.dart';
import '../services/api_service.dart';

class NewsProvider with ChangeNotifier {
  List<ArticleModel> _articles = [];
  bool _isLoading = false;
  bool _hasError = false;
  String _errorMessage = '';
  String _selectedCategory = 'general';
  int _page = 1;
  bool _hasMore = true;

  List<ArticleModel> get articles => _articles;
  bool get isLoading => _isLoading;
  bool get hasError => _hasError;
  String get errorMessage => _errorMessage;
  String get selectedCategory => _selectedCategory;
  bool get hasMore => _hasMore;

  // News Fetch Karna (Initial & Pull to Refresh)
  Future<void> fetchNews({bool refresh = false}) async {
    if (refresh) {
      _page = 1;
      _articles = [];
      _hasMore = true;
    }

    _isLoading = true;
    _hasError = false;
    notifyListeners();

    try {
      List<ArticleModel> newArticles = await ApiService.fetchNews(
        category: _selectedCategory,
        page: _page,
      );

      if (newArticles.isEmpty) {
        _hasMore = false;
      } else {
        _articles.addAll(newArticles);
        _page++;
      }
    } catch (e) {
      _hasError = true;
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Category Filter Change Karna
  void changeCategory(String category) {
    if (_selectedCategory != category) {
      _selectedCategory = category;
      fetchNews(refresh: true);
    }
  }
}