import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/time_off_request_list_entity.dart';
import 'package:kernel_camp/data/repository/timeoff_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/screens/time_off_request/filter/model/time_off_request_filter.dart';
import 'package:kernel_camp/util/intl_util.dart';

import 'bloc/timeoffrequest_event.dart';
import 'bloc/timeoffrequest_state.dart';

class TimeOffRequestBloc extends Bloc<TimeOffRequestEvent, TimeOffRequestState> {
  final TimeOffRepository timeOffRepository;
  late TimeOffRequestFilter filter;

  TimeOffRequestBloc({required this.timeOffRepository}) : super(TimeOffRequestInitialState()) {
    on<TimeOffRequestFetchEvent>(_handleTimeOffRequestFetchEvent);
    final now = DateTime.now();
    filter = TimeOffRequestFilter(
      startDate: now,
      endDate: now,
      statusList: [],
    );
    filter.reset();
  }

  _handleTimeOffRequestFetchEvent(
    TimeOffRequestFetchEvent event,
    Emitter<TimeOffRequestState> emit,
  ) async {
    emit(TimeOffRequestLoadingState());

    final result = await timeOffRepository.getTimeOffRequestList(
      startDate: IntlUtil.convertDateToSting(filter.startDate) ?? "",
      endDate: IntlUtil.convertDateToSting(filter.endDate) ?? "",
      statusList: filter.statusList,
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
    add(TimeOffRequestFetchEvent());
  }
}
