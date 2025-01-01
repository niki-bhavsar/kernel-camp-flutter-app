import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/time_off_request_list_entity.dart';
import 'package:kernel_camp/data/repository/timeoff_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/screens/time_off_request/filter/model/time_off_request_filter.dart';
import 'package:kernel_camp/util/intl_util.dart';

import 'bloc/timeoffrequest_state.dart';

class TimeOffRequestBloc extends Cubit<TimeOffRequestState> {
  final TimeOffRepository timeOffRepository;
  late TimeOffRequestFilter filter;

  TimeOffRequestBloc({required this.timeOffRepository}) : super(TimeOffRequestInitialState()) {
    final now = DateTime.now();
    filter = TimeOffRequestFilter(
      startDate: now,
      endDate: now,
      statusList: [],
    );
    filter.reset();
  }

  fetchTimeOffRequests() async {
    emit(TimeOffRequestLoadingState());

    final result = await timeOffRepository.getTimeOffRequestList(
      startDate: IntlUtil.convertDateToSting(filter.startDate) ?? "",
      endDate: IntlUtil.convertDateToSting(filter.endDate) ?? "",
      statusList: filter.statusList,
      employeeId: filter.contact?.id,
    );

    if (result is Failure<TimeOffRequestListEntity>) {
      final error = TimeOffRequestErrorState(
        error: result.message,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<TimeOffRequestListEntity>) {
      final timeOffRequestList = result.data.timeOffRequestList;
      emit(TimeOffRequestResultState(timeOffRequests: timeOffRequestList));
    }
  }

  void setFilter(TimeOffRequestFilter filter) {
    this.filter = filter;
    fetchTimeOffRequests();
  }
}
