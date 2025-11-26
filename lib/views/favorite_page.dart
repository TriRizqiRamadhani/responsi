import 'package:flutter/material.dart';
import 'package:responsi/controllers/favorite_controllers.dart';
import 'package:responsi/models/articles.dart';
import 'detail_page.dart';

class FavoritePage extends StatefulWidget {
  final FavoriteController favoriteController;

  const FavoritePage({super.key, required this.favoriteController});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    await widget.favoriteController.loadFavorites();
    if (!mounted) return;
    setState(() {});
  }

  void _openDetail(Article article) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => DetailPage(article: article, menu: 'favorite'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final favorites = widget.favoriteController.favorites;

    return Scaffold(
      appBar: AppBar(title: const Text('Favorite')),
      body: favorites.isEmpty
          ? const Center(child: Text('Belum ada data favorite'))
          : RefreshIndicator(
              onRefresh: _loadFavorites,
              child: ListView.builder(
                itemCount: favorites.length,
                itemBuilder: (context, index) {
                  final article = favorites[index];

                  return Dismissible(
                    key: ValueKey(article.id),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      color: Colors.red,
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: const Icon(Icons.delete, color: Colors.white),
                    ),
                    onDismissed: (_) async {
                      await widget.favoriteController.removeFavorite(article);
                      if (!mounted) return;
                      setState(() {});
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Favorite dihapus')),
                      );
                    },
                    child: ListTile(
                      onTap: () => _openDetail(article),
                      leading: article.imageUrl.isNotEmpty
                          ? Image.network(
                              article.imageUrl,
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  const Icon(Icons.image_not_supported),
                            )
                          : const Icon(Icons.image),
                      title: Text(
                        article.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Text(
                        article.publishedAt,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
