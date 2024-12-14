import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/extension/platform_extension.dart';
import 'package:kernel_camp/screens/download/download_page.dart';

import 'splash_bloc.dart';
import 'state/splash_state.dart';
import 'widget/splash_app_logo.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SplashBloc(
        sessionPref: context.read<SessionPref>(),
        contactRepository: context.read<ContactRepository>(),
      )..setup(),
      child: BlocConsumer<SplashBloc, SplashState>(
        listener: (context, state) {
          if (state is SplashFetchedState && !context.isWeb) {
            context.navigateAndReplace(state.route);
          }
        },
        builder: (context, state) {
          if (state is SplashFetchedState && kIsWeb) {
            return const DownloadPage();
          }
          return Scaffold(
            body: const SplashAppLogo(),
          );
        },
      ),
    );
  }
}
