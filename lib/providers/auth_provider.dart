import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  static const String _isLoggedInKey = '_is_logged_in';
  static const String _isUserEmailKey = 'user_email';
  static const String _usernameKey = 'user_name';
  static const String _passwordKey = 'user_password';

  bool _isLoggedIn = false;
  bool _isLoading = false;
  String? _userEmail;
  String? _username;
  String? _errorMessage;

  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;
  String? get userEmail => _userEmail;
  String? get username => _username;
  String? get errorMessage => _errorMessage;

  /// Khởi tạo AuthProvider, đọc dữ liệu từ SharedPreferences
  Future<void> initializeAuth() async {
    _isLoading = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool(_isLoggedInKey) ?? false;

    if (_isLoggedIn) {
      _userEmail = prefs.getString(_isUserEmailKey);
      _username = prefs.getString(_usernameKey);
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Lưu trạng thái đăng nhập
  Future<void> login(String email, String username) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, true);
    await prefs.setString(_isUserEmailKey, email);
    await prefs.setString(_usernameKey, username);

    _isLoggedIn = true;
    _userEmail = email;
    _username = username;
    notifyListeners();
  }

  /// Logout
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_isLoggedInKey);
    await prefs.remove(_isUserEmailKey);
    await prefs.remove(_usernameKey);

    _isLoggedIn = false;
    _userEmail = null;
    _username = null;
    notifyListeners();
  }
}
