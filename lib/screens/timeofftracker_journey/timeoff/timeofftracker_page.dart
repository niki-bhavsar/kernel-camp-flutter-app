import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/manager.dart';
import 'package:kernel_camp/data/repository/timeoff_repository.dart';
import 'package:kernel_camp/screens/timeofftracker_journey/timeoff/timeofftracker_bloc.dart';
import 'package:kernel_camp/screens/timeofftracker_journey/timeoff/widget/timeoff_leave_balance_view.dart';
import 'package:kernel_camp/screens/timeofftracker_journey/timeoff/widget/timeofftracker_filter_page.dart';
import 'package:kernel_camp/screens/timeofftracker_journey/timeoff/widget/timeofftracker_state_view.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';
import '../addtimeoff/addtimeoff_page.dart';
import 'bloc/timeofftracker_event.dart';
import 'bloc/timeofftracker_state.dart';

class TimeOffTrackerPage extends StatelessWidget {
  final Map<String, String> _filter = {};

  TimeOffTrackerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TimeOffTrackerBloc(
        timeOffRepository: GetIt.instance.get<TimeOffRepository>(),
      )..add(TimeOffTrackerFetchEvent()),
      child: ScaffoldBody(
        child: _TimeOffTrackerScaffold(_filter),
      ),
    );
  }
}

class _TimeOffTrackerScaffold extends StatelessWidget {
  final Map<String, String> filter;

  const _TimeOffTrackerScaffold(this.filter);

  @override
  Widget build(BuildContext context) {
    List<Manager>? managerArray;
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text('timeOffJourney_timeOffScreen_title'.tr()),
        centerTitle: false,
        forceMaterialTransparency: true,
        actions: [
          IconButton(
            onPressed: () async {
              final result = await _modalBottomSheetMenu(context);
              if (result != null) {
                final newFilter = result as Map<String, String>;
                filter.clear();
                filter.addAll(newFilter);
                if (!context.mounted) return;
                context.read<TimeOffTrackerBloc>().add(TimeOffTrackerFilterEvent(filter: filter));
              }
            },
            icon: SvgPicture.asset(
              Assets.icFilter,
              width: 24,
              height: 24,
              colorFilter: ColorFilter.mode(Theme.of(context).colorScheme.primary, BlendMode.srcIn),
            ),
          ),
        ],
      ),
      body: BlocConsumer<TimeOffTrackerBloc, TimeOffTrackerState>(
        listener: (context, state) {
          if (state is TimeOffTrackerErrorState && state.isAuthError) {
            context.navigateAndReplace(AppRoute.login);
          }
        },
        builder: (context, state) {
          if (state is TimeOffTrackerResultState && state.timeOffList.timeOffList.isNotEmpty) {
            managerArray = state.timeOffList.managers;
            return TimeOffTrackerLeaveBalanceView(
              filter: filter,
              timeOffList: state.timeOffList,
            );
          } else {
            return TimeOffTrackerStateView(state: state);
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // context.navigateAndPush(AppRoute.addTimeOff);
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddTimeOffPage(managerArray: managerArray),
            ),
          ).then((value) {
            if (context.mounted) {
              context.read<TimeOffTrackerBloc>().add(TimeOffTrackerFetchEvent());
            }
          });
        },
        child: Icon(
          Icons.add,
          color: Theme.of(context).colorScheme.surface,
        ),
      ),
    );
  }

  Future _modalBottomSheetMenu(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return TimeOffTrackerFilterPage(filter: Map<String, String>.from(filter));
      },
    );
  }
}
