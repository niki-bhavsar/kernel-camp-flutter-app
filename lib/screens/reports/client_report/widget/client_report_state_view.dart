import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/widget/error_state_view.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/state_view.dart';
import '../bloc/client_report_state.dart';
import '../client_report_bloc.dart';

class ClientReportStateView extends StatelessWidget {
  final ClientReportState state;

  const ClientReportStateView({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    var st = state;
    if (st is ClientReportLoadingState) {
      return const ProgressView(
        isLoading: true,
        child: SizedBox(),
      );
    } else if (st is ClientReportErrorState) {
      return ErrorStateView(
        error: st.error,
        message: st.message,
        onTryAgain: () {
          context.read<ClientReportBloc>().fetchReport();
        },
      );
    }

    return StateView(
      icon: Assets.icNoData,
      title: 'reportJourney_clientReport_title'.tr(),
      message: 'reportJourney_clientReport_noData'.tr(),
    );
  }
}
