import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../widget/progress.dart';
import '../../../../widget/state_view.dart';
import '../bloc/employee_event.dart';
import '../bloc/employee_state.dart';
import '../employee_bloc.dart';


class EmployeeStateView extends StatelessWidget {
  final EmployeeState state;


  const EmployeeStateView(
      {super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    var st = state;
      if (st is EmployeeLoadingState) {
        return const ProgressView(
          isLoading: true,
          child:  SizedBox(),
        );
      } else if (st is EmployeeErrorState) {
        return StateView(
          title: 'stateView_message'.tr(),
          message: st.error,
          action: 'tryAgain_button_title'.tr(),
          onAction: () {
            context.read<EmployeeBloc>().add(EmployeeFetchEvent());
          },
        );
      }

    return StateView(
        title: 'dashboardJourney_tabEmployee_title'.tr(),
        message: 'employeeJourney_employeeScreen_noData'.tr(),
        action: 'action_try_again'.tr(),
        onAction: () {
          context.read<EmployeeBloc>().add(EmployeeFetchEvent());
        });
  }
}
