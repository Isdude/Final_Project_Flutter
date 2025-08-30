class UserData {
  static final List<Map<String, String>> _users = [];

  static void addUser(String email, String username, String password) {
    _users.add({
      "email": email,
      "username": username,
      "password": password,
    });
  }

  static Map<String, String>? getUser(String email, String password) {
    try {
      return _users.firstWhere(
        (user) => user["email"] == email && user["password"] == password,
      );
    } catch (e) {
      return null;
    }
  }
}
