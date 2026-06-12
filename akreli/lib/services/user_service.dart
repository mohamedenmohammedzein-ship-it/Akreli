import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_profile.dart';
import 'remote_api_service.dart';

class AuthResult {
  const AuthResult.success({
    required this.user,
    required this.token,
  }) : message = null;

  const AuthResult.failure(this.message)
      : user = null,
        token = null;

  final UserProfile? user;
  final String? token;
  final String? message;

  bool get isSuccess => user != null && token != null;
}

class UserService {
  const UserService(
      {RemoteApiService remoteApiService = const RemoteApiService()})
      : _remoteApiService = remoteApiService;

  static const _currentUserIdKey = 'auth_current_user_id';
  static const _currentUserNameKey = 'auth_current_user_name';
  static const _currentUserEmailKey = 'auth_current_user_email';
  static const _currentUserPhoneKey = 'auth_current_user_phone';
  static const _authTokenKey = 'auth_token';

  final RemoteApiService _remoteApiService;

  Future<UserProfile?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final id = prefs.getString(_currentUserIdKey);
    final fullName = prefs.getString(_currentUserNameKey);
    final email = prefs.getString(_currentUserEmailKey);
    final phoneNumber = prefs.getString(_currentUserPhoneKey);

    if (id == null ||
        fullName == null ||
        email == null ||
        phoneNumber == null) {
      return null;
    }

    return UserProfile(
      id: id,
      fullName: fullName,
      email: email,
      phoneNumber: phoneNumber,
    );
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_authTokenKey);
  }

  Future<AuthResult> signIn({
    required String email,
    required String password,
  }) async {
    final session = await _remoteApiService.signIn(
      email: email,
      password: password,
    );

    if (session == null) {
      return const AuthResult.failure('Identifiants incorrects.');
    }

    await _saveSession(session);
    return AuthResult.success(user: session.user, token: session.token);
  }

  Future<AuthResult> signUp({
    required String fullName,
    required String email,
    required String phoneNumber,
    required String password,
  }) async {
    final session = await _remoteApiService.signUp(
      fullName: fullName,
      email: email,
      phoneNumber: phoneNumber,
      password: password,
    );

    if (session == null) {
      return const AuthResult.failure('Un compte existe deja avec cet email.');
    }

    await _saveSession(session);
    return AuthResult.success(user: session.user, token: session.token);
  }

  Future<void> signOut() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentUserIdKey);
    await prefs.remove(_currentUserNameKey);
    await prefs.remove(_currentUserEmailKey);
    await prefs.remove(_currentUserPhoneKey);
    await prefs.remove(_authTokenKey);
  }

  Future<void> updateCurrentUser(UserProfile user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_currentUserIdKey, user.id);
    await prefs.setString(_currentUserNameKey, user.fullName);
    await prefs.setString(_currentUserEmailKey, user.email);
    await prefs.setString(_currentUserPhoneKey, user.phoneNumber);
  }

  Future<void> _saveSession(RemoteAuthSession session) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_currentUserIdKey, session.user.id);
    await prefs.setString(_currentUserNameKey, session.user.fullName);
    await prefs.setString(_currentUserEmailKey, session.user.email);
    await prefs.setString(_currentUserPhoneKey, session.user.phoneNumber);
    await prefs.setString(_authTokenKey, session.token);
  }
}
