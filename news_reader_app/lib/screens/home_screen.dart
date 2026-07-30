import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';
import '../widgets/article_card.dart';
import 'bookmark_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> categories = [
    'general',
    'technology',
    'sports',
    'business',
    'entertainment',
    'science',
    'health'
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        Provider.of<NewsProvider>(context, listen: false).fetchNews(refresh: true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final newsProvider = Provider.of<NewsProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('News Reader'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SearchScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.bookmark),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const BookmarkScreen()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Category Horizontal Tabs
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = newsProvider.selectedCategory == category;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 8.0),
                  child: ChoiceChip(
                    label: Text(category.toUpperCase()),
                    selected: isSelected,
                    onSelected: (selected) {
                      if (selected) {
                        newsProvider.changeCategory(category);
                      }
                    },
                  ),
                );
              },
            ),
          ),
          // Main News Feed with Refresh Indicator
          Expanded(
            child: newsProvider.isLoading && newsProvider.articles.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : newsProvider.hasError
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('Error loading news. Please check your internet.'),
                            const SizedBox(height: 10),
                            ElevatedButton(
                              onPressed: () => newsProvider.fetchNews(refresh: true),
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: () => newsProvider.fetchNews(refresh: true),
                        child: ListView.builder(
                          itemCount: newsProvider.articles.length,
                          itemBuilder: (context, index) {
                            return ArticleCard(article: newsProvider.articles[index]);
                          },
                        ),
                      ),
          ),
        ],
      ),
    );
  }
}