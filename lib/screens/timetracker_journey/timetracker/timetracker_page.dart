import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/project.dart';
import 'package:kernel_camp/screens/timetracker_journey/addtimecard/addtimecard_page.dart';
import 'package:kernel_camp/screens/timetracker_journey/timetracker/timetracker_bloc.dart';
import 'package:kernel_camp/screens/timetracker_journey/timetracker/widget/timetracker_filter_page.dart';
import 'package:kernel_camp/screens/timetracker_journey/timetracker/widget/timetracker_list.dart';
import 'package:kernel_camp/screens/timetracker_journey/timetracker/widget/timetracker_state_view.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';
import '../../../data/repository/timecard_repository.dart';
import 'bloc/timetracker_event.dart';
import 'bloc/timetracker_state.dart';

class TimeTrackerPage extends StatelessWidget {
  final Map<String, String> _filter = {};
  final Project selectedProject = Project();

  TimeTrackerPage({super.key}) {
    DateTime now = DateTime.now();
    DateTime startOfMonth = DateTime(now.year, now.month, 1);
    _filter["start_date"] = IntlUtil.convertDateToSting(startOfMonth) ?? "";
    _filter["end_date"] = IntlUtil.convertDateToSting(DateTime.now()) ?? "";
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TimetrackerBloc(
        timeCardRepository: GetIt.instance.get<TimeCardRepository>(),
      )..add(TimetrackerFetchEvent(filters: _filter)),
      child: ScaffoldBody(
        child: _TimeTrackerScaffold(_filter, selectedProject),
      ),
    );
  }
}

class _TimeTrackerScaffold extends StatelessWidget {
  final Map<String, String> filter;
  final Project selectedProject;

  const _TimeTrackerScaffold(this.filter, this.selectedProject);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text('timeTrackerJourney_timeTracker_title'.tr()),
        actions: [
          IconButton(
            onPressed: () async {
              final result = await _openFilterView(context);
              if (result != null) {
                final newFilter = result as Map<String, String>;
                filter.clear();
                filter.addAll(newFilter);
                if (!context.mounted) return;
                context.read<TimetrackerBloc>().add(TimetrackerFetchEvent(
                      filters: filter,
                    ));
              }
            },
            icon: SvgPicture.asset(
              Assets.icFilter,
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
      body: BlocConsumer<TimetrackerBloc, TimetrackerState>(
        listener: (context, state) {
          if (state is TimetrackerErrorState && state.isAuthError) {
            context.navigateAndReplace(AppRoute.login);
          }
        },
        builder: (context, state) {
          var bloc = context.read<TimetrackerBloc>();
          var timeCardDates = bloc.timeCards.keys.toList();
          if (state is TimetrackerResultState && timeCardDates.isNotEmpty) {
            return TimeTrackerList(
              filter: filter,
              selectedProject: selectedProject,
            );
          } else {
            return TimetrackerStateView(state: state, filter: filter);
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
            context.read<TimetrackerBloc>().add(TimetrackerFetchEvent(filters: filter));
          }
        },
        child: Icon(
          Icons.add,
          color: Theme.of(context).colorScheme.surface,
        ),
      ),
    );
  }

  Future _openFilterView(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          constraints: const BoxConstraints(maxHeight: 500),
          child: TimetrackerFilterPage(
            filter: Map<String, String>.from(filter),
          ),
        ),
      ),
    );
  }
}
