import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/screens/common/image_picker_option/image_picker_option_dialog.dart';
import 'package:kernel_camp/screens/common/image_picker_option/image_picker_permission.dart';
import 'package:kernel_camp/screens/profile_journey/profile_edit/bloc/profile_edit_event.dart';
import 'package:kernel_camp/screens/profile_journey/profile_edit/bloc/profile_edit_state.dart';
import 'package:kernel_camp/screens/profile_journey/profile_edit/profile_edit_bloc.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/widget/image_view.dart';

class ProfileImageEdit extends StatelessWidget {
  const ProfileImageEdit({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: const AlignmentDirectional(1.0, 0.86),
      children: <Widget>[
        Card(
          elevation: 2,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            side: BorderSide(
              width: 3,
              color: Colors.grey[400]!,
            ),
            borderRadius: BorderRadius.circular(121 / 2),
          ),
          child: SizedBox(
            width: 121,
            height: 121,
            child: BlocBuilder<ProfileEditBloc, ProfileEditState>(
              builder: (context, state) {
                final bloc = context.read<ProfileEditBloc>();
                return ImageView(
                  defaultImage: Assets.icPerson,
                  isLocal: bloc.profileImagePath != null,
                  imageUrl: bloc.profileImagePath ?? bloc.profileImageUrl,
                );
              },
            ),
          ),
        ),
        Card(
          elevation: 4.0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Theme.of(context).primaryColor),
          ),
          color: Theme.of(context).colorScheme.onPrimary,
          child: SizedBox(
            width: 32,
            height: 32,
            child: IconButton(
              iconSize: 18,
              icon: const Icon(
                Icons.edit_outlined,
                semanticLabel: "Edit Profile Image",
              ),
              color: Theme.of(context).colorScheme.primary,
              onPressed: () async {
                _getImage(context);
              },
            ),
          ),
        ),
      ],
    );
  }

  Future _getImage(BuildContext context) async {
    final result = await ImagePickerOptionDialog.showImagePicker(context);
    if (result == null || !context.mounted) return;

    final filePath = await getImage(context, result);
    if (filePath != null && context.mounted) {
      final bloc = context.read<ProfileEditBloc>();
      bloc.profileImagePath = filePath;
      bloc.add(ProfileEditImageUploadEvent(filePath: filePath));
    }
  }
}
