import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/profile_repository.dart';
import 'package:kernel_camp/extension/build_context_extension.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import 'bloc/profile_edit_event.dart';
import 'bloc/profile_edit_state.dart';
import 'profile_edit_bloc.dart';
import 'widget/profile_image_edit.dart';

class ProfileEditPage extends StatelessWidget {
  const ProfileEditPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.editProfile.logScreenView();

    // UI Widgets
    return ScaffoldBody(
      child: BlocProvider(
        create: (_) => ProfileEditBloc(
          profileRepository: context.read<ProfileRepository>(),
          contactRepository: context.read<ContactRepository>(),
        )..add(ProfileEditSyncEvent()),
        child: BlocConsumer<ProfileEditBloc, ProfileEditState>(
          listener: (context, state) {
            if (state is ProfileEditSuccessState) {
              context.showSnackBar(state.message);
            }
          },
          builder: (context, state) {
            return ProgressView(
              isLoading: state is ProfileEditLoadingState,
              child: Scaffold(
                backgroundColor: Colors.transparent,
                appBar: AppBar(
                  title: Text('profileJourney_profileEditForm_title'.tr()),
                  centerTitle: false,
                  forceMaterialTransparency: true,
                ),
                body: Column(
                  children: [
                    Expanded(
                      child: _ProfileEditForm(
                        key: UniqueKey(),
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      child: FilledButton(
                        onPressed: () {
                          final event = ProfileEditSubmitEvent();
                          context.read<ProfileEditBloc>().add(event);
                        },
                        child: const Text("Update"),
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ProfileEditForm extends StatefulWidget {
  const _ProfileEditForm({super.key});

  @override
  State<_ProfileEditForm> createState() => _ProfileEditFormState();
}

class _ProfileEditFormState extends State<_ProfileEditForm> {
  @override
  Widget build(BuildContext context) {
    final bloc = context.read<ProfileEditBloc>();
    return Form(
      key: bloc.formKey,
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          const SizedBox(height: 16),
          const Center(
            child: ProfileImageEdit(),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'profileJourney_profileScreen_contactInfo'.tr(),
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: bloc.firstNameTextController,
                    decoration: InputDecoration(
                      labelText: 'profileJourney_profileEditForm_fNameInput_hint'.tr(),
                    ),
                    style: Theme.of(context).textTheme.titleSmall,
                    keyboardType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                    validator: firstNameValidator,
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(24),
                    ],
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: bloc.lastNameTextController,
                    decoration: InputDecoration(
                      labelText: 'profileJourney_profileEditForm_lNameInput_hint'.tr(),
                    ),
                    style: Theme.of(context).textTheme.titleSmall,
                    keyboardType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                    validator: lastNameValidator,
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(24),
                    ],
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: bloc.phoneTextController,
                    decoration: InputDecoration(
                      labelText: 'profileJourney_profileEditForm_phoneInput_hint'.tr(),
                    ),
                    style: Theme.of(context).textTheme.titleSmall,
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                    validator: phoneValidator,
                    inputFormatters: [
                      bloc.phoneMaskFormatter,
                    ],
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: bloc.addressTextController,
                    decoration: InputDecoration(
                      labelText: 'profileJourney_profileEditForm_addressInput_hint'.tr(),
                    ),
                    style: Theme.of(context).textTheme.titleSmall,
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(120),
                    ],
                    minLines: 3,
                    maxLines: 5,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'profileJourney_profileScreen_emergencyInfo'.tr(),
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: bloc.emergencyNameTextController,
                    decoration: InputDecoration(
                      labelText: 'profileJourney_profileEditForm_nameInput_hint'.tr(),
                    ),
                    style: Theme.of(context).textTheme.titleSmall,
                    keyboardType: TextInputType.streetAddress,
                    textInputAction: TextInputAction.next,
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(32),
                    ],
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: bloc.emergencyRelationTextController,
                    decoration: InputDecoration(
                      labelText: 'profileJourney_profileEditForm_relationInput_hint'.tr(),
                    ),
                    style: Theme.of(context).textTheme.titleSmall,
                    keyboardType: TextInputType.streetAddress,
                    textInputAction: TextInputAction.next,
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(32),
                    ],
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: bloc.emergencyPhoneTextController,
                    decoration: InputDecoration(
                      labelText: 'profileJourney_profileEditForm_phoneInput_hint'.tr(),
                    ),
                    style: Theme.of(context).textTheme.titleSmall,
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.next,
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(10),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static String? phoneValidator(String? arg) {
    if (arg == null || arg.isEmpty) {
      return 'profileJourney_profileEditForm_phoneInput_emptyError'.tr();
    }

    if (arg.length != 12) {
      return 'profileJourney_profileEditForm_phoneInput_invalidError'.tr();
    }
    return null;
  }

  static String? firstNameValidator(String? arg) {
    if (arg == null || arg.isEmpty) {
      return 'profileJourney_profileEditForm_fNameInput_emptyError'.tr();
    } else {
      return null;
    }
  }

  static String? lastNameValidator(String? arg) {
    if (arg == null || arg.isEmpty) {
      return 'profileJourney_profileEditForm_lNameInput_emptyError'.tr();
    } else {
      return null;
    }
  }
}
