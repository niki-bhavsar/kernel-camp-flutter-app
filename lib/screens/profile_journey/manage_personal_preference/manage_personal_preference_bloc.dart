import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/repository/setting_repository.dart';
import 'bloc/manage_personal_preference_event.dart';
import 'bloc/manage_personal_preference_state.dart';

class ManagePersonalPreferenceBloc
    extends Bloc<ManagePersonalPreferenceEvent, ManagePersonalPreferenceState> {
  final SettingRepository settingRepository;
  bool showBirthDate = false;

  ManagePersonalPreferenceBloc({required this.settingRepository})
      : super(ManagePersonalPreferenceInitialState()) {
    on<SaveUserPreferenceEvent>(_handleSaveUserPreferenceEvent);
    on<GetUserPreferenceEvent>(_handleGetUserPreferenceEvent);
  }

  _handleSaveUserPreferenceEvent(
    SaveUserPreferenceEvent event,
    Emitter<ManagePersonalPreferenceState> emit,
  ) async {
    emit(ManagePersonalPreferenceLoadingState());
    await settingRepository.saveUserPreference(showBirthDate);
    emit(ManagePersonalPreferenceResultState(false));
  }

  _handleGetUserPreferenceEvent(
    GetUserPreferenceEvent event,
    Emitter<ManagePersonalPreferenceState> emit,
  ) async {
    emit(ManagePersonalPreferenceLoadingState());
    Map<String, dynamic> data = await settingRepository.getUserPreference(event.userId);
    if (data.isEmpty) {
      showBirthDate = true;
    } else {
      showBirthDate = data['show_birthDate'] as bool;
    }
    emit(ManagePersonalPreferenceResultState(true));
  }
}
