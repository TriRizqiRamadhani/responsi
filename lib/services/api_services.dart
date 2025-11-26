import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:responsi/models/articles.dart';

class ApiService {
  static const String _baseUrl = 'https://api.spaceflightnewsapi.net/v4';

  Future<List<Article>> fetchArticles(String menu) async {
    final uri = Uri.parse('$_baseUrl/$menu');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final results = data['results'] as List<dynamic>;
      return results.map((e) => Article.fromJson(e)).toList();
    } else {
      throw Exception('Gagal load $menu: ${response.statusCode}');
    }
  }

  Future<Article> fetchDetail(String menu, int id) async {
    final uri = Uri.parse('$_baseUrl/$menu/$id');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      return Article.fromJson(data);
    } else {
      throw Exception('Gagal load detail: ${response.statusCode}');
    }
  }
}
