import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/change_password_entity.dart';
import 'package:kernel_camp/data/entity/model/call_result.dart';
import 'package:kernel_camp/data/repository/setting_repository.dart';
import 'bloc/change_password_event.dart';
import 'bloc/change_password_state.dart';

class ChangePasswordBloc extends Bloc<ChangePasswordEvent, ChangePasswordState> {
  final SettingRepository settingRepository;
  TextEditingController currentPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  AutovalidateMode autoValidateMode = AutovalidateMode.disabled;

  ChangePasswordBloc({required this.settingRepository})
      : super(ChangePasswordInitialState()) {
    on<ChangePasswordSubmitEvent>(_handleChangePasswordEvent);
  }

  _handleChangePasswordEvent(
      ChangePasswordSubmitEvent event,
      Emitter<ChangePasswordState> emit,
      ) async {
    final isValidForm = formKey.currentState?.validate() ?? false;
    if (isValidForm) {

      emit(ChangePasswordLoadingState());

      final result = await settingRepository.changePassword(currentPasswordController.text, newPasswordController.text);
      if (result is Success<ChangePasswordEntity>) {
        currentPasswordController.clear();
        newPasswordController.clear();
        confirmPasswordController.clear();
        autoValidateMode = AutovalidateMode.disabled;
        emit(ChangePasswordResultState());
      } else if (result is Failure<ChangePasswordEntity>) {
        final error = ChangePasswordErrorState(
          error: result.cause,
          isAuthError: result.isAuthError(),
        );
        emit(error);
      }
    }else {
      autoValidateMode = AutovalidateMode.always;
    }
  }
}
