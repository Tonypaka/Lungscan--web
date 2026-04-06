class MockAuth {
  static final Map<String, String> _users = {};

  static bool login(String email, String password) {
    return _users[email] == password;
  }

  static bool register(String email, String password) {
    if (_users.containsKey(email)) return false;
    _users[email] = password;
    return true;
  }
}

