import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/theme/assets.dart';

class DashboardTimeOffRequestCard extends StatelessWidget {
  final int requestCount;

  const DashboardTimeOffRequestCard({super.key, required this.requestCount});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      clipBehavior: Clip.hardEdge,
      child: InkWell(
        onTap: () {
          context.navigateAndPush(AppRoute.timeOffRequest);
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: <Widget>[
              SvgPicture.asset(
                Assets.icOverview,
                height: 30,
                width: 30,
                colorFilter: ColorFilter.mode(
                  Theme.of(context).colorScheme.onSurface,
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(
                width: 8,
              ),
              Text(
                'dashboardJourney_homeScreen_TimeOffRequest_title'.tr(),
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
              ),
              Spacer(),
              Text(
                requestCount.toString(),
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
