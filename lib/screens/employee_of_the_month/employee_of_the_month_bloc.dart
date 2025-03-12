import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/employee_of_the_month.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/employee_of_the_month_repository.dart';
import 'package:kernel_camp/screens/employee_of_the_month/state/employee_of_the_month_state.dart';
import 'package:kernel_camp/util/intl_util.dart';

class EmployeeOfTheMonthBloc extends Cubit<EmployeeOfTheMonthState> {
  final EmployeeOfTheMonthRepository employeeOfTheMonthRepository;
  final ContactRepository contactRepository;
  Map<String, List<EmployeeOfTheMonth>> employeeOfTheMonthCardData = {};

  EmployeeOfTheMonthBloc({
    required this.contactRepository,
    required this.employeeOfTheMonthRepository,
  }) : super(EmployeeOfTheMonthInitialState());

  fetchEmployeeOfTheMonth() async {
    emit(EmployeeOfTheMonthLoadingState());
    List<EmployeeOfTheMonth> employeeOfMonthsData =
        await employeeOfTheMonthRepository.getEmployeeOfTheMonth();
    final contactMap = contactRepository.getCacheContactsMap();

    final newList = employeeOfMonthsData.map((item) {
      item.icon = contactMap[item.employeeId]?.image;
      item.employeeName = contactMap[item.employeeId]?.fullName();
      item.userRole = contactMap[item.employeeId]?.userRole;
      item.department = contactMap[item.employeeId]?.department;
      return item;
    }).toList();

    final data = <String, List<EmployeeOfTheMonth>>{};
    final employeeOfTheMonthList = newList;
    employeeOfTheMonthList.sort((a, b) {
      var date1 = a.eomAT;
      var date2 = b.eomAT;
      if (date1 == null || date2 == null) return 0;
      return date2.compareTo(date1);
    });

    for (final timeCard in employeeOfTheMonthList) {
      final date = IntlUtil.format(timeCard.eomAT, pattern: "MMMM-yyyy");
      var list = data[date ?? ""];
      if (list == null) {
        list = <EmployeeOfTheMonth>[];
        data[date ?? ""] = list;
      }
      list.add(timeCard);
    }
    employeeOfTheMonthCardData = data;
    emit(EmployeeOfTheMonthResultState(employeeOfTheMonthCards: data));
  }

  Future<String?> downloadCertificate(String certificateUrlLink) async {
    emit(EmployeeOfTheMonthLoadingState());
    final filePath = await employeeOfTheMonthRepository.downloadCertificate(certificateUrlLink);
    if (filePath != null) {
      emit(EmployeeOfTheMonthResultState(employeeOfTheMonthCards: employeeOfTheMonthCardData));
      return filePath;
    } else {
      emit(EmployeeOfTheMonthErrorState(message: "Failed to download certificate"));
      return null;
    }
  }
}
