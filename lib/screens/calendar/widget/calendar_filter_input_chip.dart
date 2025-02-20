import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import '../../../theme/assets.dart';
import '../../../util/text_util.dart';
import '../calendar_bloc.dart';

class CalendarFilterInputChip extends StatelessWidget {
  const CalendarFilterInputChip({super.key});

  @override
  Widget build(BuildContext context) {
    List<Widget> filterWidgets = [];
    final bloc = context.read<CalendarBloc>();
    final filter = bloc.appliedFilter;

    if (filter["isAnniversary"] != null && filter["isAnniversary"] != false) {
      filterWidgets.add(_inputChip(
        context,
        value: "Anniversary",
        onDelete: () {
          filter.remove("isAnniversary");
          bloc.setFilter(filter);
        },
      ));
    }
    if (filter["isBirthday"] != null && filter["isBirthday"] != false) {
      filterWidgets.add(_inputChip(
        context,
        value: "Birthday",
        onDelete: () {
          filter.remove("isBirthday");
          bloc.setFilter(filter);
        },
      ));
    }
    if (filter["isHoliday"] != null && filter["isHoliday"] != false) {
      filterWidgets.add(_inputChip(
        context,
        value: "Holiday",
        onDelete: () {
          filter.remove("isHoliday");
          bloc.setFilter(filter);
        },
      ));
    }
    if (filter["isLeave"] != null && filter["isLeave"] != false) {
      filterWidgets.add(_inputChip(
        context,
        value: "Leave",
        onDelete: () {
          filter.remove("isLeave");
          bloc.setFilter(filter);
        },
      ));
    }
    return Wrap(
      alignment: WrapAlignment.start,
      spacing: 10,
      children: filterWidgets,
    );
  }

  InputChip _inputChip(
    BuildContext context, {
    required String value,
    required VoidCallback? onDelete,
  }) {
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
      onDeleted: onDelete,
    );
  }
}
