import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/call_result.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/data/entity/model/expertise.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/screens/profile_journey/bloc/profile_state.dart';

import 'bloc/profile_event.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ContactRepository contactRepository;
  final SessionPref sessionPref;

  ProfileBloc({
    required this.contactRepository,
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

    final result = await contactRepository.getContact(event.contactId);
    if (result is Failure<Contact>) {
      emit(ProfileErrorState(error: result.cause));
    } else if (result is Success<Contact>) {
      emit(ProfileResultState(
        contact: result.data,
        expertise: await _fetchExpertise(event.contactId),
      ));
    }
  }

  Future<List<Expertise>> _fetchExpertise(String contactId) async {
    final result = await contactRepository.getExpertise(contactId);
    if (result is Success<List<Expertise>>) {
      final list =
          result.data.where((element) => element.hasExpertise).toList();
      list.sort(
          (e1, e2) => Comparable.compare(e2.expertiseLevel, e1.expertiseLevel));
      return list;
    }
    return [];
  }
}
