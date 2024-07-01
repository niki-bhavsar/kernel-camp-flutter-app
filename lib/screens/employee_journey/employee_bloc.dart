import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/screens/employee_journey/bloc/employee_event.dart';
import 'package:kernel_camp/screens/employee_journey/bloc/employee_state.dart';
import '../../data/entity/contact_list_entity.dart';
import '../../data/service/model/call_result.dart';

class EmployeeBloc extends Bloc<EmployeeEvent, EmployeeState> {
  final ContactRepository contactRepository;

  EmployeeBloc({required this.contactRepository})
      : super(EmployeeInitialState()) {
    on<EmployeeFetchEvent>(_handleEmployeeFetchEvent);
  }

  _handleEmployeeFetchEvent(
    EmployeeFetchEvent event,
    Emitter<EmployeeState> emit,
  ) async {
    emit(EmployeeLoadingState());

    final result = await contactRepository.getContacts();
    if (result is Failure<ContactListEntity>) {
      final error = EmployeeErrorState(
        error: result.cause,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<ContactListEntity>) {
      final contactList = result.data.contactList
          .where((element) => element.userRole != "Contractor")
          .toList();
      emit(EmployeeResultState(contacts: contactList));
    }
  }
}
