import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/bookmark_provider.dart';
import '../widgets/article_card.dart';

class BookmarkScreen extends StatelessWidget {
  const BookmarkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookmarkProvider = Provider.of<BookmarkProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Bookmarks'),
      ),
      body: bookmarkProvider.bookmarks.isEmpty
          ? const Center(
              child: Text(
                'No bookmarked articles yet.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: bookmarkProvider.bookmarks.length,
              itemBuilder: (context, index) {
                return ArticleCard(article: bookmarkProvider.bookmarks[index]);
              },
            ),
    );
  }
}