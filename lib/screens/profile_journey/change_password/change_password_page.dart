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
import 'package:kernel_camp/util/keyboard_util.dart';
import 'package:kernel_camp/util/text_util.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import 'bloc/change_password_event.dart';

class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ScaffoldBody(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text('profileJourney_manageProfileScreen_changePassword'.tr()),
          centerTitle: false,
          forceMaterialTransparency: true,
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
                context.showSnackBar('profileJourney_changePasswordScreen_success_message'.tr());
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
                child: _ChangePasswordView(),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _ChangePasswordView extends StatefulWidget {
  @override
  State<_ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<_ChangePasswordView> {
  bool _currentPasswordObscureText = true;
  bool _newPasswordObscureText = true;
  bool _confirmPasswordObscureText = true;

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
                    labelText: 'profileJourney_changePasswordScreen_currentPassword'.tr(),
                    prefixIcon: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.0),
                      child: Icon(Icons.password_outlined),
                    ),
                    suffixIcon: _suffixIcon(
                      obscureText: _currentPasswordObscureText,
                      onPressed: () {
                        setState(() {
                          _currentPasswordObscureText = !_currentPasswordObscureText;
                        });
                      },
                    ),
                  ),
                  style: Theme.of(context).textTheme.titleMedium,
                  textInputAction: TextInputAction.done,
                  obscureText: _currentPasswordObscureText,
                  validator: _currentPasswordValidator,
                ),
                const SizedBox(height: 24),
                TextFormField(
                  controller: bloc.newPasswordController,
                  decoration: InputDecoration(
                    labelText: 'profileJourney_changePasswordScreen_newPassword'.tr(),
                    prefixIcon: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.0),
                      child: Icon(Icons.password_outlined),
                    ),
                    suffixIcon: _suffixIcon(
                      obscureText: _newPasswordObscureText,
                      onPressed: () {
                        setState(() {
                          _newPasswordObscureText = !_newPasswordObscureText;
                        });
                      },
                    ),
                  ),
                  style: Theme.of(context).textTheme.titleMedium,
                  textInputAction: TextInputAction.done,
                  obscureText: _newPasswordObscureText,
                  validator: _newPasswordValidator,
                ),
                const SizedBox(height: 24),
                TextFormField(
                  controller: bloc.confirmPasswordController,
                  decoration: InputDecoration(
                    prefixIcon: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.0),
                      child: Icon(Icons.password_outlined),
                    ),
                    suffixIcon: _suffixIcon(
                      obscureText: _confirmPasswordObscureText,
                      onPressed: () {
                        setState(() {
                          _confirmPasswordObscureText = !_newPasswordObscureText;
                        });
                      },
                    ),
                    labelText: 'profileJourney_changePasswordScreen_confirmPassword'.tr(),
                  ),
                  onSaved: (String? value) {},
                  style: Theme.of(context).textTheme.titleMedium,
                  textInputAction: TextInputAction.done,
                  obscureText: _confirmPasswordObscureText,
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
                context.read<ChangePasswordBloc>().add(ChangePasswordSubmitEvent());
              },
              child: Text('filter_submit_button_title'.tr().toUpperCase()),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _suffixIcon({required bool obscureText, VoidCallback? onPressed}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: IconButton(
        icon: Icon(obscureText ? Icons.visibility_rounded : Icons.visibility_off_rounded),
        onPressed: () {
          onPressed?.call();
        },
      ),
    );
  }

  String? _currentPasswordValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return 'profileJourney_changePasswordScreen_currentPassword_validation'.tr();
    }
    return null;
  }

  String? _newPasswordValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return 'profileJourney_changePasswordScreen_newPassword_validation'.tr();
    }
    return null;
  }

  String? _confirmPasswordValidator(String? text) {
    final newPassword = context.read<ChangePasswordBloc>().newPasswordController.text;
    if (TextUtil.isBlank(text)) {
      return 'profileJourney_changePasswordScreen_confirmPassword_validation'.tr();
    } else if (newPassword != text) {
      return 'profileJourney_changePasswordScreen_password_match'.tr();
    }
    return null;
  }
}
