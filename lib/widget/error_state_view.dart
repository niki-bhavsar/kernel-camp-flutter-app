import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/widget/state_view.dart';

class ErrorStateView extends StatelessWidget {
  final ErrorCause? error;
  final String? message;
  final VoidCallback? onTryAgain;

  const ErrorStateView({
    required this.message,
    this.error,
    this.onTryAgain,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return StateView(
      icon: getIcon(),
      title: getTitle(),
      message: message,
      action: 'action_try_again'.tr(),
      onAction: onTryAgain,
    );
  }

  String getIcon() {
    switch (error) {
      case ErrorCause.networkError:
        return Assets.icNetwork;
      case ErrorCause.serverError:
      case ErrorCause.clientError:
        return Assets.icFailure;
      default:
        return Assets.icNoData;
    }
  }

  String getTitle() {
    switch (error) {
      case ErrorCause.networkError:
        return 'common_networkError_title'.tr();
      case ErrorCause.serverError:
        return 'Internal server error';
      case ErrorCause.clientError:
        return "You've sent a bad request";
      default:
        return 'Something went wrong';
    }
  }
}
