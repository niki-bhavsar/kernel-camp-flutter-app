import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';

import 'bloc/splash_event.dart';
import 'bloc/splash_state.dart';
import 'splash_bloc.dart';
import 'widget/app_logo.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (_) => SplashBloc(GetIt.instance.get<SessionPref>())
          ..add(SplashSetupEvent()),
        child: BlocListener<SplashBloc, SplashState>(
          listener: (context, state) {
            if (state is SplashFetchedState) {
              final path = GoRouter.of(context)
                  .routeInformationProvider
                  .value
                  .uri
                  .toString();
              if (path == "/privacy-policy") {
                // Do Nothing
              } else {
                context.navigateAndReplace(state.route);
              }
            }
          },
          child: const SplashAppLogo(),
        ),
      ),
    );
  }
}
