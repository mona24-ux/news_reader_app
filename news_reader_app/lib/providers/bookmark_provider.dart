import 'package:flutter/material.dart';
import '../models/article_model.dart';
import '../services/db_service.dart';

class BookmarkProvider with ChangeNotifier {
  List<ArticleModel> _bookmarks = [];

  List<ArticleModel> get bookmarks => _bookmarks;

  // Bookmarks Load Karna
  Future<void> loadBookmarks() async {
    _bookmarks = await DBService.getBookmarks();
    notifyListeners();
  }

  // Toggle Bookmark (Add ya Remove)
  Future<void> toggleBookmark(ArticleModel article) async {
    bool exists = await DBService.isBookmarked(article.url);
    if (exists) {
      await DBService.deleteBookmark(article.url);
    } else {
      await DBService.insertBookmark(article);
    }
    await loadBookmarks();
  }

  // Check whether bookmarked
  bool isBookmarked(String url) {
    return _bookmarks.any((item) => item.url == url);
  }
}