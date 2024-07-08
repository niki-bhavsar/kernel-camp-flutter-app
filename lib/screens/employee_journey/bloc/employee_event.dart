sealed class EmployeeEvent {}

class EmployeeFetchEvent extends EmployeeEvent {}
class EmployeeFilterEvent extends EmployeeEvent {
   final String searchValue;
   EmployeeFilterEvent(this.searchValue);
}
