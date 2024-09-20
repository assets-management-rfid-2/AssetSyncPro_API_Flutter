class LoginService {
  // Validate the hardcoded login credentials
  static bool validateLogin(String username, String password) {
    const hardcodedUsers = {
      'admin': 'admin',
      'demo': 'demo',
    };

    return hardcodedUsers[username] == password;
  }
}
