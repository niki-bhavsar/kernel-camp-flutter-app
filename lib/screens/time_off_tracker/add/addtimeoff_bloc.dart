import 'package:easy_localization/easy_localization.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/app/app_constant.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/data/entity/model/manager.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/screens/time_off_tracker/add/model/leave_type.dart';
import 'package:kernel_camp/util/intl_util.dart';

import '../../../data/entity/time_off_tracker_entity.dart';
import '../../../data/repository/timeoff_repository.dart';
import '../../../data/service/model/call_result.dart';
import 'bloc/addtimeoff_event.dart';
import 'bloc/addtimeoff_state.dart';

class AddTimeOffBloc extends Bloc<AddTimeOffEvent, AddTimeOffState> {
  final formKey = GlobalKey<FormState>();
  AutovalidateMode autoValidateMode = AutovalidateMode.disabled;
  TextEditingController startDatePickerController = TextEditingController();
  TextEditingController endDatePickerController = TextEditingController();
  TextEditingController descController = TextEditingController();
  Manager? selectedManager;
  LeaveType leaveType = LeaveType.fullDay;
  DateTime? startDate;
  DateTime? endDate;
  late Contact contact;

  bool isSickLeave = false;
  PlatformFile? file;

  final TimeOffRepository timeoffRepository;
  final ContactRepository contactRepository;

  AddTimeOffBloc({
    required this.timeoffRepository,
    required this.contactRepository,
  }) : super(AddTimeOffInitialState()) {
    on<AddTimeOffEntryEvent>(_handleAddTimeOffEntryEvent);
    contact = contactRepository.getContact();
  }

  _handleAddTimeOffEntryEvent(
    AddTimeOffEntryEvent event,
    Emitter<AddTimeOffState> emit,
  ) async {
    final isValidForm = formKey.currentState?.validate() ?? false;

    if (isValidForm) {
      if (startDate!.compareTo(endDate!) > 0) {
        emit(AddTimeOffErrorState(error: 'timeOffJourney_addTimeOffScreen_dateValidation'.tr()));
        return;
      }

      emit(AddTimeOffLoadingState());

      final result = await timeoffRepository.addTimeOff(
        contact.id ?? "",
        IntlUtil.convertDateToSting(startDate) ?? "",
        IntlUtil.convertDateToSting(endDate) ?? "",
        leaveType == LeaveType.fullDay ? AppConstant.fullDayHours : AppConstant.halfDayHours,
        leaveType == LeaveType.fullDay,
        selectedManager?.userId ?? "",
        descController.text,
        isSickLeave ? "SL" : "CL",
        file?.path,
      );
      if (result is Success<TimeOffTrackerEntity>) {
        autoValidateMode = AutovalidateMode.disabled;
        if (result.data.status == 0) {
          emit(AddTimeOffErrorState(error: result.data.message ?? "", isAuthError: false));
        } else {
          emit(AddTimeOffResultState());
        }
      } else if (result is Failure<TimeOffTrackerEntity>) {
        final error = AddTimeOffErrorState(
          error: result.message,
          isAuthError: result.isAuthError(),
        );
        emit(error);
      }
    } else {
      autoValidateMode = AutovalidateMode.always;
    }
  }
}
