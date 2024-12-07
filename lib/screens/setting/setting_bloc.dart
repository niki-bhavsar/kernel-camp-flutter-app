import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/repository/profile_repository.dart';

import 'state/setting_state.dart';

class SettingBloc extends Cubit<SettingState> {
  final ProfileRepository profileRepository;

  SettingBloc({required this.profileRepository}) : super(SettingInitialState());

  logout() async {
    emit(SettingLoadingState());
    await profileRepository.logout();
    emit(SettingLogoutState());
  }
}
