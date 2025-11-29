import 'package:doctor_ticket/Features/sign_up/data/repo/sign_up_repo.dart';
import 'package:doctor_ticket/Features/sign_up/logic/sign_up_state.dart';
import 'package:doctor_ticket/core/networking/api_result.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupCubit extends Cubit<SignupState> {
  final SignUpRepo signupRepo;
  SignupCubit(this.signupRepo) : super(const SignupState.initial());

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController passwordConfirmationController =
      TextEditingController();
  final formKey = GlobalKey<FormState>();

  void emitSignupStates() async {
    emit(const SignupState.signupLoading());
    final response = await signupRepo.signUp(
      dataa: {
        'name': nameController.text,
        'email': emailController.text,
        'phone': phoneController.text,
        'password': passwordController.text,
        'gender': 0,
        'password_confirmation': passwordConfirmationController.text,
      },
    );
    response.when(
      success: (signupResponse) {
        emit(SignupState.signupSuccess(signupResponse));
      },
      failure: (error) {
        emit(SignupState.signupError(error: error.failure.message ?? ''));
      },
    );
  }
}
