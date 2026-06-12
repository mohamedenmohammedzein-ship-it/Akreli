import 'package:flutter/material.dart';

import '../models/user_profile.dart';
import '../services/user_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider({UserService userService = const UserService()})
      : _userService = userService {
    _loadSession();
  }

  final UserService _userService;

  UserProfile? _user;
  String? _token;
  bool _isLoading = true;
  String? _errorMessage;

  UserProfile? get user => _user;
  String? get token => _token;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _user != null;

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    _setBusy();
    final result = await _userService.signIn(email: email, password: password);
    _applyResult(result);
  }

  Future<void> signUp({
    required String fullName,
    required String email,
    required String phoneNumber,
    required String password,
  }) async {
    _setBusy();
    final result = await _userService.signUp(
      fullName: fullName,
      email: email,
      phoneNumber: phoneNumber,
      password: password,
    );
    _applyResult(result);
  }

  Future<void> signOut() async {
    await _userService.signOut();
    _user = null;
    _token = null;
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> updateProfile({
    required String fullName,
    required String phoneNumber,
  }) async {
    final currentUser = _user;
    if (currentUser == null) return;

    final updatedUser = currentUser.copyWith(
      fullName: fullName.trim(),
      phoneNumber: phoneNumber.trim(),
    );
    _user = updatedUser;
    notifyListeners();
    await _userService.updateCurrentUser(updatedUser);
  }

  Future<void> _loadSession() async {
    _user = await _userService.getCurrentUser();
    _token = await _userService.getToken();
    _isLoading = false;
    notifyListeners();
  }

  void _setBusy() {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
  }

  void _applyResult(AuthResult result) {
    _user = result.user;
    _token = result.token;
    _errorMessage = result.message;
    _isLoading = false;
    notifyListeners();
  }
}
