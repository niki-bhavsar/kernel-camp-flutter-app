import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/screens/employee_journey/bloc/employee_event.dart';
import 'package:kernel_camp/screens/employee_journey/bloc/employee_state.dart';
import 'package:kernel_camp/screens/employee_journey/employee_bloc.dart';
import 'package:kernel_camp/screens/employee_journey/employee_search/widget/emplyee_card.dart';
import 'package:kernel_camp/screens/employee_journey/employee_search/widget/search_textfield.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/state_view.dart';

class EmployeeSearchPage extends StatelessWidget {
  const EmployeeSearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => EmployeeBloc(
        contactRepository: GetIt.instance.get<ContactRepository>(),
      )..add(EmployeeFetchEvent()),
      child: const _EmployeeSearchView(),
    );
  }
}

class _EmployeeSearchView extends StatelessWidget {
  const _EmployeeSearchView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Employee'),
        centerTitle: false,
      ),
      body: BlocConsumer<EmployeeBloc, EmployeeState>(
        listener: (context, state) {
          if (state is EmployeeErrorState && state.isAuthError) {
            context.navigateAndReplace(AppRoute.login);
          }
        },
        builder: (context, state) {
          if (state is EmployeeResultState) {
            return Flex(
              direction: Axis.vertical,
              children: [
                const SizedBox(
                  height: 8.0,
                ),
                SearchTextField(onChanged: (text) {
                  context.read<EmployeeBloc>().add(EmployeeFilterEvent(text));
                }),
                const SizedBox(
                  height: 8.0,
                ),
                Flexible(child: EmployeeList(contacts: state.filteredContact))
              ],
            );
          } else if (state is EmployeeErrorState) {
            return StateView(
              title: 'stateView_message'.tr(),
              message: state.error,
              action: 'tryAgain_button_title'.tr(),
              onAction: () {
                context.read<EmployeeBloc>().add(EmployeeFetchEvent());
              },
            );
          }
          return ProgressView(
            isLoading: state is EmployeeLoadingState,
            child: const SizedBox(),
          );
        },
      ),
    );
  }
}

class EmployeeList extends StatefulWidget {
  final List<Contact> contacts;
  const EmployeeList({super.key, required this.contacts});

  @override
  State<EmployeeList> createState() {
    return EmployeeListState();
  }
}

class EmployeeListState extends State<EmployeeList> {
  List<Contact> contacts = [];

  @override
  void initState() {
    super.initState();
    contacts = widget.contacts;
  }

  @override
  void didUpdateWidget(covariant EmployeeList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.contacts != widget.contacts) {
      setState(() {
        contacts = widget.contacts;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return contacts.isEmpty
        ? const Center(
            child: Text(
            "No employee found",
            textAlign: TextAlign.center,
          ))
        : ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: contacts.length,
            itemBuilder: (BuildContext context, int index) {
              return EmployeeCard(contact: contacts[index]);
            },
            separatorBuilder: (context, index) {
              return const SizedBox(height: 8);
            },
          );
  }
}
