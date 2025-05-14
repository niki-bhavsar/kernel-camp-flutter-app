import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/employee_of_the_month.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/util/url_launcher_util.dart';
import 'package:kernel_camp/widget/app_icon_button.dart';
import 'package:kernel_camp/widget/circle_profile_avatar.dart';

class EmployeeOfTheMonthCard extends StatelessWidget {
  final EmployeeOfTheMonth employeeOfTheMonth;

  const EmployeeOfTheMonthCard({super.key, required this.employeeOfTheMonth});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () {
                      context.navigateAndPush2(
                        AppRoute.profile,
                        employeeOfTheMonth.employeeId.toString(),
                      );
                    },
                    child: Row(
                      children: [
                        CircleProfileAvatar(
                          size: 42,
                          imageUrl: employeeOfTheMonth.icon,
                          placeholderAsset: Assets.icGeneral,
                        ),
                        SizedBox(
                          width: 8,
                        ),
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                employeeOfTheMonth.employeeName ?? "",
                                style: Theme.of(context).textTheme.titleSmall,
                              ),
                              Row(
                                children: [
                                  Text(
                                    "${employeeOfTheMonth.userRole ?? ""}\t",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(fontWeight: FontWeight.w500),
                                  ),
                                  Text(
                                    "|\t${employeeOfTheMonth.department ?? ""}",
                                    style: Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        if (employeeOfTheMonth.certificateLink != null)
                          AppIconButton(
                            onPressed: () async {
                              downloadCertificate(
                                context,
                                employeeOfTheMonth.certificateLink!,
                              );
                            },
                            icon: Icons.workspace_premium,
                          ),
                      ],
                    ),
                  ),
                  SizedBox(height: 8),
                  HtmlWidget(employeeOfTheMonth.message ?? ""),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void downloadCertificate(BuildContext context, String link) async {
    UrlLauncherUtil.openUrl(link);
  }
}
