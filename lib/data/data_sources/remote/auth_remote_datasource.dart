import 'package:clean_e_commarce/core/appUrls/app_urls.dart';
import 'package:clean_e_commarce/data/models/user/login/signin_request_model.dart';
import 'package:clean_e_commarce/data/models/user/login/signin_response_model.dart';
import 'package:clean_e_commarce/data/models/user/signUp/signUp_request_model.dart';
import 'package:clean_e_commarce/data/models/user/signUp/signUp_response_model.dart';
import 'package:clean_e_commarce/data/models/user/verifyOtp/verify_otp_request.dart';
import 'package:clean_e_commarce/data/models/user/verifyOtp/verify_otp_response.dart';
import 'package:dio/dio.dart';

abstract class AuthRemoteDatasource {
  Future<SigninResponseModel> signIn(SigninRequestModel model);
  Future<SignupResponseModel> signUp(SignupRequestModel model);
  Future<VerifyOtpResponseModel> verifyOtp(VerifyOtpRequestModel model);
}

class AuthRemoteDataSourceImpl extends AuthRemoteDatasource {
  final Dio dio;

  AuthRemoteDataSourceImpl(this.dio);

  @override
  Future<SigninResponseModel> signIn(SigninRequestModel model) async {
    final response = await dio.post(AppUrls.signInUrls,
        data: model.toJson(),
        options: Options(headers: {'Content-Type': 'application/json'}));
    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = response.data['data'];
      return SigninResponseModel.fromJson(data);
    }
    throw Exception('❌ Failed to sign in: ${response.statusCode}');
  }

  @override
  Future<SignupResponseModel> signUp(SignupRequestModel model) async {
    final response = await dio.post(AppUrls.signUpUrls,
        data: model.toJson(),
        options: Options(headers: {'Content-type': 'application/json'}));
    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = response.data['data'];
      print(data);
      return SignupResponseModel.fromJson(response.data); // ✅ Correct
    }
    throw Exception('not success');
  }

  @override
  Future<VerifyOtpResponseModel> verifyOtp(VerifyOtpRequestModel model) async {
    final response = await dio.post(AppUrls.verifyOtpUrl,
        data: model.toJson(),
        options: Options(headers: {'Content-type': 'application/json'}));
    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = response.data['data'];
      return VerifyOtpResponseModel.fromJson(response.data);
    }
    throw Exception('not success');
  }
}
