import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/manager.dart';
import 'package:kernel_camp/data/entity/model/time_off_request.dart';
import 'package:kernel_camp/extension/build_context_extension.dart';
import 'package:kernel_camp/util/keyboard_util.dart';
import 'package:kernel_camp/widget/progress.dart';

import '../state/time_off_request_details_state.dart';
import '../time_off_request_details_bloc.dart';

class LeaveActionCard extends StatelessWidget {
  final TimeOffRequest timeOffRequest;

  const LeaveActionCard({
    super.key,
    required this.timeOffRequest,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TimeOffRequestDetailsCubit, TimeOffRequestDetailsState>(
      listener: (context, state) {
        if (state is TimeOffRequestDetailsResultState) {
          if (state.isApproved) {
            context.showSnackBar("Time Off Request Approved!");
          } else {
            context.showSnackBar("Time Off Request Denied!");
          }
          Future.delayed(Duration(milliseconds: 1500), () {
            if (context.mounted) Navigator.pop(context, true);
          });
        } else if (state is TimeOffRequestDetailsErrorState) {
          if (state.isAuthError) {
            context.showSnackBar(state.error);
          } else {
            context.showSnackBar(state.error);
          }
        }
      },
      builder: (context, state) {
        return ProgressView(
          isLoading: state is TimeOffRequestDetailsLoadingState,
          child: _LeaveAction(),
        );
      },
    );
  }
}

class _LeaveAction extends StatelessWidget {
  const _LeaveAction();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TimeOffRequestDetailsCubit>();
    final managers = cubit.managers;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Take Action",
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 16),
            if (managers.isNotEmpty)
              DropdownButtonFormField<Manager>(
                value: cubit.nextApprover,
                decoration: InputDecoration(
                  labelText: "Select Manager",
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                ),
                borderRadius: BorderRadius.circular(8),
                icon: const Icon(Icons.arrow_drop_down),
                iconEnabledColor: Colors.grey[800],
                style: Theme.of(context).textTheme.bodyMedium,
                onChanged: (Manager? manager) {
                  cubit.setNextApprover(manager);
                },
                items: managers.map<DropdownMenuItem<Manager>>((Manager value) {
                  return DropdownMenuItem<Manager>(
                    value: value,
                    child: Text(
                      value.userName ?? "",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  );
                }).toList(),
              ),
            SizedBox(height: 16),
            TextFormField(
              controller: cubit.detailsTextController,
              decoration: const InputDecoration(
                labelText: "Add your comment",
              ),
              maxLines: 2,
              style: Theme.of(context).textTheme.titleMedium,
              textInputAction: TextInputAction.done,
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      KeyboardUtil.hideKeyboard(context);
                      cubit.takeAction(isApproved: false);
                    },
                    child: Text("Deny"),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: FilledButton(
                    onPressed: () {
                      KeyboardUtil.hideKeyboard(context);
                      cubit.takeAction(isApproved: true);
                    },
                    child: Text("Approve"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
