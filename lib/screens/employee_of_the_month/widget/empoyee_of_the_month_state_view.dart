import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kernel_camp/screens/employee_of_the_month/state/employee_of_the_month_state.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/state_view.dart';

class EmployeeOfTheMonthStateView extends StatelessWidget {
  final EmployeeOfTheMonthState state;

  const EmployeeOfTheMonthStateView({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    var st = state;
    if (st is EmployeeOfTheMonthLoadingState) {
      return const ProgressView(
        isLoading: true,
        child: SizedBox(),
      );
    }
    return StateView(
      icon: Assets.icNoData,
      title: 'employeeOfTheMonthScreen_emptyError_title'.tr(),
      message: 'employeeOfTheMonthScreenScreen_emptyError_message'.tr(),
    );
  }
}
