import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/data/entity/model/expertise.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/profile_repository.dart';

import '../../../data/entity/expertise_list_entity.dart';
import '../../../data/service/model/call_result.dart';
import 'bloc/profile_event.dart';
import 'bloc/profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRepository profileRepository;
  final ContactRepository contactRepository;
  final SessionPref sessionPref;
  bool showBirthDate = false;

  ProfileBloc({
    required this.contactRepository,
    required this.profileRepository,
    required this.sessionPref,
  }) : super(ProfileInitialState()) {
    on<ProfileFetchEvent>(_handleProfileFetchEvent);
  }

  String getUserDepartment() => sessionPref.getUserDepartment();

  String getUserName() => sessionPref.getUserName();

  _handleProfileFetchEvent(
    ProfileFetchEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoadingState());

    final result = await contactRepository.getContactById(event.contactId);
    if (result is Failure<Contact>) {
      emit(ProfileErrorState(error: result.message));
    } else if (result is Success<Contact>) {
      _getUserPreference(event.contactId);
      emit(ProfileResultState(
        contact: result.data,
        expertise: await _fetchExpertise(event.contactId),
      ));
    }
  }

  Future<List<Expertise>> _fetchExpertise(String contactId) async {
    final result = await profileRepository.getExpertise(contactId);
    if (result is Success<ExpertiseListEntity>) {
      final list = result.data.expertise.where((element) => element.hasExpertise).toList();
      list.sort((e1, e2) => Comparable.compare(e2.expertiseLevel, e1.expertiseLevel));
      return list;
    }
    return [];
  }

  Future _getUserPreference(String contactId) async {
    final sessionPref = GetIt.instance.get<SessionPref>();
    String userId = sessionPref.getUserId();
    if (contactId == userId) {
      showBirthDate = true;
    } else {
      Map<String, dynamic> data = await profileRepository.getUserPreference(contactId);
      if (data.isEmpty) {
        showBirthDate = true;
      } else {
        showBirthDate = data['show_birthDate'] as bool;
      }
    }
  }
}
