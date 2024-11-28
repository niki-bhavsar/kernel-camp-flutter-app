import 'package:flutter/material.dart';
import 'package:kernel_camp/screens/reports/project_report/project_report_screen.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';
import 'package:kernel_camp/widget/space.dart';

import '../deepdive_report/deep_dive_report_screen.dart';
import '../developer_report/developer_report_page.dart';

class InsightsPage extends StatelessWidget {
  const InsightsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ScaffoldBody(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text('Kernel Insights'),
          centerTitle: false,
          forceMaterialTransparency: true,
          automaticallyImplyLeading: false,
        ),
        body: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'TODO: PlaceHolder for charts',
              ),
              const VerticalSpace(),
              FilledButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const DeveloperReportPage()),
                  );
                },
                child: Text(
                  'Developer Reports',
                ),
              ),
              const VerticalSpace(),
              FilledButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const DeepDiveReportScreen()),
                  );
                },
                child: Text(
                  'DeepDive Reports',
                ),
              ),
              const VerticalSpace(),
              FilledButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ProjectReportScreen()),
                  );
                },
                child: Text(
                  'Project Reports',
                ),
              ),
              const VerticalSpace(),
              FilledButton(
                onPressed: () {},
                child: Text(
                  'Burned Hour Reports',
                ),
              ),
              const VerticalSpace(),
            ],
          ),
        ),
      ),
    );
  }
}
