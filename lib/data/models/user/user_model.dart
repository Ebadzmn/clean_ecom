import 'package:clean_e_commarce/domain/entities/user/user.dart';

class UserModel extends User {
  const UserModel(
      {required super.id,
      required super.lastName,
      required super.firstName,
      required super.email,
      required super.phone,
      required super.avatarUrl,
      required super.city,
      required super.role});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'] ?? '',
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      avatarUrl: json['avatar_url'] ?? '', // ✅ important
      city: json['city'] ?? '',
      role: json['role'] is int
          ? json['role']
          : int.tryParse(json['role'].toString()) ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'phone': phone,
      'avatar_Url': avatarUrl,
      'city': city,
      'role': role
    };
  }
}
