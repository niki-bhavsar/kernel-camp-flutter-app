import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/screens/employee_journey/bloc/employee_event.dart';
import 'package:kernel_camp/screens/employee_journey/bloc/employee_state.dart';
import 'package:kernel_camp/screens/employee_journey/employee_bloc.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/widget/circle_profile_avatar.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';
import 'package:kernel_camp/widget/state_view.dart';

class EmployeePage extends StatelessWidget {
  const EmployeePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => EmployeeBloc(
        contactRepository: GetIt.instance.get<ContactRepository>(),
      )..add(EmployeeFetchEvent()),
      child: const _EmployeeScaffold(),
    );
  }
}

class _EmployeeScaffold extends StatelessWidget {
  const _EmployeeScaffold();

  @override
  Widget build(BuildContext context) {
    return ScaffoldBody(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Employees'),
          centerTitle: false,
          forceMaterialTransparency: true,
          automaticallyImplyLeading: false,
          actions: [
            IconButton(
              onPressed: () {
                context.navigateAndPush(AppRoute.searchEmployee);
              },
              icon: SvgPicture.asset(
                Assets.icSearch,
                width: 24,
                height: 24,
                colorFilter: ColorFilter.mode(
                  Theme.of(context).colorScheme.primary,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ],
        ),
        body: BlocConsumer<EmployeeBloc, EmployeeState>(
          listener: (context, state) {
            if (state is EmployeeErrorState && state.isAuthError) {
              context.navigateAndReplace(AppRoute.login);
            }
          },
          builder: (context, state) {
            if (state is EmployeeResultState) {
              return _EmployeeList(
                contacts: state.contacts,
              );
            } else if (state is EmployeeErrorState) {
              return StateView(
                title: 'stateView_message'.tr(),
                message: state.error,
              );
            }
            return ProgressView(
              isLoading: state is EmployeeLoadingState,
              child: const SizedBox(),
            );
          },
        ),
      ),
    );
  }
}

class _EmployeeList extends StatelessWidget {
  final List<Contact> contacts;

  const _EmployeeList({required this.contacts});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      itemCount: contacts.length,
      itemBuilder: (BuildContext context, int index) {
        return _EmployeeCard(contact: contacts[index]);
      },
      separatorBuilder: (context, index) {
        return const SizedBox(height: 8);
      },
    );
  }
}

class _EmployeeCard extends StatelessWidget {
  final Contact contact;

  const _EmployeeCard({required this.contact});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        title: Text(
          contact.fullName(),
          style: Theme.of(context).textTheme.titleSmall,
        ),
        subtitle: Text(
          "${contact.userRole ?? ""}\t|\t${contact.department ?? ""}",
          style: Theme.of(context).textTheme.bodySmall,
        ),
        leading: CircleProfileAvatar(
          width: 48,
          height: 48,
          imageUrl: contact.image,
        ),
        onTap: () {
          context.navigateAndPush2(AppRoute.profile, contact.id.toString());
        },
      ),
    );
  }
}
