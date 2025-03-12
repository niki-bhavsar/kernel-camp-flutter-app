import 'package:kernel_camp/data/entity/model/employee_of_the_month.dart';
import 'package:kernel_camp/data/service/employee_of_the_month_services.dart';

abstract interface class EmployeeOfTheMonthRepository {
  Future<List<EmployeeOfTheMonth>> getEmployeeOfTheMonth();

  Future<String?> downloadCertificate(String certificateLink);
}

base class EmployeeOfTheMonthRepositoryImpl implements EmployeeOfTheMonthRepository {
  final EmployeeOfTheMonthServices employeeOfTheMonthServices;

  EmployeeOfTheMonthRepositoryImpl({
    required this.employeeOfTheMonthServices,
  });

  @override
  Future<List<EmployeeOfTheMonth>> getEmployeeOfTheMonth() {
    return employeeOfTheMonthServices.getEmployeeOfTheMonth();
  }

  @override
  Future<String?> downloadCertificate(String certificateLink) async {
    return employeeOfTheMonthServices.downloadCertificate(certificateLink);
  }
}
