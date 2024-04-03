import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/repository/auth_repository.dart';
import 'package:kernel_camp/screens/authentication_journey/bloc/login_state.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/util/keyboard_util.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/space.dart';

import 'bloc/login_event.dart';
import 'login_bloc.dart';
import 'widget/login_form_view.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: BlocProvider(
          create: (_) => LoginBloc(
            authRepository: GetIt.instance.get<AuthRepository>(),
          ),
          child: BlocConsumer<LoginBloc, LoginState>(
            listenWhen: (previous, current) {
              return current is LoginSuccessState;
            },
            listener: (context, state) {
              context.navigateAndReplace(AppRoute.dashboard);
            },
            builder: (context, state) {
              return ProgressView(
                isLoading: state is LoginLoadingState,
                child: const _LoginView(),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _LoginView extends StatelessWidget {
  const _LoginView();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constrains) {
        if (constrains.maxWidth >= 600) {
          return Container(
            constraints: const BoxConstraints(maxWidth: 800),
            child: const Card(
              elevation: 4,
              margin: EdgeInsets.all(64),
              child: _LoginLayout(isLargeScreen: true),
            ),
          );
        } else {
          return const _LoginLayout(isLargeScreen: false);
        }
      },
    );
  }
}

class _LoginLayout extends StatelessWidget {
  final bool isLargeScreen;

  const _LoginLayout({this.isLargeScreen = false});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(isLargeScreen ? 64.0 : 32), // 32,
      shrinkWrap: true,
      children: [
        const VerticalSpace(),
        SvgPicture.asset(
          Assets.appLogoSquare,
          height: 156,
        ),
        const VerticalSpace(),
        Text(
          'authJourney_loginScreen_title'.tr(),
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const VerticalSpace(),
        const LoginFormView(),
        const VerticalSpace(),
        FilledButton(
          onPressed: () {
            KeyboardUtil.hideKeyboard(context);
            context.read<LoginBloc>().add(LoginClickEvent());
          },
          child: Text(
            'authJourney_loginScreen_button_labelLogin'.tr().toUpperCase(),
          ),
        ),
        const VerticalSpace(),
      ],
    );
  }
}
