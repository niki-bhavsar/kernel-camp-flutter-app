import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/widget/app_icon_button.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import 'bloc/employee_event.dart';
import 'bloc/employee_state.dart';
import 'employee_bloc.dart';
import 'widget/employee_list.dart';
import 'widget/employee_state_view.dart';

class EmployeePage extends StatelessWidget {
  const EmployeePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.employee.logScreenView();

    // UI Widgets
    return BlocProvider(
      create: (_) => EmployeeBloc(
        contactRepository: GetIt.instance.get<ContactRepository>(),
      )..add(EmployeeFetchEvent()),
      child: ScaffoldBody(
        child: const _EmployeeScaffold(),
      ),
    );
  }
}

class _EmployeeScaffold extends StatelessWidget {
  const _EmployeeScaffold();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text('dashboardJourney_tabEmployee_title'.tr()),
        centerTitle: false,
        forceMaterialTransparency: true,
        automaticallyImplyLeading: false,
        actions: [
          AppIconButton(
            icon: Icons.search,
            onPressed: () {
              context.navigateAndPush(AppRoute.searchEmployee);
            },
          ),
          SizedBox(width: 16),
        ],
      ),
      body: BlocConsumer<EmployeeBloc, EmployeeState>(
        listener: (context, state) {
          if (state is EmployeeErrorState && state.error?.isAuthError() == true) {
            context.navigateAndReplace(AppRoute.login);
          }
        },
        builder: (context, state) {
          if (state is EmployeeResultState && state.contacts.isNotEmpty) {
            return EmployeeList(
              contacts: state.contacts,
            );
          } else {
            return EmployeeStateView(state: state);
          }
        },
      ),
    );
  }
}
