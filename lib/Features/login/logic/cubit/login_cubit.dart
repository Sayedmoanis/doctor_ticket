import 'package:doctor_ticket/Features/login/data/repo/login_repo.dart';
import 'package:doctor_ticket/Features/login/logic/cubit/login_state.dart';
import 'package:doctor_ticket/core/networking/api_factory.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/error_function.dart';
import '../../../../core/helpers/shared_pref_helper.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepo loginRepo;
  LoginCubit(this.loginRepo) : super(LoginStateInitial());

  void emitLoginState({required String email, required String password}) async {
    emit(LoginStateLoading());
    final response = await loginRepo.login(
      dataa: {'email': email, 'password': password},
    );
    response.fold(
      (error) => emit(LoginStateError(error: mapFailureToMessage(error))),

      (response) async {
        await saveToken(response.data?.token ?? '');
        emit(LoginStateSuccess(userModel: response));
      },
    );
  }

  Future<void> saveToken(String token) async {
    await SharedPrefHelper.setData('userToken', token);
    DioFactory.setTokenIntoHeaderAfterLogin(token);
  }
}
