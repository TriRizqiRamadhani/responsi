import 'package:flutter/material.dart';
import 'package:responsi/controllers/auth_controllers.dart';
import 'package:responsi/controllers/articles_controllers.dart';
import 'package:responsi/controllers/favorite_controllers.dart';
import 'package:responsi/models/user.dart';
import 'main_page.dart';

class LoginPage extends StatefulWidget {
  final AuthController authController;
  final ArticleController articleController;
  final FavoriteController favoriteController;

  const LoginPage({
    super.key,
    required this.authController,
    required this.articleController,
    required this.favoriteController,
  });

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  String? _error;

  Future<void> _onLogin() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    final success = await widget.authController.login(
      _usernameController.text.trim(),
      _passwordController.text.trim(),
    );

    setState(() {
      _isLoading = false;
    });

    if (!success) {
      setState(() {
        _error = 'Username dan password tidak boleh kosong';
      });
      return;
    }

    final User? user = await widget.authController.getCurrentUser();
    if (!mounted) return;

    if (user != null) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => MainPage(
            user: user,
            articleController: widget.articleController,
            favoriteController: widget.favoriteController,
            authController: widget.authController,
          ),
        ),
      );
    } else {
      setState(() {
        _error = 'Gagal menyimpan data user';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _usernameController,
              decoration: const InputDecoration(labelText: 'Username'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Password'),
            ),
            const SizedBox(height: 16),
            if (_error != null)
              Text(_error!, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _onLogin,
                child: _isLoading
                    ? const CircularProgressIndicator()
                    : const Text('Login'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
