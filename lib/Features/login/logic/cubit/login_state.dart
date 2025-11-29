import 'package:doctor_ticket/core/model/user_model.dart';

abstract class LoginState {}

class LoginStateInitial extends LoginState {}

class LoginStateLoading extends LoginState {}

class LoginStateSuccess extends LoginState {
  final UserModel userModel;
  LoginStateSuccess({required this.userModel});
}

class LoginStateError extends LoginState {
  final error;
  LoginStateError({required this.error});
}
