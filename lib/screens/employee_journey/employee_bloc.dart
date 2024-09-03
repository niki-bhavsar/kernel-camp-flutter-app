import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/screens/employee_journey/bloc/employee_event.dart';
import 'package:kernel_camp/screens/employee_journey/bloc/employee_state.dart';
import 'package:kernel_camp/screens/employee_journey/employee_local_data.dart';
import '../../data/entity/contact_list_entity.dart';
import '../../data/service/model/call_result.dart';

class EmployeeBloc extends Bloc<EmployeeEvent, EmployeeState> {
  final ContactRepository contactRepository;

  List<Contact> contacts = [];
  EmployeeBloc({required this.contactRepository})
      : super(EmployeeInitialState()) {
    on<EmployeeFetchEvent>(_handleEmployeeFetchEvent);
    on<EmployeeFilterEvent>(_handleFilterEvent);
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
      final localData = EmployeeLocalData.getEmployeeData();
      if (localData.isNotEmpty) {
        contacts = localData;
        emit(
            EmployeeResultState(contacts: contacts, filteredContact: contacts));
      } else {
        emit(error);
      }
    } else if (result is Success<ContactListEntity>) {
      final contactList = result.data.contactList
          .where((element) => element.userRole != "Contractor")
          .toList();
      contacts = contactList;
      EmployeeLocalData.saveEmployeeData(contactList);
      emit(EmployeeResultState(
          contacts: contactList, filteredContact: contactList));
    }
  }

  _handleFilterEvent(
    EmployeeFilterEvent event,
    Emitter<EmployeeState> emit,
  ) {
    if (event.searchValue.trim().isEmpty) {
      emit(EmployeeResultState(filteredContact: contacts, contacts: contacts));
    } else {
      final filtered = contacts.where((element) {
        return element
            .fullName()
            .toLowerCase()
            .contains(event.searchValue.toLowerCase());
      }).toList();
      emit(EmployeeResultState(filteredContact: filtered, contacts: contacts));
    }
  }
}
