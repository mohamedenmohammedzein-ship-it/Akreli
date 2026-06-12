import '../models/user_profile.dart';

class UserService {
  const UserService();

  UserProfile getCurrentUser() {
    return const UserProfile(
      fullName: 'Ahmed Maham',
      email: 'ahmed@example.com',
      phoneNumber: '+222 00 00 00 00',
    );
  }
}
