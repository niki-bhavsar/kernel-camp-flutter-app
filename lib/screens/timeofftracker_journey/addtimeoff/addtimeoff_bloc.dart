
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/call_result.dart';
import 'package:kernel_camp/data/entity/model/manager.dart';
import '../../../data/entity/time_off_tracker_entity.dart';
import '../../../data/repository/timeoff_repository.dart';
import 'bloc/addtimeoff_event.dart';
import 'bloc/addtimeoff_state.dart';

class AddTimeOffBloc extends Bloc<AddTimeOffEvent, AddTimeOffState> {
  final formKey = GlobalKey<FormState>();
  AutovalidateMode autoValidateMode = AutovalidateMode.disabled;
  TextEditingController startDatePickerController = TextEditingController();
  TextEditingController endDatePickerController = TextEditingController();
  TextEditingController descController = TextEditingController();
  Manager? selectedManager;
  bool sickLeave = false;
  bool isFullDay = true;
  int hours = 0;
  DateTime startDate = DateTime.now();
  DateTime endDate = DateTime.now();
  var filePath = "";

  final TimeOffRepository timeoffRepository;

  AddTimeOffBloc({required this.timeoffRepository})
      : super(AddTimeOffInitialState()) {
    on<AddTimeOffEntryEvent>(_handleAddTimeOffEntryEvent);
  }

  _handleAddTimeOffEntryEvent(
    AddTimeOffEntryEvent event,
    Emitter<AddTimeOffState> emit,
  ) async {
    final isValidForm = formKey.currentState?.validate() ?? false;
    if (isValidForm) {

      emit(AddTimeOffLoadingState());

      final result = await timeoffRepository.addTimeOff(
          startDatePickerController.text,
          endDatePickerController.text,
          hours,
          isFullDay,
          int.parse(selectedManager?.userId ?? ""),
          descController.text,
          sickLeave ? "SL" : "CL",
        filePath
      );
      if (result is Success<TimeOffTrackerEntity>) {
        autoValidateMode = AutovalidateMode.disabled;

        emit(AddTimeOffResultState());
      } else if (result is Failure<TimeOffTrackerEntity>) {
        final error = AddTimeOffErrorState(
          error: result.cause,
          isAuthError: result.isAuthError(),
        );
        emit(error);
      }
    } else {
      autoValidateMode = AutovalidateMode.always;
    }
  }
}
