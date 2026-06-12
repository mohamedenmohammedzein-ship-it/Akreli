import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/booking.dart';
import '../models/user_profile.dart';

class RemoteAuthSession {
  const RemoteAuthSession({
    required this.token,
    required this.user,
  });

  final String token;
  final UserProfile user;
}

class RemoteApiService {
  const RemoteApiService();

  static const _remoteUsersKey = 'remote_users';
  static const _remotePasswordsKey = 'remote_passwords';
  static const _remoteBookingsKey = 'remote_bookings';

  Future<RemoteAuthSession?> signIn({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    final prefs = await SharedPreferences.getInstance();
    final user = _findUserByEmail(prefs, email.trim().toLowerCase());
    final passwords = _readPasswords(prefs);

    if (user == null || passwords[user.id] != _serverHash(password)) {
      return null;
    }

    return RemoteAuthSession(token: _tokenFor(user), user: user);
  }

  Future<RemoteAuthSession?> signUp({
    required String fullName,
    required String email,
    required String phoneNumber,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    final prefs = await SharedPreferences.getInstance();
    final normalizedEmail = email.trim().toLowerCase();
    if (_findUserByEmail(prefs, normalizedEmail) != null) return null;

    final user = UserProfile(
      id: 'server-user-${DateTime.now().millisecondsSinceEpoch}',
      fullName: fullName.trim(),
      email: normalizedEmail,
      phoneNumber: phoneNumber.trim(),
    );

    final users = _readUsers(prefs)..add(user);
    final passwords = _readPasswords(prefs)..[user.id] = _serverHash(password);

    await prefs.setString(
      _remoteUsersKey,
      jsonEncode(users.map((user) => user.toJson()).toList()),
    );
    await prefs.setString(_remotePasswordsKey, jsonEncode(passwords));

    return RemoteAuthSession(token: _tokenFor(user), user: user);
  }

  Future<String> syncBooking({
    required String token,
    required Booking booking,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    final prefs = await SharedPreferences.getInstance();
    final remoteBookings = _readRemoteBookings(prefs);
    final remoteId = booking.remoteId ??
        'remote-booking-${DateTime.now().millisecondsSinceEpoch}';

    remoteBookings[remoteId] = {
      'id': booking.id,
      'remoteId': remoteId,
      'token': token,
      'carId': booking.car.id,
      'status': booking.status.name,
      'paymentStatus': booking.paymentStatus.name,
      'totalPrice': booking.totalPrice,
      'pickupDate': booking.pickupDate.toIso8601String(),
      'returnDate': booking.returnDate.toIso8601String(),
    };

    await prefs.setString(_remoteBookingsKey, jsonEncode(remoteBookings));
    return remoteId;
  }

  List<UserProfile> _readUsers(SharedPreferences prefs) {
    final raw = prefs.getString(_remoteUsersKey);
    if (raw == null) return [_demoUser];

    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => UserProfile.fromJson(item as Map<String, Object?>))
        .toList();
  }

  Map<String, String> _readPasswords(SharedPreferences prefs) {
    final raw = prefs.getString(_remotePasswordsKey);
    if (raw == null) return {_demoUser.id: _serverHash('123456')};

    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return decoded.map((key, value) => MapEntry(key, value as String));
  }

  Map<String, dynamic> _readRemoteBookings(SharedPreferences prefs) {
    final raw = prefs.getString(_remoteBookingsKey);
    if (raw == null) return {};
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  UserProfile? _findUserByEmail(SharedPreferences prefs, String email) {
    for (final user in _readUsers(prefs)) {
      if (user.email == email) return user;
    }
    return null;
  }

  String _tokenFor(UserProfile user) {
    return base64Url.encode(utf8.encode('${user.id}:${user.email}:akreli'));
  }

  static String _serverHash(String password) {
    return base64Url.encode(utf8.encode('akreli-server::$password'));
  }

  static const UserProfile _demoUser = UserProfile(
    id: 'server-demo-user',
    fullName: 'Ahmed Maham',
    email: 'ahmed@example.com',
    phoneNumber: '+222 00 00 00 00',
  );
}
