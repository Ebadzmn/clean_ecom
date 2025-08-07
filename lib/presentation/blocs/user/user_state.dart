part of 'user_bloc.dart';

sealed class UserState extends Equatable {
  const UserState();

  @override
  List<Object> get props => [];
}

final class UserInitial extends UserState {}

final class UserLoading extends UserState {}

final class UserSignInSuccess extends UserState {
  final SigninResponseModel response;

  const UserSignInSuccess(this.response);

  @override
  List<Object> get props => [response];
}

final class UserVerifySuccess extends UserState {
  final VerifyOtpResponseModel response;

  const UserVerifySuccess(this.response);
}

final class UserSignUpSuccess extends UserState {
  final SignupResponseModel response;

  const UserSignUpSuccess(this.response);

  @override
  List<Object> get props => [response];
}

final class UserLogout extends UserState {}

class UserError extends UserState {
  final String message;

  const UserError(this.message);
}
