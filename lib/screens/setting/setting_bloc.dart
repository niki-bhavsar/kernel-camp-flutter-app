import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/repository/profile_repository.dart';

import 'bloc/setting_event.dart';
import 'bloc/setting_state.dart';

class SettingBloc extends Bloc<SettingEvent, SettingState> {
  final ProfileRepository profileRepository;

  SettingBloc({required this.profileRepository}) : super(SettingInitialState()) {
    on<LogoutClickEvent>(_handleLogoutClickEvent);
  }

  void _handleLogoutClickEvent(
    LogoutClickEvent event,
    Emitter<SettingState> emit,
  ) async {
    emit(SettingLoadingState());
    await profileRepository.logout();
    emit(SettingLogoutState());
  }
}
