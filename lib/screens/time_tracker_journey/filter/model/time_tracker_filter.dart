import 'package:get_it/get_it.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/data/entity/model/project.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/screens/employee_journey/employee_local_data.dart';

class TimeTrackerFilter {
  DateTime? startDate;
  DateTime? endDate;
  Project? project;
  Contact? contact;

  TimeTrackerFilter({
    this.startDate,
    this.endDate,
    this.project,
    this.contact,
  });

  reset() {
    DateTime now = DateTime.now();
    startDate = DateTime(now.year, now.month, 1);
    endDate = now;
    project = null;
    resetContact();
  }

  bool shouldEnableContactFilter() {
    final pref = GetIt.instance.get<SessionPref>();
    final contact = EmployeeLocalData.getEmployeeDetail(pref.getUserId());
    return contact?.userRole == "Staff Engineer" || contact?.userRole == "Admin";
  }

  TimeTrackerFilter copy() {
    return TimeTrackerFilter(
      startDate: startDate,
      endDate: endDate,
      project: project,
      contact: contact,
    );
  }

  @override
  String toString() {
    return 'TimeTrackerFilter{startDate: $startDate, endDate: $endDate, contact: ${contact?.firstName}, project: ${project?.projectId}}';
  }

  void resetContact() {
    final pref = GetIt.instance.get<SessionPref>();
    contact = EmployeeLocalData.getEmployeeDetail(pref.getUserId());
  }
}
