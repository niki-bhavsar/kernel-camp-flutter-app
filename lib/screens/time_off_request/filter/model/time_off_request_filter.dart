import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/util/intl_util.dart';

class TimeOffRequestFilter {
  DateTime startDate;
  DateTime endDate;
  List<String> statusList;
  Contact? contact;

  TimeOffRequestFilter({
    required this.startDate,
    required this.endDate,
    required this.statusList,
    this.contact,
  });

  reset() {
    //  List<String> statusList = ["Approved", "Pending", "Cancelled", "Denied"];
    DateTime now = DateTime.now();
    startDate = now.startOfYear;
    endDate = now.endOfYear.addDays(30);
    contact = null;
    statusList = ["Pending"];
  }

  TimeOffRequestFilter copy() {
    return TimeOffRequestFilter(
      startDate: startDate,
      endDate: endDate,
      contact: contact,
      statusList: statusList,
    );
  }
}
