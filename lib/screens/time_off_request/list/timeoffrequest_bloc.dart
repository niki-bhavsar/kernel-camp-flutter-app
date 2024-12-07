import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/time_off_request_list_entity.dart';
import 'package:kernel_camp/data/repository/timeoff_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

import 'bloc/timeoffrequest_event.dart';
import 'bloc/timeoffrequest_state.dart';

class TimeOffRequestBloc extends Bloc<TimeOffRequestEvent, TimeOffRequestState> {
  final TimeOffRepository timeOffRepository;

  TimeOffRequestBloc({required this.timeOffRepository}) : super(TimeOffRequestInitialState()) {
    on<TimeOffRequestFetchEvent>(_handleTimeOffRequestFetchEvent);
  }

  _handleTimeOffRequestFetchEvent(
    TimeOffRequestFetchEvent event,
    Emitter<TimeOffRequestState> emit,
  ) async {
    emit(TimeOffRequestLoadingState());

    final result = await timeOffRepository.getTimeOffRequestList();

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
}
