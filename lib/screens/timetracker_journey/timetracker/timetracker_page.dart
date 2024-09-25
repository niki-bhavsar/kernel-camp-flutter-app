import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/project.dart';
import 'package:kernel_camp/data/entity/model/time_card.dart';
import 'package:kernel_camp/screens/timetracker_journey/addtimecard/addtimecard_page.dart';
import 'package:kernel_camp/screens/timetracker_journey/timetracker/timetracker_bloc.dart';
import 'package:kernel_camp/screens/timetracker_journey/timetracker/widget/timetracker_filter_page.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/util/text_util.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';
import 'package:kernel_camp/widget/state_view.dart';
import 'package:sticky_headers/sticky_headers.dart';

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
          if (state is TimetrackerResultState) {
            var bloc = context.read<TimetrackerBloc>();
            var timeCardDates = bloc.timeCards.keys.toList();
            if (timeCardDates.isEmpty) {
              return StateView(
                title: 'timeTrackerJourney_timeTracker_title'.tr(),
                message: 'timeTrackerJourney_timeTracker_noData'.tr(),
                action: 'action_try_again'.tr(),
                onAction: () {
                  context.read<TimetrackerBloc>().add(TimetrackerFetchEvent(filters: filter));
                },
              );
            } else {
              return _TimeTrackerList(
                filter: filter,
                selectedProject: selectedProject,
              );
            }
          } else if (state is TimetrackerErrorState) {
            return StateView(
              title: 'stateView_message'.tr(),
              message: state.error,
              action: 'tryAgain_button_title'.tr(),
              onAction: () {
                context.read<TimetrackerBloc>().add(TimetrackerFetchEvent(filters: filter));
              },
            );
          }
          return ProgressView(
            isLoading: state is TimetrackerLoadingState,
            child: const SizedBox(),
          );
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

class _TimeTrackerList extends StatelessWidget {
  final Map<String, String> filter;
  final Project selectedProject;

  const _TimeTrackerList({required this.filter, required this.selectedProject});

  @override
  Widget build(BuildContext context) {
    var bloc = context.read<TimetrackerBloc>();
    var timeCardDates = bloc.timeCards.keys.toList();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.only(left: 20),
          child: SelectedFilter(filter: filter),
        ),
        Expanded(
          child: ListView.builder(
              itemCount: timeCardDates.length,
              shrinkWrap: true,
              padding: const EdgeInsets.only(bottom: 72),
              itemBuilder: (BuildContext context, int index) {
                final date = timeCardDates[index];
                final timeCards = bloc.timeCards[date] ?? [];
                double total = 0;
                for (var timecard in timeCards) {
                  total += timecard.taskHours;
                }
                return StickyHeader(
                  header: Container(
                      padding: const EdgeInsets.all(16.0),
                      alignment: Alignment.centerLeft,
                      child: Row(
                        children: <Widget>[
                          Text(
                            date,
                            textAlign: TextAlign.left,
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                                ),
                          ),
                          const Spacer(),
                          Text(
                            total.toString(),
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                                ),
                          ),
                        ],
                      )),
                  content: ListView.builder(
                    shrinkWrap: true,
                    physics: const ClampingScrollPhysics(),
                    itemCount: timeCards.length,
                    itemBuilder: (BuildContext context, int index) {
                      return _TimeTrackerCard(
                        timeCard: timeCards[index],
                      );
                    },
                  ),
                );
              }),
        )
      ],
    );
  }
}

class _TimeTrackerCard extends StatelessWidget {
  final TimeCard timeCard;

  const _TimeTrackerCard({required this.timeCard});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 0,
      child: ListTile(
        tileColor: Theme.of(context).colorScheme.onInverseSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          TextUtil.unescape(timeCard.prjName ?? ""),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w500,
              ),
        ),
        subtitle: Text(
          TextUtil.unescape(timeCard.taskTitle ?? ""),
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w400,
                color: Theme.of(context).colorScheme.inverseSurface,
              ),
        ),
        leading: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Theme.of(context).colorScheme.surface, width: 1),
            color: Theme.of(context).colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              Text(
                "${timeCard.taskHours.toString()}\nhours",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.inverseSurface,
                    ),
              ),
            ],
          ),
        ),
        onTap: () {
          /*if (timeCard.projectId != "330" && timeCard.clientId != "321") {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AddTimeCardPage(timeCard: timeCard),
              ),
            );
          }*/
        },
      ),
    );
  }
}

class SelectedFilter extends StatelessWidget {
  final Map<String, String> filter;

  const SelectedFilter({
    required this.filter,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    String projectName = filter["project_name"] ?? "";
    filter.remove("project_name");
    return Wrap(
        alignment: WrapAlignment.start,
        spacing: 10,
        children: filter.entries.map((item) {
          String value = item.value;
          if (item.key == "project_id") {
            value = projectName;
          }
          return InputChip(
            label: Text(TextUtil.unescape(value)),
            labelStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w400, color: Theme.of(context).colorScheme.primary),
            deleteIcon: SvgPicture.asset(
              Assets.icDelete,
              width: 16,
              height: 16,
            ),
            onDeleted: () {
              filter.remove(item.key);
              context.read<TimetrackerBloc>().add(TimetrackerFetchEvent(filters: filter));
            },
          );
        }).toList());
  }
}
