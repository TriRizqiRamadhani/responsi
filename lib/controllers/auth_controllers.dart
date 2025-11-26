import 'package:responsi/models/user.dart';
import 'package:responsi/services/local_storage_service.dart';

class AuthController {
  final LocalStorageService localStorageService;

  AuthController(this.localStorageService);

  Future<bool> login(String username, String password) async {
    if (username.isEmpty || password.isEmpty) {
      return false;
    }

    final user = User(username: username, password: password);
    await localStorageService.saveUser(user);
    return true;
  }

  Future<User?> getCurrentUser() {
    return localStorageService.getUser();
  }

  Future<void> logout() {
    return localStorageService.clearUser();
  }
}
