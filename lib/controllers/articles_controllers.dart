import 'package:responsi/models/articles.dart';
import 'package:responsi/services/api_services.dart';

class ArticleController {
  final ApiService apiService;

  ArticleController(this.apiService);

  List<Article> articles = [];
  String currentMenu = 'articles';
  bool isLoading = false;

  Future<void> loadArticles(String menu) async {
    isLoading = true;
    currentMenu = menu;
    articles = await apiService.fetchArticles(menu);
    isLoading = false;
  }

  Future<Article> loadDetail(String menu, int id) {
    return apiService.fetchDetail(menu, id);
  }
}
