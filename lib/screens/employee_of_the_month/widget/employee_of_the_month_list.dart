import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:kernel_camp/data/entity/model/employee_of_the_month.dart';
import 'package:kernel_camp/screens/employee_of_the_month/widget/employee_of_the_month_card.dart';

class EmployeeOfTheMonthList extends StatelessWidget {
  final List<EmployeeOfTheMonth> eomList;

  const EmployeeOfTheMonthList({
    required this.eomList,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 24),
        itemCount: eomList.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (BuildContext context, int index) {
          return SizedBox(
            width: 420,
            child: EmployeeOfTheMonthCard(
              employeeOfTheMonth: eomList[index],
            ),
          );
        },
      );
    }

    return CarouselSlider.builder(
      itemCount: eomList.length,
      itemBuilder: (BuildContext context, int index, int pageViewIndex) {
        return EmployeeOfTheMonthCard(
          employeeOfTheMonth: eomList[index],
        );
      },
      options: CarouselOptions(
        viewportFraction: 0.9,
        disableCenter: true,
        enableInfiniteScroll: false,
        autoPlayCurve: Curves.fastOutSlowIn,
        enlargeFactor: 0.3,
        scrollDirection: Axis.horizontal,
      ),
    );
  }
}
