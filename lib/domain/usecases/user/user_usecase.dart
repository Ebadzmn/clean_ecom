import 'package:clean_e_commarce/core/error/failures.dart';
import 'package:clean_e_commarce/data/models/user/login/signin_request_model.dart';
import 'package:clean_e_commarce/data/models/user/login/signin_response_model.dart';
import 'package:clean_e_commarce/data/models/user/signUp/signUp_request_model.dart';
import 'package:clean_e_commarce/data/models/user/signUp/signUp_response_model.dart';
import 'package:clean_e_commarce/data/models/user/verifyOtp/verify_otp_request.dart';
import 'package:clean_e_commarce/data/models/user/verifyOtp/verify_otp_response.dart';
import 'package:clean_e_commarce/domain/repositories/user/auth_repository.dart';
import 'package:dartz/dartz.dart';

class SignInUser {
  final AuthRepository repository;

  SignInUser(this.repository);

  Future<Either<Failure, SigninResponseModel>> call(SigninRequestModel model) {
    return repository.signIn(model);
  }
}

class SignUpUser {
  final AuthRepository repository;

  SignUpUser(this.repository);

  Future<Either<Failure, SignupResponseModel>> call(SignupRequestModel model) {
    return repository.signUp(model);
  }
}

class VerifyOtp {
  final AuthRepository repository;

  VerifyOtp(this.repository);

  Future<Either<Failure, VerifyOtpResponseModel>> call(
      VerifyOtpRequestModel model) {
    return repository.verifyOtp(model);
  }
}
