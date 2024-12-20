import 'package:flutter/material.dart';
import 'package:kernel_camp/data/entity/model/workflow.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/widget/circle_profile_avatar.dart';
import 'package:timelines_plus/timelines_plus.dart';

class LeaveWorkflowCard extends StatelessWidget {
  final List<WorkFlow> workflows;

  const LeaveWorkflowCard({super.key, required this.workflows});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Workflow",
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 16),
            _buildWorkflow(context),
          ],
        ),
      ),
    );
  }

  Widget _buildWorkflow(BuildContext context) {
    List<Widget> widgets = [];
    TimelineNode node;
    final color = Theme.of(context).colorScheme.primary;
    for (var workflow in workflows) {
      if (workflow.details?.isEmpty == true) {
        node = TimelineNode(
          indicator: OutlinedDotIndicator(color: color),
          startConnector: DashedLineConnector(color: color),
          endConnector: DashedLineConnector(color: color),
        );
      } else {
        node = TimelineNode(
          indicator: DotIndicator(color: color),
          startConnector: SolidLineConnector(color: color),
          endConnector: SolidLineConnector(color: color),
        );
      }

      final timeline = TimelineTile(
        nodePosition: 0,
        contents: ListTile(
          leading: CircleProfileAvatar(
            imageUrl: workflow.userImage ?? "",
            size: 42,
          ),
          title: Text(
            workflow.userName ?? "",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          subtitle: Text(
            "${workflow.details?.isEmpty == true ? "Yet to take action" : workflow.details ?? ""}\n${IntlUtil.convertDateToStingLastAccessTime(workflow.createdOn) ?? ""}",
            style: Theme.of(context).textTheme.labelMedium,
          ),
        ),
        node: node,
      );
      widgets.add(timeline);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: widgets,
    );
  }
}
