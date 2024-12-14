import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/login_entity.dart';
import 'package:kernel_camp/data/repository/auth_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

import 'state/login_state.dart';

class LoginBloc extends Cubit<LoginState> {
  final formKey = GlobalKey<FormState>();
  AutovalidateMode autoValidateMode = AutovalidateMode.disabled;

  final TextEditingController emailTextController = TextEditingController();
  final TextEditingController passwordTextController = TextEditingController();

  final AuthRepository authRepository;

  LoginBloc({required this.authRepository}) : super(LoginInitialState());

  checkLogin() async {
    emit(LoginLoadingState());
    await Future.delayed(Duration(milliseconds: 500));
    if (authRepository.isLoggedIn()) {
      emit(LoginSuccessState());
    } else {
      emit(LoginInitialState());
    }
  }

  login() async {
    final isValidForm = formKey.currentState?.validate() ?? false;
    if (isValidForm) {
      emit(LoginLoadingState());

      final email = emailTextController.text.trim();
      final password = passwordTextController.text.trim();

      CallResult<LoginEntity> response = await authRepository.login(
        email: email,
        password: password,
      );

      if (response is Failure<LoginEntity>) {
        emit(LoginErrorState(error: response.message));
      } else if (response is Success<LoginEntity>) {
        emit(LoginSuccessState());
      }
    } else {
      autoValidateMode = AutovalidateMode.always;
    }
  }

  @override
  Future<void> close() {
    emailTextController.dispose();
    passwordTextController.dispose();
    return super.close();
  }
}
