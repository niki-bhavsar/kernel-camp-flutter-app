import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/screens/employee/list/bloc/employee_event.dart';
import 'package:kernel_camp/screens/employee/list/bloc/employee_state.dart';
import 'package:kernel_camp/screens/employee/list/widget/employee_list.dart';
import 'package:kernel_camp/screens/employee/list/widget/employee_state_view.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import '../list/employee_bloc.dart';

class EmployeeSearchPage extends StatelessWidget {
  const EmployeeSearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.employeeSearch.logScreenView();

    // UI Widgets
    return BlocProvider(
      create: (_) => EmployeeBloc(
        contactRepository: GetIt.instance.get<ContactRepository>(),
      )..add(EmployeeFilterEvent()),
      child: ScaffoldBody(
        child: const _EmployeeSearchView(),
      ),
    );
  }
}

class _EmployeeSearchView extends StatelessWidget {
  const _EmployeeSearchView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text('Search Employee'),
        centerTitle: false,
        forceMaterialTransparency: true,
      ),
      body: BlocBuilder<EmployeeBloc, EmployeeState>(
        builder: (context, state) {
          if (state is EmployeeResultState) {
            return Column(
              children: [
                const SizedBox(height: 8.0),
                _EmployeeSearchField(),
                const SizedBox(height: 8.0),
                Expanded(
                  child: EmployeeList(
                    contacts: state.filteredContact,
                  ),
                )
              ],
            );
          }
          return EmployeeStateView(state: state);
        },
      ),
    );
  }
}

class _EmployeeSearchField extends StatelessWidget {
  const _EmployeeSearchField();

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<EmployeeBloc>();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextField(
        controller: bloc.controller,
        onChanged: (text) {
          bloc.add(EmployeeFilterEvent(query: text));
        },
        decoration: InputDecoration(
          prefixIcon: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Icon(Icons.search_rounded),
          ),
          suffixIcon: IconButton(
            icon: const Icon(Icons.cancel_outlined),
            onPressed: () {
              bloc.controller.clear();
              bloc.add(EmployeeFilterEvent());
            },
          ),
          labelText: 'Search Employee',
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey, width: 2.0),
            borderRadius: BorderRadius.all(Radius.circular(8.0)),
          ),
          border: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey, width: 2.0),
            borderRadius: BorderRadius.all(Radius.circular(8.0)),
          ),
        ),
      ),
    );
  }
}
