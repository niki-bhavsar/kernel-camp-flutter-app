import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/repository/timeoff_repository.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/screens/time_off_request/filter/model/time_off_request_filter.dart';
import 'package:kernel_camp/screens/time_off_request/filter/time_off_request_filter_page.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/util/text_util.dart';
import 'package:kernel_camp/widget/app_icon_button.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import 'bloc/timeoffrequest_event.dart';
import 'bloc/timeoffrequest_state.dart';
import 'timeoffrequest_bloc.dart';
import 'widget/timeoff_request_list.dart';
import 'widget/timeofftracker_state_view.dart';

class TimeOffRequestPage extends StatelessWidget {
  const TimeOffRequestPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.timeOffRequest.logScreenView();

    // UI Widgets
    return BlocProvider(
      create: (_) => TimeOffRequestBloc(
        timeOffRepository: context.read<TimeOffRepository>(),
      )..add(TimeOffRequestFetchEvent()),
      child: ScaffoldBody(
        child: _TimeOffRequestScaffold(),
      ),
    );
  }
}

class _TimeOffRequestScaffold extends StatelessWidget {
  _showFilter(BuildContext context) async {
    final bloc = context.read<TimeOffRequestBloc>();
    TimeOffRequestFilter filter = bloc.filter;
    final result = await TimeOffRequestFilterPage.show(context, filter);
    if (result != null && context.mounted) {
      final newFilter = result as TimeOffRequestFilter;
      bloc.setFilter(newFilter);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text('timeOffRequestJourney_timeOffRequestScreen_title'.tr()),
        centerTitle: false,
        forceMaterialTransparency: true,
        actions: [
          AppIconButton(
            onPressed: () {
              _showFilter(context);
            },
            icon: Icons.tune,
          ),
          const SizedBox(width: 8)
        ],
      ),
      body: Column(
        children: [
          BlocBuilder<TimeOffRequestBloc, TimeOffRequestState>(
            builder: (context, state) {
              return _SelectedFilter();
            },
          ),
          Expanded(
            child: BlocConsumer<TimeOffRequestBloc, TimeOffRequestState>(
              listener: (context, state) {
                if (state is TimeOffRequestErrorState && state.isAuthError) {
                  context.navigateAndReplace(AppRoute.login);
                }
              },
              builder: (context, state) {
                if (state is TimeOffRequestResultState && state.timeOffRequests.isNotEmpty) {
                  return TimeOffRequestList(
                    timeOffRequestList: state.timeOffRequests,
                  );
                } else {
                  return TimeOffRequestStateView(state: state);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SelectedFilter extends StatelessWidget {
  const _SelectedFilter();

  @override
  Widget build(BuildContext context) {
    List<Widget> filterWidgets = [];
    final bloc = context.read<TimeOffRequestBloc>();
    final filter = bloc.filter;
    filterWidgets.add(_inputChip(
      context,
      value: IntlUtil.convertDateToSting(filter.startDate) ?? "",
    ));
    filterWidgets.add(_inputChip(
      context,
      value: IntlUtil.convertDateToSting(filter.endDate) ?? "",
    ));

    for (String status in filter.statusList) {
      filterWidgets.add(
        _inputChip(
          context,
          value: status,
          onDeleted: filter.statusList.length == 1
              ? null
              : () {
                  filter.statusList.remove(status);
                  bloc.setFilter(filter);
                },
        ),
      );
    }

    if (filter.contact != null) {
      filterWidgets.add(_inputChip(context, value: filter.contact?.fullName() ?? "", onDeleted: () {
        filter.contact = null;
        bloc.setFilter(filter);
      }));
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 10,
        children: filterWidgets,
      ),
    );
  }

  Widget _inputChip(
    BuildContext context, {
    required String value,
    VoidCallback? onDeleted,
  }) {
    if (onDeleted == null) {
      return ActionChip(
        label: Text(TextUtil.unescape(value)),
        labelStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w400,
              color: Theme.of(context).colorScheme.primary,
            ),
        onPressed: () {},
      );
    }

    return InputChip(
      label: Text(TextUtil.unescape(value)),
      labelStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w400,
            color: Theme.of(context).colorScheme.primary,
          ),
      deleteIcon: SvgPicture.asset(
        Assets.icDelete,
        width: 16,
        height: 16,
      ),
      onDeleted: onDeleted,
    );
  }
}
