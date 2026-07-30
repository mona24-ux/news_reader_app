class ArticleModel {
  final String title;
  final String description;
  final String url;
  final String urlToImage;
  final String sourceName;
  final String publishedAt;

  ArticleModel({
    required this.title,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.sourceName,
    required this.publishedAt,
  });

  // API JSON data ko Dart Object me convert karne ke liye
  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      title: json['title'] ?? 'No Title Available',
      description: json['description'] ?? 'No Description Available',
      url: json['url'] ?? '',
      urlToImage: json['urlToImage'] ?? 'https://via.placeholder.com/150',
      sourceName: json['source'] != null && json['source']['name'] != null 
          ? json['source']['name'] 
          : 'Unknown Source',
      publishedAt: json['publishedAt'] ?? '',
    );
  }

  // Sqflite Database (Offline Bookmarks) ke liye map me convert karna
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'url': url,
      'urlToImage': urlToImage,
      'sourceName': sourceName,
      'publishedAt': publishedAt,
    };
  }

  // Database se local save hui news parhne ke liye
  factory ArticleModel.fromMap(Map<String, dynamic> map) {
    return ArticleModel(
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      url: map['url'] ?? '',
      urlToImage: map['urlToImage'] ?? '',
      sourceName: map['sourceName'] ?? '',
      publishedAt: map['publishedAt'] ?? '',
    );
  }
}