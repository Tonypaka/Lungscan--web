class MockAuth {
  static String? _email;
  static String? _password;

  static bool register(String email, String password) {
    _email = email;
    _password = password;
    return true;
  }

  static bool login(String email, String password) {
    return email == _email && password == _password;
  }

  static bool get hasUser => _email != null;
}
