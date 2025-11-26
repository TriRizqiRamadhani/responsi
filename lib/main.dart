import 'package:flutter/material.dart';
import 'controllers/articles_controllers.dart';
import 'controllers/auth_controllers.dart';
import 'controllers/favorite_controllers.dart';
import 'models/user.dart';
import 'services/api_services.dart';
import 'services/local_storage_service.dart';
import 'views/login_page.dart';
import 'views/main_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Inisialisasi service & controller (single instance)
    final apiService = ApiService();
    final localStorageService = LocalStorageService();

    final authController = AuthController(localStorageService);
    final articleController = ArticleController(apiService);
    final favoriteController = FavoriteController(localStorageService);

    return MaterialApp(
      title: 'Spaceflight News',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: FutureBuilder<User?>(
        future: authController.getCurrentUser(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          final user = snapshot.data;
          if (user != null) {
            return MainPage(
              user: user,
              articleController: articleController,
              favoriteController: favoriteController,
              authController: authController,
            );
          }

          return LoginPage(
            authController: authController,
            articleController: articleController,
            favoriteController: favoriteController,
          );
        },
      ),
    );
  }
}
