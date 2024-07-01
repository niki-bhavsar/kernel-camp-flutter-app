import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/data/entity/model/expertise.dart';
import '../../../data/entity/expertise_entity.dart';
import '../../../data/entity/expertise_list_entity.dart';
import '../../../data/preference/session_pref.dart';
import '../../../data/repository/contact_repository.dart';
import '../../../data/service/model/call_result.dart';
import 'bloc/manage_user_skills_event.dart';
import 'bloc/manage_user_skills_state.dart';

class ManageUserSkillsBloc extends Bloc<ManageUserSkillsEvent, ManageUserSkillsState> {
  final ContactRepository contactRepository;

  List<Expertise> selectedSkills = [];
  List<Expertise> expertises = [];

  ManageUserSkillsBloc({required this.contactRepository})
      : super(ManageUserSkillsInitialState()) {
    on<ManageUserSkillsFetchEvent>(_handleManageUserSkillsFetchEvent);
    on<ManageUserSkillsSaveEvent>(_handleManageUserSkillsSaveEvent);
  }

  _handleManageUserSkillsFetchEvent(
      ManageUserSkillsFetchEvent event,
    Emitter<ManageUserSkillsState> emit,
  ) async {
    emit(ManageUserSkillsLoadingState());

    final sessionPref = GetIt.instance.get<SessionPref>();

    final result = await contactRepository.getExpertise(sessionPref.getUserId());

    if (result is Failure<ExpertiseListEntity>) {
      final error = ManageUserSkillsErrorState(
        error: result.cause,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<ExpertiseListEntity>) {
      expertises.clear();
      expertises.addAll(result.data.expertise.toList());
      expertises.sort(
              (e1, e2) => Comparable.compare(e2.expertiseLevel, e1.expertiseLevel));
      emit(ManageUserSkillsResultState(isSaveData: false));
    }
  }

  _handleManageUserSkillsSaveEvent(
      ManageUserSkillsSaveEvent event,
      Emitter<ManageUserSkillsState> emit,
      ) async {
    emit(ManageUserSkillsLoadingState());

    List<Map<String, String>> expertiseList = [{}];
    for(Expertise skill in selectedSkills){
      Map<String, String> dict = {};
      dict["expertise_id"] = skill.expertiseId.toString();
      dict["expertise_level"] = skill.expertiseLevel.toString();
      expertiseList.add(dict);
    }

    final result = await contactRepository.saveExpertise(expertiseList);

    if (result is Failure<ExpertiseEntity>) {
      final error = ManageUserSkillsErrorState(
        error: result.cause,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<ExpertiseEntity>) {

      emit(ManageUserSkillsResultState(isSaveData: true));
    }
  }
}
