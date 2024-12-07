import 'package:kernel_camp/data/service/model/call_result.dart';

import 'insights_report.dart';

sealed class InsightsState {}

class InsightsInitialState extends InsightsState {}

class InsightsLoadingState extends InsightsState {}

class InsightsResultState extends InsightsState {
  final List<InsightsReport> reports;

  InsightsResultState({
    required this.reports,
  });
}

class InsightsErrorState extends InsightsState {
  final String message;
  final ErrorCause? error;

  InsightsErrorState({
    required this.error,
    required this.message,
  });
}
