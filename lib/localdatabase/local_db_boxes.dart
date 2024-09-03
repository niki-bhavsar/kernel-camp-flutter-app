import 'package:hive/hive.dart';
import 'package:kernel_camp/localdatabase/local_db_constant.dart';

class LocalDbBoxes {
  static Box<List<dynamic>> getEmployeeBox() =>
      Hive.box<List<dynamic>>(LocalDbConstant.localdatabaseEmployeeBoxes);
}
