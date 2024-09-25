import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/holiday.dart';
import 'package:kernel_camp/data/repository/setting_repository.dart';
import 'package:kernel_camp/extension/buid_context_extension.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/theme/colors.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';
import 'package:kernel_camp/widget/state_view.dart';

import 'bloc/holiday_event.dart';
import 'bloc/holiday_state.dart';
import 'holiday_bloc.dart';
import 'holiday_filter_page.dart';

class HolidayPage extends StatelessWidget {
  final Map<String, String> _filter = {};

  HolidayPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HolidayBloc(
        settingRepository: GetIt.instance.get<SettingRepository>(),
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
          IconButton(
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
            icon: SvgPicture.asset(
              Assets.icFilter,
              width: 24,
              height: 24,
              colorFilter: ColorFilter.mode(Theme.of(context).colorScheme.primary, BlendMode.srcIn),
            ),
          ),
        ],
      ),
      body: BlocConsumer<HolidayBloc, HolidayState>(
        listener: (context, state) {
          if (state is HolidayErrorState && state.isAuthError) {
            context.navigateAndReplace(AppRoute.login);
          }
        },
        builder: (context, state) {
          if (state is HolidayResultState) {
            if (state.holidays.isEmpty) {
              return StateView(
                title: 'holidayJourney_holidayScreen_title'.tr(),
                message: 'holidayJourney_holidayScreen_noData'.tr(),
                action: 'action_try_again'.tr(),
                onAction: () {
                  context.read<HolidayBloc>().add(HolidayFetchEvent(filters: filter));
                },
              );
            } else {
              return _HolidayList(
                holidays: state.holidays,
                filter: filter,
              );
            }
          } else if (state is HolidayErrorState) {
            return StateView(
              title: 'stateView_message'.tr(),
              message: state.error,
              action: 'tryAgain_button_title'.tr(),
              onAction: () {
                context.read<HolidayBloc>().add(HolidayFetchEvent(filters: filter));
              },
            );
          }
          return ProgressView(
            isLoading: state is HolidayLoadingState,
            child: const SizedBox(),
          );
        },
      ),
    );
  }

  Future _modalBottomSheetMenu(BuildContext context) {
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
              child: SelectedFilter(filter: filter)),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 1),
            itemCount: holidays.length,
            itemBuilder: (BuildContext context, int index) {
              return _HolidayCard(holiday: holidays[index]);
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

class _HolidayCard extends StatelessWidget {
  final Holiday holiday;

  const _HolidayCard({required this.holiday});

  @override
  Widget build(BuildContext context) {
    Color dateColor;
    DateTime todayDate = DateTime.now();

    if (holiday.holidayDate.compareTo(todayDate) > 0) {
      dateColor = Theme.of(context).colorScheme.primaryContainer;
    } else {
      dateColor = appCustomPinkColor;
    }
    return Card(
      color: Theme.of(context).colorScheme.surface,
      elevation: 1.0,
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: ListTile(
        visualDensity: const VisualDensity(vertical: 3),
        // to expand
        title: Text(
          holiday.title ?? "",
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w400),
        ),
        subtitle: Text(
          IntlUtil.getWeekDay(holiday.holidayDate) ?? "", //"Monday",
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w300, color: Theme.of(context).colorScheme.inverseSurface),
        ),
        leading: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Theme.of(context).colorScheme.surface, width: 1),
            color: dateColor,
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            children: [
              Text(
                holiday.holidayDate.day.toString(),
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.w600, color: Colors.black),
              ),
              Text(
                IntlUtil.getMonth(holiday.holidayDate) ?? "", //"Jan"
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w300, color: Colors.black),
              )
            ],
          ),
        ),
        onTap: () {
          showAlert(context, holiday);
        },
      ),
    );
  }
}

void showAlert(BuildContext context, Holiday holiday) {
  final days = IntlUtil.daysBetween(DateTime.now(), holiday.holidayDate);
  if (days >= 1) {
    context.showSnackBar('$days day(s) until the ${holiday.title}');
  } else {
    context.showSnackBar('holidayJourney_holiday_enjoy_message'.tr());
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
        children: filter.entries.map((item) {
          String value = item.value;

          if (item.key == "officeId") {
            value = getLocationName(item.value);
          }

          return InputChip(
            label: Text(value),
            labelStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w400, color: Theme.of(context).colorScheme.primary),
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
        }).toList());
  }
}
