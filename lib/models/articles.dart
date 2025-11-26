import 'dart:convert';

class Article {
  final int id;
  final String title;
  final String imageUrl;
  final String summary;
  final String publishedAt;
  final String url;

  Article({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.summary,
    required this.publishedAt,
    required this.url,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id'].toString()) ?? 0,
      title: json['title'] ?? '',
      imageUrl: json['image_url'] ?? '',
      summary: json['summary'] ?? '',
      publishedAt: json['published_at'] ?? '',
      url: json['url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'image_url': imageUrl,
      'summary': summary,
      'published_at': publishedAt,
      'url': url,
    };
  }

  static Article fromJsonString(String jsonStr) {
    return Article.fromJson(jsonDecode(jsonStr));
  }

  String toJsonString() {
    return jsonEncode(toJson());
  }
}
