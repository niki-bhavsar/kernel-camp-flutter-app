import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/base_entity.dart';
import 'package:kernel_camp/data/entity/model/manager.dart';
import 'package:kernel_camp/data/entity/model/time_off_request.dart';
import 'package:kernel_camp/data/repository/timeoff_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

import 'state/time_off_request_details_state.dart';

class TimeOffRequestDetailsCubit extends Cubit<TimeOffRequestDetailsState> {
  final TimeOffRepository timeOffRepository;
  final TimeOffRequest timeOffRequest;
  final List<Manager> managers = [];
  Manager? nextApprover;
  TextEditingController detailsTextController = TextEditingController();

  TimeOffRequestDetailsCubit({
    required this.timeOffRequest,
    required this.timeOffRepository,
  }) : super(TimeOffRequestDetailsInitialState());

  fetchManager() async {
    emit(TimeOffRequestDetailsLoadingState());

    final result = await timeOffRepository.getManager(timeOffRequest.requestedBy ?? "");
    if (result is Failure<ManagerEntity>) {
      final error = TimeOffRequestDetailsErrorState(
        error: result.message,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<ManagerEntity>) {
      managers.clear();
      managers.addAll(result.data.values);
      emit(TimeOffRequestDetailsInitialState());
    }
  }

  takeAction({required bool isApproved}) async {
    emit(TimeOffRequestDetailsLoadingState());

    final action = isApproved ? "Approved" : "Denied";
    String comment = detailsTextController.text;
    if (comment.isEmpty) {
      comment = action;
    }

    await Future.delayed(Duration(seconds: 2));

    final result = await timeOffRepository.approveDenyTimeOffRequest(
      tlHodId: nextApprover?.userId,
      requestAction: action,
      requestId: timeOffRequest.timeoffId ?? "",
      details: comment,
      requestedUserId: timeOffRequest.requestedBy ?? "",
    );
    if (result is Failure<BaseEntity>) {
      final error = TimeOffRequestDetailsErrorState(
        error: result.message,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<BaseEntity>) {
      emit(TimeOffRequestDetailsResultState(isApproved: isApproved));
    }
  }

  void setNextApprover(Manager? manager) {
    emit(TimeOffRequestDetailsLoadingState());
    nextApprover = manager;
    emit(TimeOffRequestDetailsInitialState());
  }
}
