import 'package:bloc/bloc.dart';
import 'package:clean_e_commarce/data/data_sources/local/auth_local_datasource.dart';
import 'package:clean_e_commarce/data/models/user/login/signin_request_model.dart';
import 'package:clean_e_commarce/data/models/user/login/signin_response_model.dart';
import 'package:clean_e_commarce/data/models/user/signUp/signUp_request_model.dart';
import 'package:clean_e_commarce/data/models/user/signUp/signUp_response_model.dart';
import 'package:clean_e_commarce/data/models/user/verifyOtp/verify_otp_request.dart';
import 'package:clean_e_commarce/data/models/user/verifyOtp/verify_otp_response.dart';
import 'package:clean_e_commarce/domain/repositories/user/auth_repository.dart';
import 'package:clean_e_commarce/domain/usecases/user/user_usecase.dart';
import 'package:equatable/equatable.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final AuthRepository repository;
  final SignInUser signInUser;
  final SignUpUser signUpUser;
  final VerifyOtp verifyOtp;
  final AuthLocalDatasource localDatasource;
  UserBloc(this.repository, this.signInUser, this.localDatasource,
      this.signUpUser, this.verifyOtp)
      : super(UserInitial()) {
    on<SignInRequestEvent>(_onSignInRequest);
    on<SignUpRequestEvent>(_onSignUpRequest);
    on<CheckSignInStatusEvent>(_onCheckRequest);
    on<VerifyRequestEvent>(_onVerifyRequest);
  }

  Future<void> _onSignInRequest(
      SignInRequestEvent event, Emitter<UserState> emit) async {
    emit(UserLoading());

    final result = await signInUser(
        SigninRequestModel(email: event.email, password: event.password));

    result.fold((Failure) => emit(UserError(Failure.message)), (token) async {
      emit(UserSignInSuccess(token));
    });
  }

  Future<void> _onVerifyRequest(
      VerifyRequestEvent event, Emitter<UserState> emit) async {
    emit(UserLoading());
    final result = await repository.verifyOtp(event.model);

    result.fold((Failure) => emit(UserError(Failure.message)),
        (response) => emit(UserVerifySuccess(response)));
  }

  Future<void> _onSignUpRequest(
      SignUpRequestEvent event, Emitter<UserState> emit) async {
    emit(UserLoading());
    final result = await repository.signUp(event.model);

    result.fold((Failure) => emit(UserError(Failure.message)),
        (response) => emit(UserSignUpSuccess(response)));
  }

  Future<void> _onCheckRequest(
      CheckSignInStatusEvent event, Emitter<UserState> emit) async {
    final token = await localDatasource.getToken();
    final user = await localDatasource.getUser();
    if (token != null && user != null) {
      final data = SigninResponseModel(token: token, user: user);
      emit(UserSignInSuccess(data));
    } else {
      emit(UserInitial());
    }
  }
}
