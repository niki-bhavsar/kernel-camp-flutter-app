import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/app.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/contact_entity.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/firebase/analytics.dart';

import 'state/splash_state.dart';

class SplashBloc extends Cubit<SplashState> {
  final SessionPref sessionPref;

  SplashBloc(this.sessionPref) : super(SplashInitialState());

  setup() async {
    // Post launch setup
    await App().postLaunchSetup();

    // Check if user is logged in or not
    bool isLoggedIn = sessionPref.isLoggedIn();
    if (isLoggedIn) {
      final result = await GetIt.instance.get<ContactRepository>().getProfile();
      if (result is Success<ContactEntity>) {
        Analytics.instance.setUserProperty(result.data.contact);
      }
    }

    isLoggedIn = sessionPref.isLoggedIn();
    final route = isLoggedIn ? AppRoute.dashboard : AppRoute.login;

    emit(SplashFetchedState(route: route));
  }
}
