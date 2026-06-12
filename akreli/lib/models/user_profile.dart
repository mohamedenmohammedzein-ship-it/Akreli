class UserProfile {
  const UserProfile({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
  });

  final String id;
  final String fullName;
  final String email;
  final String phoneNumber;

  UserProfile copyWith({
    String? fullName,
    String? email,
    String? phoneNumber,
  }) {
    return UserProfile(
      id: id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
    );
  }

  Map<String, Object?> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'phoneNumber': phoneNumber,
    };
  }

  factory UserProfile.fromJson(Map<String, Object?> json) {
    return UserProfile(
      id: json['id']! as String,
      fullName: json['fullName']! as String,
      email: json['email']! as String,
      phoneNumber: json['phoneNumber']! as String,
    );
  }
}
