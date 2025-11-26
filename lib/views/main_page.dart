import 'package:flutter/material.dart';
import 'package:responsi/controllers/articles_controllers.dart';
import 'package:responsi/controllers/auth_controllers.dart';
import 'package:responsi/controllers/favorite_controllers.dart';
import '../models/user.dart';
import 'home_page.dart';
import 'favorite_page.dart';
import 'login_page.dart';

class MainPage extends StatefulWidget {
  final User user;
  final ArticleController articleController;
  final FavoriteController favoriteController;
  final AuthController authController;

  const MainPage({
    super.key,
    required this.user,
    required this.articleController,
    required this.favoriteController,
    required this.authController,
  });

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  Future<void> _logout() async {
    await widget.authController.logout();
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => LoginPage(
          authController: widget.authController,
          articleController: widget.articleController,
          favoriteController: widget.favoriteController,
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    // Load favorites sekali di awal
    widget.favoriteController.loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        user: widget.user,
        articleController: widget.articleController,
        favoriteController: widget.favoriteController,
        onLogout: _logout,
      ),
      FavoritePage(favoriteController: widget.favoriteController),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) {
          setState(() {
            _selectedIndex = i;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorite',
          ),
        ],
      ),
    );
  }
}
