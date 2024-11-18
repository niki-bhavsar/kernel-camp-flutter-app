import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/repository/profile_repository.dart';

import 'bloc/manage_personal_preference_event.dart';
import 'bloc/manage_personal_preference_state.dart';

class ManagePersonalPreferenceBloc
    extends Bloc<ManagePersonalPreferenceEvent, ManagePersonalPreferenceState> {
  final ProfileRepository profileRepository;
  bool showBirthDate = false;

  ManagePersonalPreferenceBloc({required this.profileRepository})
      : super(ManagePersonalPreferenceInitialState()) {
    on<SaveUserPreferenceEvent>(_handleSaveUserPreferenceEvent);
    on<GetUserPreferenceEvent>(_handleGetUserPreferenceEvent);
  }

  _handleSaveUserPreferenceEvent(
    SaveUserPreferenceEvent event,
    Emitter<ManagePersonalPreferenceState> emit,
  ) async {
    emit(ManagePersonalPreferenceLoadingState());
    await profileRepository.saveUserPreference(showBirthDate);
    emit(ManagePersonalPreferenceResultState(false));
  }

  _handleGetUserPreferenceEvent(
    GetUserPreferenceEvent event,
    Emitter<ManagePersonalPreferenceState> emit,
  ) async {
    emit(ManagePersonalPreferenceLoadingState());
    Map<String, dynamic> data = await profileRepository.getUserPreference(event.userId);
    if (data.isEmpty) {
      showBirthDate = true;
    } else {
      showBirthDate = data['show_birthDate'] as bool;
    }
    emit(ManagePersonalPreferenceResultState(true));
  }
}
