import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/extension/collections_extension.dart';
import 'package:kernel_camp/localdatabase/local_db_boxes.dart';
import 'package:kernel_camp/localdatabase/local_db_constant.dart';

class EmployeeLocalData {
  static saveEmployeeData(List<Contact> contacts) async {
    final employeeHiveBox = LocalDbBoxes.getEmployeeBox();
    employeeHiveBox.put(LocalDbConstant.localdatabaseEmployeeKey, contacts);
  }

  static List<Contact> getVadodaraEmployee() {
    return getAllEmployee().where((emp) => emp.officeLocation == "2").toList();
  }

  static List<Contact> getAllEmployee() {
    final employeeHiveBox = LocalDbBoxes.getEmployeeBox();
    bool hasContacts = employeeHiveBox.containsKey(LocalDbConstant.localdatabaseEmployeeKey);
    if (hasContacts) {
      return List<Contact>.from(
          employeeHiveBox.get(LocalDbConstant.localdatabaseEmployeeKey)?.cast() ?? []);
    }
    return [];
  }

  static Map<String?, Contact> getEmployeeMap() {
    return getAllEmployee().associateBy((contact) => contact.id);
  }

  static Contact? getEmployeeDetail(String userId) {
    final employeeHiveBox = LocalDbBoxes.getEmployeeBox();
    bool hasContacts = employeeHiveBox.containsKey(LocalDbConstant.localdatabaseEmployeeKey);
    if (hasContacts) {
      try {
        return List<Contact>.from(
                employeeHiveBox.get(LocalDbConstant.localdatabaseEmployeeKey)?.cast() ?? [])
            .firstWhere((contact) => contact.id == userId);
      } catch (e) {
        return null;
      }
    }
    return null;
  }
}
