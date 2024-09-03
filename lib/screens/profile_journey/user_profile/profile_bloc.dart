import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/expertise.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/screens/employee_journey/employee_local_data.dart';
import '../../../data/entity/contact_entity.dart';
import '../../../data/entity/expertise_list_entity.dart';
import '../../../data/service/model/call_result.dart';
import 'bloc/profile_event.dart';
import 'bloc/profile_state.dart';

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
    if (result is Failure<ContactEntity>) {
      final contactDetails =
          EmployeeLocalData.getEmployeeDetail(event.contactId);
      if (contactDetails != null) {
        emit(ProfileResultState(contact: contactDetails, expertise: []));
      } else {
        emit(ProfileErrorState(error: result.cause));
      }
    } else if (result is Success<ContactEntity>) {
      emit(ProfileResultState(
        contact: result.data.contact,
        expertise: await _fetchExpertise(event.contactId),
      ));
    }
  }

  Future<List<Expertise>> _fetchExpertise(String contactId) async {
    final result = await contactRepository.getExpertise(contactId);
    if (result is Success<ExpertiseListEntity>) {
      final list = result.data.expertise
          .where((element) => element.hasExpertise)
          .toList();
      list.sort(
          (e1, e2) => Comparable.compare(e2.expertiseLevel, e1.expertiseLevel));
      return list;
    }
    return [];
  }
}
