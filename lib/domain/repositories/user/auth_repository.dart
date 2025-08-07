import 'package:clean_e_commarce/core/error/failures.dart';
import 'package:clean_e_commarce/data/models/user/login/signin_request_model.dart';
import 'package:clean_e_commarce/data/models/user/login/signin_response_model.dart';
import 'package:clean_e_commarce/data/models/user/signUp/signUp_request_model.dart';
import 'package:clean_e_commarce/data/models/user/signUp/signUp_response_model.dart';
import 'package:clean_e_commarce/data/models/user/verifyOtp/verify_otp_request.dart';
import 'package:clean_e_commarce/data/models/user/verifyOtp/verify_otp_response.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepository {
  Future<Either<Failure, SigninResponseModel>> signIn(SigninRequestModel model);
  Future<Either<Failure, SignupResponseModel>> signUp(SignupRequestModel model);
  Future<Either<Failure, VerifyOtpResponseModel>> verifyOtp(
      VerifyOtpRequestModel model);
}
