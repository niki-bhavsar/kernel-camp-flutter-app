import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

import 'bloc/employee_event.dart';
import 'bloc/employee_state.dart';

class EmployeeBloc extends Bloc<EmployeeEvent, EmployeeState> {
  final ContactRepository contactRepository;
  final TextEditingController controller = TextEditingController();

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
        message: result.message,
        error: result.error,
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
    if (contacts.isEmpty) {
      contacts = contactRepository.getCacheContacts();
      contacts.sort((a, b) => a.fullName().compareTo(b.fullName()));
    }
    String? query = event.query;
    if (query == null || query.trim().isEmpty) {
      emit(EmployeeResultState(filteredContact: contacts, contacts: contacts));
    } else {
      final filtered = contacts.where((element) {
        return element.fullName().toLowerCase().contains(query.toLowerCase());
      }).toList();
      emit(EmployeeResultState(filteredContact: filtered, contacts: contacts));
    }
  }
}
