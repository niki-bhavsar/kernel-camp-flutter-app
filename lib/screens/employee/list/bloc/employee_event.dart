sealed class EmployeeEvent {}

class EmployeeFetchEvent extends EmployeeEvent {}

class EmployeeFilterEvent extends EmployeeEvent {
  final String? query;
  EmployeeFilterEvent({this.query});
}
