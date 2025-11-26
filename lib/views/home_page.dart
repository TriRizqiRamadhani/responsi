import 'package:flutter/material.dart';
import 'package:responsi/controllers/articles_controllers.dart';
import 'package:responsi/controllers/favorite_controllers.dart';
import 'package:responsi/models/articles.dart';
import '../models/user.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  final User user;
  final ArticleController articleController;
  final FavoriteController favoriteController;
  final Future<void> Function() onLogout;

  const HomePage({
    super.key,
    required this.user,
    required this.articleController,
    required this.favoriteController,
    required this.onLogout,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _selectedMenu = 'articles';

  @override
  void initState() {
    super.initState();
    _loadArticles(_selectedMenu);
  }

  Future<void> _loadArticles(String menu) async {
    setState(() {});
    await widget.articleController.loadArticles(menu);
    if (!mounted) return;
    setState(() {
      _selectedMenu = menu;
    });
  }

  Widget _buildMenuButton(String menu, String label) {
    final isSelected = _selectedMenu == menu;
    return Expanded(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isSelected ? null : Colors.grey[400],
        ),
        onPressed: () => _loadArticles(menu),
        child: Text(label),
      ),
    );
  }

  void _openDetail(Article article) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => DetailPage(article: article, menu: _selectedMenu),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.articleController;
    final favoriteController = widget.favoriteController;

    return Scaffold(
      appBar: AppBar(
        title: Text('Halo, ${widget.user.username}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              widget.onLogout();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Row(
            children: [
              _buildMenuButton('articles', 'Articles'),
              _buildMenuButton('blogs', 'Blogs'),
              _buildMenuButton('reports', 'Reports'),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            child: controller.isLoading
                ? const Center(child: CircularProgressIndicator())
                : RefreshIndicator(
                    onRefresh: () => _loadArticles(_selectedMenu),
                    child: ListView.builder(
                      itemCount: controller.articles.length,
                      itemBuilder: (context, index) {
                        final article = controller.articles[index];
                        final isFav = favoriteController.isFavorite(article.id);

                        return Card(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          child: ListTile(
                            onTap: () => _openDetail(article),
                            leading: article.imageUrl.isNotEmpty
                                ? Image.network(
                                    article.imageUrl,
                                    width: 80,
                                    height: 80,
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
                            trailing: IconButton(
                              icon: Icon(
                                isFav ? Icons.favorite : Icons.favorite_border,
                                color: isFav ? Colors.red : null,
                              ),
                              onPressed: () async {
                                await favoriteController.toggleFavorite(
                                  article,
                                );
                                if (!mounted) return;
                                setState(() {});
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
