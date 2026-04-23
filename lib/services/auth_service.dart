class AuthUser {
  final String name;
  final String email;

  const AuthUser({required this.name, required this.email});
}

class AuthService {
  static bool isLoggedIn = false;
  static AuthUser? currentUser;

  // Primary credentials
  static const String _validEmail = 'Kursith@gmail.com';
  static const String _validPassword = 'aromas123';

  /// Returns true if credentials match, false otherwise.
  static bool login(String email, String password) {
    if (email.trim() == _validEmail && password == _validPassword) {
      isLoggedIn = true;
      currentUser = const AuthUser(name: 'Kurzith', email: _validEmail);
      return true;
    }
    return false;
  }

  static void logout() {
    isLoggedIn = false;
    currentUser = null;
  }
}
