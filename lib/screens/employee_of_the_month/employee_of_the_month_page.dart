import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/employee_of_the_month_repository.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/screens/employee_of_the_month/employee_of_the_month_bloc.dart';
import 'package:kernel_camp/screens/employee_of_the_month/state/employee_of_the_month_state.dart';
import 'package:kernel_camp/screens/employee_of_the_month/widget/employee_of_the_month_list.dart';
import 'package:kernel_camp/screens/employee_of_the_month/widget/empoyee_of_the_month_state_view.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import '../../data/entity/model/employee_of_the_month.dart';

class EmployeeOfTheMonthPage extends StatelessWidget {
  const EmployeeOfTheMonthPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.employeeOfTheMonth.logScreenView();

    // UI Widgets
    return BlocProvider(
      create: (_) => EmployeeOfTheMonthBloc(
        contactRepository: context.read<ContactRepository>(),
        employeeOfTheMonthRepository: context.read<EmployeeOfTheMonthRepository>(),
      )..fetchEmployeeOfTheMonth(),
      child: const ScaffoldBody(
        child: _EmployeeOfTheMonthScaffold(),
      ),
    );
  }
}

class _EmployeeOfTheMonthScaffold extends StatelessWidget {
  const _EmployeeOfTheMonthScaffold();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text('employeeOfTheMonthScreen_title'.tr()),
      ),
      body: BlocConsumer<EmployeeOfTheMonthBloc, EmployeeOfTheMonthState>(
        listener: (context, state) {
          if (state is EmployeeOfTheMonthErrorState && state.error?.isAuthError() == true) {
            context.navigateAndReplace(AppRoute.login);
          }
        },
        builder: (context, state) {
          var eomCardsData = context.read<EmployeeOfTheMonthBloc>().employeeOfTheMonthCardData;
          if (state is EmployeeOfTheMonthResultState || eomCardsData.isNotEmpty) {
            return EmployeeOfTheMonthTab(eomCardsData);
          } else {
            return EmployeeOfTheMonthStateView(
              state: state,
            );
          }
        },
      ),
    );
  }
}

class EmployeeOfTheMonthTab extends StatefulWidget {
  final Map<String, List<EmployeeOfTheMonth>> eomCardDates;
  const EmployeeOfTheMonthTab(this.eomCardDates, {super.key});

  @override
  State<EmployeeOfTheMonthTab> createState() => _EmployeeOfTheMonthTabState();
}

class _EmployeeOfTheMonthTabState extends State<EmployeeOfTheMonthTab>
    with SingleTickerProviderStateMixin {
  final List<Tab> _tabs = [];
  final List<Widget> _generalWidgets = [];
  late TabController _tabController;
  @override
  void initState() {
    super.initState();
    _tabController = getTabController();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TabBar(
          dividerColor: Colors.transparent,
          controller: _tabController,
          tabs: getTabs(),
          isScrollable: true,
          labelColor: Theme.of(context).colorScheme.primary,
          labelStyle: Theme.of(context).textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
          unselectedLabelStyle: Theme.of(context).textTheme.labelMedium,
        ),
        const SizedBox(height: 8),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: getWidgets(),
          ),
        ),
      ],
    );
  }

  TabController getTabController() {
    return TabController(vsync: this, length: widget.eomCardDates.length);
  }

  Widget getWidget(List<EmployeeOfTheMonth> eomList) {
    return EmployeeOfTheMonthList(eomList: eomList);
  }

  List<Tab> getTabs() {
    _tabs.clear();
    for (String date in widget.eomCardDates.keys.toList()) {
      _tabs.add(Tab(
        child: Text(
          date,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ));
    }
    return _tabs;
  }

  List<Widget> getWidgets() {
    _generalWidgets.clear();
    for (int i = 0; i < _tabs.length; i++) {
      String date = widget.eomCardDates.keys.toList()[i];
      List<EmployeeOfTheMonth> eomList = widget.eomCardDates[date] ?? [];
      _generalWidgets.add(getWidget(eomList));
    }
    return _generalWidgets;
  }
}
