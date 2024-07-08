import 'package:kernel_camp/data/entity/model/contact.dart';

sealed class EmployeeState {}

class EmployeeInitialState extends EmployeeState {}

class EmployeeLoadingState extends EmployeeState {}

class EmployeeResultState extends EmployeeState {
  final List<Contact> contacts;
  final List<Contact> filteredContact;
  EmployeeResultState({ 
    required this.filteredContact, 
    required this.contacts,
  }
  );
}

class EmployeeErrorState extends EmployeeState {
  final String error;
  final bool isAuthError;

  EmployeeErrorState({
    required this.error,
    required this.isAuthError,
  });
}
