import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/repository/timecard_repository.dart';
import 'package:kernel_camp/screens/time_tracker_journey/addtimecard/addtimecard_page.dart';
import 'package:kernel_camp/screens/time_tracker_journey/filter/model/time_tracker_filter.dart';
import 'package:kernel_camp/screens/time_tracker_journey/filter/time_tracker_filter_page.dart';
import 'package:kernel_camp/widget/app_icon_button.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import 'bloc/time_tracker_event.dart';
import 'bloc/time_tracker_state.dart';
import 'time_tracker_bloc.dart';
import 'widget/time_tracker_list.dart';
import 'widget/time_tracker_state_view.dart';

class TimeTrackerPage extends StatelessWidget {
  const TimeTrackerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TimeTrackerBloc(
        timeCardRepository: GetIt.instance.get<TimeCardRepository>(),
      )..add(TimeTrackerFetchEvent()),
      child: const ScaffoldBody(
        child: _TimeTrackerScaffold(),
      ),
    );
  }
}

class _TimeTrackerScaffold extends StatelessWidget {
  const _TimeTrackerScaffold();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text('timeTrackerJourney_timeTracker_title'.tr()),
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
      body: BlocConsumer<TimeTrackerBloc, TimeTrackerState>(
        listener: (context, state) {
          if (state is TimeTrackerErrorState && state.isAuthError) {
            context.navigateAndReplace(AppRoute.login);
          }
        },
        builder: (context, state) {
          var bloc = context.read<TimeTrackerBloc>();
          var timeCardDates = bloc.timeCards.keys.toList();
          if (state is TimeTrackerResultState && timeCardDates.isNotEmpty) {
            return const TimeTrackerList();
          } else {
            return TimeTrackerStateView(state: state);
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddTimeCardPage(timeCard: null),
            ),
          );
          if (context.mounted) {
            context.read<TimeTrackerBloc>().add(TimeTrackerFetchEvent());
          }
        },
        child: Icon(
          Icons.add,
          color: Theme.of(context).colorScheme.surface,
        ),
      ),
    );
  }

  _showFilter(BuildContext context) async {
    final bloc = context.read<TimeTrackerBloc>();
    TimeTrackerFilter filter = bloc.filter;
    final result = await TimeTrackerFilterPage.show(context, filter);
    if (result != null && context.mounted) {
      final newFilter = result as TimeTrackerFilter;
      bloc.setFilter(newFilter);
    }
  }
}
