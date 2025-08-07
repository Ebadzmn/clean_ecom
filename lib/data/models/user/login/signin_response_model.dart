import 'package:clean_e_commarce/data/models/user/user_model.dart';

class SigninResponseModel {
  final String token;
  final UserModel user;

  SigninResponseModel({required this.token, required this.user});

  factory SigninResponseModel.fromJson(Map<String, dynamic> json) {
    return SigninResponseModel(
        token: json['token'], user: UserModel.fromJson(json['user']));
  }
}
