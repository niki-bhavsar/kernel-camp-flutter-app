import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/repository/setting_repository.dart';

import 'bloc/setting_event.dart';
import 'bloc/setting_state.dart';

class SettingBloc extends Bloc<SettingEvent, SettingState> {
  final SettingRepository settingRepository;

  SettingBloc({required this.settingRepository})
      : super(SettingInitialState()) {
    on<LogoutClickEvent>(_handleLogoutClickEvent);
  }

  void _handleLogoutClickEvent(
    LogoutClickEvent event,
    Emitter<SettingState> emit,
  ) async {
    emit(SettingLoadingState());
    await settingRepository.logout();
    emit(SettingLogoutState());
  }
}
