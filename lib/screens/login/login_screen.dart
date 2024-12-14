import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/repository/auth_repository.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/util/keyboard_util.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/space.dart';

import 'login_bloc.dart';
import 'state/login_state.dart';
import 'widget/login_form_view.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.login.logScreenView();

    return BlocProvider(
      create: (_) => LoginBloc(
        authRepository: context.read<AuthRepository>(),
      )..checkLogin(),
      child: BlocListener<LoginBloc, LoginState>(
        listenWhen: (previous, current) {
          return current is LoginSuccessState;
        },
        listener: (context, state) {
          // Log event
          AnalyticsEvent.login.logEvent();

          context.navigateAndReplace(AppRoute.dashboard);
        },
        child: _LoginScaffold(),
      ),
    );
  }
}

class _LoginScaffold extends StatelessWidget {
  const _LoginScaffold();

  @override
  Widget build(BuildContext context) {
    // UI Widgets
    return Scaffold(
      body: BlocBuilder<LoginBloc, LoginState>(
        builder: (context, state) {
          return ProgressView(
            isLoading: state is LoginLoadingState,
            child: Center(
              child: const _LoginView(),
            ),
          );
        },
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
          'loginScreen_title'.tr(),
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const VerticalSpace(),
        const LoginFormView(),
        const VerticalSpace(),
        FilledButton(
          onPressed: () {
            KeyboardUtil.hideKeyboard(context);
            context.read<LoginBloc>().login();
          },
          child: Text(
            'loginScreen_button_labelLogin'.tr().toUpperCase(),
          ),
        ),
        const VerticalSpace(),
      ],
    );
  }
}
