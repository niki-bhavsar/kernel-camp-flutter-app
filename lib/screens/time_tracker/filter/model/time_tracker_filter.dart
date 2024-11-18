import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/data/entity/model/project.dart';

class TimeTrackerFilter {
  DateTime? startDate;
  DateTime? endDate;
  Project? project;
  Contact? contact;
  Contact loggedInContact;

  TimeTrackerFilter({
    this.startDate,
    this.endDate,
    this.project,
    this.contact,
    required this.loggedInContact,
  });

  reset() {
    DateTime now = DateTime.now();
    startDate = DateTime(now.year, now.month, 1);
    endDate = now;
    project = null;
    resetContact();
  }

  bool shouldEnableContactFilter() {
    final contact = loggedInContact;
    return contact.userRole == "Staff Engineer" || contact.userRole == "Admin";
  }

  TimeTrackerFilter copy() {
    return TimeTrackerFilter(
      startDate: startDate,
      endDate: endDate,
      project: project,
      contact: contact,
      loggedInContact: loggedInContact,
    );
  }

  @override
  String toString() {
    return 'TimeTrackerFilter{startDate: $startDate, endDate: $endDate, contact: ${contact?.firstName}, project: ${project?.projectId}}';
  }

  void resetContact() {
    contact = loggedInContact;
  }
}
