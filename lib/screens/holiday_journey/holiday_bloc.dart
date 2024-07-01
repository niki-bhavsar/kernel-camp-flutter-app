import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/repository/setting_repository.dart';
import '../../data/entity/holiday_list_entity.dart';
import '../../data/service/model/call_result.dart';
import 'bloc/holiday_event.dart';
import 'bloc/holiday_state.dart';

class HolidayBloc extends Bloc<HolidayEvent, HolidayState> {
  final SettingRepository settingRepository;

  HolidayBloc({required this.settingRepository})
      : super(HolidayInitialState()) {
    on<HolidayFetchEvent>(_handleHolidayFetchEvent);
  }

  _handleHolidayFetchEvent(
    HolidayFetchEvent event,
    Emitter<HolidayState> emit,
  ) async {
    emit(HolidayLoadingState());

    final filters = event.filters;
    if (filters.isEmpty) {
      filters["officeId"] = "2";
      filters["year"] = DateTime.now().year.toString();
    }

    final result = await settingRepository.getHolidays(
      filters["officeId"] ?? "",
      filters["year"] ?? "",
    );

    if (result is Failure<HolidayListEntity>) {
      final error = HolidayErrorState(
        error: result.cause,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<HolidayListEntity>) {
      final holidayList = result.data.holidayList.toList();
      DateTime todayDate = DateTime.now();
      holidayList.sort((a, b) => todayDate.compareTo(a.holidayDate));
      emit(HolidayResultState(holidays: holidayList));
    }
  }
}
