import 'package:responsi/models/articles.dart';
import '../services/local_storage_service.dart';

class FavoriteController {
  final LocalStorageService localStorageService;

  List<Article> favorites = [];

  FavoriteController(this.localStorageService);

  Future<void> loadFavorites() async {
    favorites = await localStorageService.getFavorites();
  }

  bool isFavorite(int id) {
    return favorites.any((a) => a.id == id);
  }

  Future<void> toggleFavorite(Article article) async {
    if (isFavorite(article.id)) {
      favorites.removeWhere((a) => a.id == article.id);
    } else {
      favorites.add(article);
    }
    await localStorageService.saveFavorites(favorites);
  }

  Future<void> removeFavorite(Article article) async {
    favorites.removeWhere((a) => a.id == article.id);
    await localStorageService.saveFavorites(favorites);
  }
}
