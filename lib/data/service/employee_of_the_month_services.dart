import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:kernel_camp/data/entity/model/employee_of_the_month.dart';
import 'package:kernel_camp/data/service/base_service.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

class EmployeeOfTheMonthServices extends BaseService {
  final FirebaseFirestore _fireStore = FirebaseFirestore.instance;

  Future<List<EmployeeOfTheMonth>> getEmployeeOfTheMonth() async {
    final querySnapshot = await _fireStore
        .collection('employee_of_the_month')
        .orderBy("created_at", descending: true)
        .get();

    return List<EmployeeOfTheMonth>.from(
      querySnapshot.docs.map((doc) => EmployeeOfTheMonth.fromJson(doc.data())),
    );
  }

  Future<String?> downloadCertificate(String certificateLink) async {
    try {
      // Get storage directory
      Directory directory = await getApplicationDocumentsDirectory();
      final String fileName = getFileNameFromUrl(certificateLink) ?? "certificate.pdf";
      String filePath = "${directory.path}/$fileName";
      final uri = Uri.parse(certificateLink);
      final result = await safeDownloadFile(fileUrl: uri, pathname: filePath);
      if (result == true) {
        return filePath;
      }
    } catch (e) {
      debugPrint("Failed to download file");
    }
    return null;
  }

  String? getFileNameFromUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return path.basename(uri.path);
    } catch (e) {
      debugPrint('Error getting filename from URL: $e');
      return null;
    }
  }
}
