import 'package:uuid/uuid.dart';

class User {
  final String id;
  final String username;
  final String email;
  final String phone;
  final String countryCode;
  final String password;
  final bool isEmailVerified;
  final bool isPhoneVerified;
  final DateTime createdAt;

  User({
    String? id,
    required this.username,
    required this.email,
    required this.phone,
    required this.countryCode,
    required this.password,
    this.isEmailVerified = false,
    this.isPhoneVerified = false,
    DateTime? createdAt,
  }) : id = id ?? const Uuid().v4(),
       createdAt = createdAt ?? DateTime.now();

  User copyWith({
    String? username,
    String? email,
    String? phone,
    String? countryCode,
    String? password,
    bool? isEmailVerified,
    bool? isPhoneVerified,
  }) {
    return User(
      id: id,
      username: username ?? this.username,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      countryCode: countryCode ?? this.countryCode,
      password: password ?? this.password,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      isPhoneVerified: isPhoneVerified ?? this.isPhoneVerified,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'phone': phone,
      'countryCode': countryCode,
      'password': password,
      'isEmailVerified': isEmailVerified,
      'isPhoneVerified': isPhoneVerified,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      username: json['username'],
      email: json['email'],
      phone: json['phone'],
      countryCode: json['countryCode'],
      password: json['password'],
      isEmailVerified: json['isEmailVerified'] ?? false,
      isPhoneVerified: json['isPhoneVerified'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}