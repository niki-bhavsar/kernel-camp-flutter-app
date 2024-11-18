import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

import 'bloc/employee_event.dart';
import 'bloc/employee_state.dart';

class EmployeeBloc extends Bloc<EmployeeEvent, EmployeeState> {
  final ContactRepository contactRepository;

  List<Contact> contacts = [];

  EmployeeBloc({required this.contactRepository}) : super(EmployeeInitialState()) {
    on<EmployeeFetchEvent>(_handleEmployeeFetchEvent);
    on<EmployeeFilterEvent>(_handleFilterEvent);
  }

  _handleEmployeeFetchEvent(
    EmployeeFetchEvent event,
    Emitter<EmployeeState> emit,
  ) async {
    emit(EmployeeLoadingState());
    final result = await contactRepository.getContacts();
    if (result is Failure<List<Contact>>) {
      final error = EmployeeErrorState(
        error: result.cause,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<List<Contact>>) {
      contacts = result.data;
      emit(EmployeeResultState(contacts: contacts, filteredContact: contacts));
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
        return element.fullName().toLowerCase().contains(event.searchValue.toLowerCase());
      }).toList();
      emit(EmployeeResultState(filteredContact: filtered, contacts: contacts));
    }
  }
}
