import 'package:clean_e_commarce/core/error/failures.dart';
import 'package:clean_e_commarce/data/data_sources/local/auth_local_datasource.dart';
import 'package:clean_e_commarce/data/data_sources/remote/auth_remote_datasource.dart';
import 'package:clean_e_commarce/data/models/user/login/signin_request_model.dart';
import 'package:clean_e_commarce/data/models/user/login/signin_response_model.dart';
import 'package:clean_e_commarce/data/models/user/signUp/signUp_request_model.dart';
import 'package:clean_e_commarce/data/models/user/signUp/signUp_response_model.dart';
import 'package:clean_e_commarce/data/models/user/verifyOtp/verify_otp_request.dart';
import 'package:clean_e_commarce/data/models/user/verifyOtp/verify_otp_response.dart';
import 'package:clean_e_commarce/domain/repositories/user/auth_repository.dart';
import 'package:dartz/dartz.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDatasource local;
  final AuthRemoteDatasource remote;

  AuthRepositoryImpl({required this.local, required this.remote});

  @override
  Future<Either<Failure, SigninResponseModel>> signIn(
      SigninRequestModel model) async {
    try {
      final signInResponse = await remote.signIn(model);
      await local.saveToken(signInResponse.token);
      await local.saveUser(signInResponse.user);
      return Right(signInResponse);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, SignupResponseModel>> signUp(
      SignupRequestModel model) async {
    try {
      final response = await remote.signUp(model);
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, VerifyOtpResponseModel>> verifyOtp(
      VerifyOtpRequestModel model) async {
    try {
      final response = await remote.verifyOtp(model);
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
