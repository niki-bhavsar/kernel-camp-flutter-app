import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/screens/authentication_journey/bloc/login_event.dart';
import 'package:kernel_camp/screens/authentication_journey/bloc/login_state.dart';
import 'package:kernel_camp/util/text_util.dart';
import 'package:kernel_camp/widget/space.dart';

import '../login_bloc.dart';

class LoginFormView extends StatefulWidget {
  const LoginFormView({super.key});

  @override
  State<LoginFormView> createState() => _LoginFormViewState();
}

class _LoginFormViewState extends State<LoginFormView> {
  // Initially password is obscure
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    final loginBloc = context.read<LoginBloc>();
    return Form(
      key: loginBloc.formKey,
      child: Column(
        children: [
          TextFormField(
            decoration: InputDecoration(
              prefixIcon: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Icon(Icons.email_outlined),
              ),
              labelText: 'authJourney_loginScreen_loginForm_hintEmail'.tr(),
            ),
            onSaved: (String? value) {},
            style: Theme.of(context).textTheme.titleMedium,
            controller: loginBloc.emailTextController,
            textInputAction: TextInputAction.next,
            keyboardType: TextInputType.emailAddress,
            autovalidateMode: loginBloc.autoValidateMode,
            validator: _emailValidator,
            autofillHints: const [AutofillHints.email],
          ),
          const VerticalSpace(),
          TextFormField(
            decoration: InputDecoration(
              prefixIcon: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Icon(Icons.password_outlined),
              ),
              suffixIcon: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: IconButton(
                  icon:
                      Icon(_obscureText ? Icons.visibility_rounded : Icons.visibility_off_rounded),
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                ),
              ),
              labelText: 'authJourney_loginScreen_loginForm_hintPassword'.tr(),
            ),
            onFieldSubmitted: (value) {
              context.read<LoginBloc>().add(LoginClickEvent());
            },
            style: Theme.of(context).textTheme.titleMedium,
            obscureText: _obscureText,
            controller: loginBloc.passwordTextController,
            textInputAction: TextInputAction.done,
            autovalidateMode: loginBloc.autoValidateMode,
            validator: _passwordValidator,
          ),
          BlocBuilder<LoginBloc, LoginState>(
            builder: (context, state) {
              if (state is LoginErrorState) {
                return Column(
                  children: [
                    const VerticalSpace(),
                    Text(
                      'authJourney_loginScreen_loginForm_errorInvalidCredential'.tr(),
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium
                          ?.copyWith(color: Theme.of(context).colorScheme.error),
                    ),
                  ],
                );
              } else {
                return const SizedBox();
              }
            },
          )
        ],
      ),
    );
  }

  String? _emailValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return 'authJourney_loginScreen_loginForm_errorEmptyEmail'.tr();
    } else if (!TextUtil.isValidEmail(text)) {
      return 'authJourney_loginScreen_loginForm_errorInvalidEmail'.tr();
    }
    return null;
  }

  String? _passwordValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return 'authJourney_loginScreen_loginForm_errorEmptyPassword'.tr();
    }
    return null;
  }
}
