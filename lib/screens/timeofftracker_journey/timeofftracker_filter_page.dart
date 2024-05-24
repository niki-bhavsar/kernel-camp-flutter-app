import 'package:flutter/material.dart';
import 'package:kernel_camp/theme/colors.dart';


class TimeOffTrackerFilterPage extends StatefulWidget {
  final Map<String, String> filter;
  const TimeOffTrackerFilterPage({
    required this.filter,
    super.key,
  });

  @override
  State<TimeOffTrackerFilterPage> createState() => _TimeOffTrackerFilterPageState();
}

List<String> leaveArray = ['Upcoming','Past'];
List<String> statusArray = ['Approved','Cancelled','Declined', 'Pending'];
List<String> typeArray = ['Full Day','Half Day'];


class _TimeOffTrackerFilterPageState extends State<TimeOffTrackerFilterPage> {

  @override
  Widget build(BuildContext context) {

    return Column(mainAxisSize: MainAxisSize.min, children: <Widget>[
      Container(
        alignment: Alignment.topLeft,
        padding: const EdgeInsets.all(20),
        child: Text('Filters',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600, color: appCustomGreenColor)),
      ),
      Container(
          alignment: Alignment.topLeft,
          padding: const EdgeInsets.only(left: 20),
          child: Text(
              'Show Leave',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w500, color: appCustomGrayColor)
          ),
      ),
      Container(
        alignment: Alignment.topLeft,
        padding: const EdgeInsets.only(left: 20),
        child: Wrap(
          spacing: 10,
          alignment: WrapAlignment.start,
          children: List<Widget>.generate(
            leaveArray.length,
            (int index) {
              return ChoiceChip(
                selectedColor: appCustomGreenColor,
                label: Text(leaveArray[index],
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall
                        ?.copyWith(fontWeight: FontWeight.w400)),
                selected: widget.filter["leave"] == leaveArray[index],
                onSelected: (bool selected) {
                  setState(() {
                    widget.filter["leave"] = leaveArray[index];
                  });
                },
              );
            },
          ).toList(),
        ),
      ),
      Container(
          alignment: Alignment.topLeft,
          padding: const EdgeInsets.only(left: 20, top: 20),
          child: Text(
              'Leave Status',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w500, color: appCustomGrayColor)
          )
      ),
      Container(
        alignment: Alignment.topLeft,
        padding: const EdgeInsets.only(left: 20),
        child: Wrap(
          spacing: 10,
          alignment: WrapAlignment.start,
          children: List<Widget>.generate(
            statusArray.length,
            (int index) {
              return ChoiceChip(
                selectedColor: appCustomGreenColor,
                label: Text(statusArray[index],
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall
                        ?.copyWith(fontWeight: FontWeight.w400)),
                selected: widget.filter["status"] == statusArray[index],
                onSelected: (bool selected) {
                  setState(() {
                    widget.filter["status"] = statusArray[index];
                  });
                },
              );
            },
          ).toList(),
        ),
      ),
      Container(
          alignment: Alignment.topLeft,
          padding: const EdgeInsets.only(left: 20, top: 20),
          child: Text(
              'Leave Type',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w500, color: appCustomGrayColor))
      ),
      Container(
        alignment: Alignment.topLeft,
        padding: const EdgeInsets.only(left: 20),
        child: Wrap(
          spacing: 10,
          alignment: WrapAlignment.start,
          children: List<Widget>.generate(
            typeArray.length,
                (int index) {
              return ChoiceChip(
                selectedColor: appCustomGreenColor,
                label: Text(typeArray[index],
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall
                        ?.copyWith(fontWeight: FontWeight.w400)),
                selected: widget.filter["type"] == typeArray[index],
                onSelected: (bool selected) {
                  setState(() {
                    widget.filter["type"] = typeArray[index];
                  });
                },
              );
            },
          ).toList(),
        ),
      ),
      const Padding(
        // alignment: Alignment.topLeft,
        padding: EdgeInsets.only(left: 20, right: 20),
        child:  Divider(
          color: appCustomLightGray,
          thickness: 1,
        ),
      ),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: <Widget>[
            Expanded(
              flex: 1,
              child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(8))),
                  ),
                  onPressed: () {
                    widget.filter.clear();
                    Navigator.pop(context, widget.filter);
                  },
                  child: Text('RESET',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: appCustomGreenColor))),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 1,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  backgroundColor: appCustomGreenColor,
                  shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(8))),
                ),
                onPressed: () {
                  Navigator.pop(context, widget.filter);
                },
                child: Text('SUBMIT',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: appCustomWhiteColor)),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 16)
    ]);
  }
}
