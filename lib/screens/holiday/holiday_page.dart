import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/holiday.dart';
import 'package:kernel_camp/data/repository/dashboard_repository.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/widget/app_icon_button.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import 'bloc/holiday_event.dart';
import 'bloc/holiday_state.dart';
import 'holiday_bloc.dart';
import 'widget/holiday_card.dart';
import 'widget/holiday_filter_page.dart';
import 'widget/holiday_state_view.dart';

class HolidayPage extends StatelessWidget {
  final Map<String, String> _filter = {};

  HolidayPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.holidays.logScreenView();

    // UI Widgets
    return BlocProvider(
      create: (_) => HolidayBloc(
        dashboardRepository: context.read<DashboardRepository>(),
      )..add(HolidayFetchEvent(filters: _filter)),
      child: ScaffoldBody(
        child: _HolidayScaffold(_filter),
      ),
    );
  }
}

class _HolidayScaffold extends StatelessWidget {
  final Map<String, String> filter;

  const _HolidayScaffold(this.filter);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text('holidayJourney_holidayScreen_title'.tr()),
        centerTitle: false,
        actions: [
          AppIconButton(
            onPressed: () async {
              final result = await _modalBottomSheetMenu(context);
              if (result != null) {
                final newFilter = result as Map<String, String>;
                filter.clear();
                filter.addAll(newFilter);

                if (!context.mounted) return;
                context.read<HolidayBloc>().add(HolidayFetchEvent(filters: filter));
              }
            },
            icon: Icons.tune_rounded,
          ),
          SizedBox(width: 16),
        ],
      ),
      body: BlocConsumer<HolidayBloc, HolidayState>(
        listener: (context, state) {
          if (state is HolidayErrorState && state.error?.isAuthError() == true) {
            context.navigateAndReplace(AppRoute.login);
          }
        },
        builder: (context, state) {
          if (state is HolidayResultState && state.holidays.isNotEmpty) {
            return _HolidayList(
              holidays: state.holidays,
              filter: filter,
            );
          } else {
            return HolidayStateView(
              state: state,
              filter: filter,
            );
          }
        },
      ),
    );
  }

  Future _modalBottomSheetMenu(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.holidayFilter.logScreenView();

    // UI Widgets
    return showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return HolidayFilterPage(filter: Map<String, String>.from(filter));
      },
    );
  }
}

class _HolidayList extends StatelessWidget {
  final List<Holiday> holidays;
  final Map<String, String> filter;

  const _HolidayList({required this.holidays, required this.filter});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (filter.isNotEmpty)
          Container(
            alignment: Alignment.topLeft,
            padding: const EdgeInsets.only(left: 20),
            child: SelectedFilter(filter: filter),
          ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 1),
            itemCount: holidays.length,
            itemBuilder: (BuildContext context, int index) {
              return HolidayCard(holiday: holidays[index]);
            },
            separatorBuilder: (context, index) {
              return const SizedBox(height: 1);
            },
          ),
        )
      ],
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
    return Wrap(
      alignment: WrapAlignment.start,
      spacing: 10,
      children: filter.entries.map(
        (item) {
          String value = item.value;
          if (item.key == "officeId") {
            value = getLocationName(item.value);
          }
          return InputChip(
            label: Text(value),
            labelStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w400,
                  color: Theme.of(context).colorScheme.primary,
                ),
            deleteIcon: SvgPicture.asset(
              Assets.icDelete,
              width: 16,
              height: 16,
            ),
            onDeleted: () {
              filter.remove(item.key);
              context.read<HolidayBloc>().add(HolidayFetchEvent(filters: filter));
            },
          );
        },
      ).toList(),
    );
  }
}
