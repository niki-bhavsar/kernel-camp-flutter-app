import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/assets.dart';

class StateView extends StatelessWidget {
  final String? title;
  final String? message;
  final String? icon;
  final String? action;
  final VoidCallback? onAction;

  const StateView({
    this.title,
    this.message,
    this.icon,
    this.action,
    this.onAction,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: <Widget>[
          // Card(
          //   elevation: 0,
          //   shape: RoundedRectangleBorder(
          //     side: BorderSide(color: Colors.grey[200]!, width: 1),
          //     borderRadius: BorderRadius.circular(120),
          //   ),
          //   color: Theme.of(context).primaryColor.withOpacity(0.3),
          //   clipBehavior: Clip.hardEdge,
          //   child:
          // Container(
          //   // color: Colors.red,
          //         width: 144,
          //         height: 144,
          //         padding: const EdgeInsets.all(32.0),
          //         child:
          SvgPicture.asset(
            message!.contains("It seems you're not online") ? Assets.icNetwork : Assets.icFailure,
            width: 114,
            height: 114,
            // fit: BoxFit.fitWidth,
          ),

          // ),
          // ),
          const SizedBox(height: 16),

          if (title != null)
            Text(
              message!.contains("It seems you're not online")
                  ? 'common_networkError_title'.tr()
                  : 'stateView_message'.tr(),
              // title ?? "",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),

          if (title != null) const SizedBox(height: 8),

          if (message != null)
            Text(
              message ?? "",
              textAlign: TextAlign.center,
              style:
                  Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.normal),
            ),
          if (message != null) const SizedBox(height: 16),

          if (action != null)
            ElevatedButton(
              style: ButtonStyle(
                  padding: WidgetStateProperty.all(const EdgeInsets.all(12)),
                  backgroundColor:
                      WidgetStateProperty.all(Theme.of(context).colorScheme.primaryContainer)),
              onPressed: () {
                onAction?.call();
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  action ?? "",
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w600, color: Colors.black),
                ),
              ),
            ),

          // new Icon(icon, size: 96),
        ],
      ),
    );
  }
}
