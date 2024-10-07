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
import 'package:kernel_camp/screens/profile_journey/change_password/widget/change_password_form_view.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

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
                child: const ChangePasswordView(),
              );
            },
          ),
        ),
      ),
    );
  }
}
