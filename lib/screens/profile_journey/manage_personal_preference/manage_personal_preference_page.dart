import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../widget/scaffold_body.dart';

class ManagePersonalPreferencePage extends StatelessWidget {
  const ManagePersonalPreferencePage({super.key});

  @override
  Widget build(BuildContext context) {
    return _ManagePersonalPreferenceScaffold();
  }
}

class _ManagePersonalPreferenceScaffold extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ScaffoldBody(
        child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              forceMaterialTransparency: true,
              title: Text('profileJourney_manageProfileScreen_preferences'.tr()),
              centerTitle: false,
            ),
            body: Container()));
  }
}
