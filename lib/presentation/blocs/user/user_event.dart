part of 'user_bloc.dart';

abstract class UserEvent extends Equatable {
  const UserEvent();

  @override
  List<Object> get props => [];
}

class SignInRequestEvent extends UserEvent {
  final String email;
  final String password;

  const SignInRequestEvent(this.email, this.password);
  @override
  List<Object> get props => [email, password];
}

class SignUpRequestEvent extends UserEvent {
  final SignupRequestModel model;

  const SignUpRequestEvent({required this.model});
}

class VerifyRequestEvent extends UserEvent {
  final VerifyOtpRequestModel model;

  const VerifyRequestEvent({required this.model});

  @override
  List<Object> get props => [model];
}

class CheckSignInStatusEvent extends UserEvent {}

class LogoutRequest extends UserEvent {}
