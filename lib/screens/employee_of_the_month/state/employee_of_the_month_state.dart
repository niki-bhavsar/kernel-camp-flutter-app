import 'package:kernel_camp/data/entity/model/employee_of_the_month.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

sealed class EmployeeOfTheMonthState {}

class EmployeeOfTheMonthInitialState extends EmployeeOfTheMonthState {}

class EmployeeOfTheMonthLoadingState extends EmployeeOfTheMonthState {}

class EmployeeOfTheMonthResultState extends EmployeeOfTheMonthState {
  Map<String, List<EmployeeOfTheMonth>> employeeOfTheMonthCards;
  EmployeeOfTheMonthResultState({required this.employeeOfTheMonthCards});
}

class EmployeeOfTheMonthErrorState extends EmployeeOfTheMonthState {
  final String message;
  final ErrorCause? error;

  EmployeeOfTheMonthErrorState({
    required this.message,
    this.error,
  });
}
