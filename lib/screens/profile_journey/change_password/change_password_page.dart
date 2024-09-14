import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/repository/setting_repository.dart';
import 'package:kernel_camp/extension/buid_context_extension.dart';
import 'package:kernel_camp/screens/profile_journey/change_password/bloc/change_password_state.dart';
import 'package:kernel_camp/screens/profile_journey/change_password/change_password_bloc.dart';
import '../../../util/keyboard_util.dart';
import '../../../util/text_util.dart';
import '../../../widget/progress.dart';
import 'bloc/change_password_event.dart';

class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('profileJourney_manageProfileScreen_changePassword'.tr()),
          centerTitle: false,
        ),
        body: BlocProvider(
          create: (_) => ChangePasswordBloc(
            settingRepository: GetIt.instance.get<SettingRepository>(),
          ),
          child: BlocConsumer<ChangePasswordBloc, ChangePasswordState>(
            listener: (context, state) {
              if (state is ChangePasswordErrorState && state.isAuthError) {
                context.navigateAndReplace(AppRoute.login);
              }
              if (state is ChangePasswordResultState) {
                context.showSnackBar(
                    'profileJourney_changePasswordScreen_success_message'.tr());
                Timer(const Duration(seconds: 1), () {
                  Navigator.of(context).pop();
                });
              }
              if (state is ChangePasswordErrorState) {
                context.showSnackBar(state.error);
              }
            },
            builder: (context, state) {
              return ProgressView(
                  isLoading: state is ChangePasswordLoadingState,
                  child: _ChangePasswordView());
            },
          ),
        ));
  }
}

class _ChangePasswordView extends StatefulWidget {
  @override
  State<_ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<_ChangePasswordView> {
  String newPassword = "";

  String confirmPassword = "";

  @override
  Widget build(BuildContext context) {
    var bloc = context.read<ChangePasswordBloc>();
    return Form(
      key: bloc.formKey,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            flex: 1,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: <Widget>[
                TextFormField(
                  controller: bloc.currentPasswordController,
                  decoration: InputDecoration(
                    labelText:
                        'profileJourney_changePasswordScreen_currentPassword'
                            .tr(),
                  ),
                  onSaved: (String? value) {},
                  style: Theme.of(context).textTheme.titleMedium,
                  textInputAction: TextInputAction.done,
                  obscureText: true,
                  validator: _currentPasswordValidator,
                ),
                const SizedBox(
                  height: 20,
                ),
                TextFormField(
                  controller: bloc.newPasswordController,
                  decoration: InputDecoration(
                    labelText:
                        'profileJourney_changePasswordScreen_newPassword'.tr(),
                  ),
                  onSaved: (String? value) {},
                  style: Theme.of(context).textTheme.titleMedium,
                  textInputAction: TextInputAction.done,
                  obscureText: true,
                  validator: _newPasswordValidator,
                ),
                // ),
                const SizedBox(
                  height: 20,
                ),
                TextFormField(
                  controller: bloc.confirmPasswordController,
                  decoration: InputDecoration(
                    labelText:
                        'profileJourney_changePasswordScreen_confirmPassword'
                            .tr(),
                  ),
                  onSaved: (String? value) {},
                  style: Theme.of(context).textTheme.titleMedium,
                  textInputAction: TextInputAction.done,
                  obscureText: true,
                  validator: _confirmPasswordValidator,
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            child: FilledButton(
              onPressed: () {
                KeyboardUtil.hideKeyboard(context);
                context
                    .read<ChangePasswordBloc>()
                    .add(ChangePasswordSubmitEvent());
              },
              child: Text('filter_submit_button_title'.tr().toUpperCase()),
            ),
          ),
          const SizedBox(
            height: 24,
          ),
        ],
      ),
    );
  }

  String? _currentPasswordValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return 'profileJourney_changePasswordScreen_currentPassword_validation'
          .tr();
    }
    return null;
  }

  String? _newPasswordValidator(String? text) {
    newPassword = text ?? "";
    if (TextUtil.isBlank(text)) {
      return 'profileJourney_changePasswordScreen_newPassword_validation'.tr();
    }
    return null;
  }

  String? _confirmPasswordValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return 'profileJourney_changePasswordScreen_confirmPassword_validation'
          .tr();
    } else if (newPassword != text) {
      return 'profileJourney_changePasswordScreen_password_match'.tr();
    }
    return null;
  }
}
