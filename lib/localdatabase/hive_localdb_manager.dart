import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/localdatabase/local_db_constant.dart';
import 'package:path_provider/path_provider.dart';

class HiveLocaldbManager {
  configuration() {
    _hiveInstallation();
  }

//Installtion
  _hiveInstallation() async {
    if (!kIsWeb) {
      final appDocumentDir = await getApplicationDocumentsDirectory();
      Hive.init(appDocumentDir.path);
    } else {
      Hive.initFlutter();
    }
    _employeeAdapterRegister();
  }

//ModelClass registry
  _employeeAdapterRegister() async {
    Hive.registerAdapter(ContactAdapter());
    await Hive.openBox<List<dynamic>>(
        LocalDbConstant.localdatabaseEmployeeBoxes);
  }
}
