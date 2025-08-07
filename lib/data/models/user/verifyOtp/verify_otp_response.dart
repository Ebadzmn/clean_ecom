import 'package:clean_e_commarce/data/models/user/user_model.dart';

class VerifyOtpResponseModel {
  final int code;
  final String status;
  final String msg;
  final UserModel data;

  VerifyOtpResponseModel(
      {required this.code,
      required this.status,
      required this.msg,
      required this.data});

  factory VerifyOtpResponseModel.fromJson(Map<String, dynamic> json) {
    return VerifyOtpResponseModel(
        code: json['code'],
        status: json['status'],
        msg: json['msg'],
        data: UserModel.fromJson(json['data']));
  }
}
