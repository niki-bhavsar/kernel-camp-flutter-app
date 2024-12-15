import 'dart:async';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/data/entity/model/manager.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/timeoff_repository.dart';
import 'package:kernel_camp/extension/build_context_extension.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/util/keyboard_util.dart';
import 'package:kernel_camp/util/text_util.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import '../../../theme/assets.dart';
import '../../../widget/progress.dart';
import 'addtimeoff_bloc.dart';
import 'bloc/addtimeoff_event.dart';
import 'bloc/addtimeoff_state.dart';
import 'widget/addtimeoff_form_view.dart';

class AddTimeOffPage extends StatefulWidget {
  final List<Manager>? managerArray;

  const AddTimeOffPage({super.key, required this.managerArray});

  @override
  State<AddTimeOffPage> createState() => _AddTimeOffPageState();
}

class _AddTimeOffPageState extends State<AddTimeOffPage> {
  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.addTimeOff.logScreenView();

    // UI Widgets
    return ScaffoldBody(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text('timeOffJourney_addTimeOffScreen_title'.tr()),
          centerTitle: false,
          forceMaterialTransparency: true,
        ),
        body: BlocProvider(
          create: (_) => AddTimeOffBloc(
            timeoffRepository: context.read<TimeOffRepository>(),
            contactRepository: context.read<ContactRepository>(),
          ),
          child: BlocConsumer<AddTimeOffBloc, AddTimeOffState>(
            listener: (context, state) {
              if (state is AddTimeOffErrorState && state.isAuthError) {
                context.navigateAndReplace(AppRoute.login);
              }
              if (state is AddTimeOffResultState) {
                context.showSnackBar('timeOffJourney_addTimeOffScreen_successMessage'.tr());
                Timer(const Duration(seconds: 1), () {
                  Navigator.of(context).pop();
                });
              }
              if (state is AddTimeOffErrorState && !state.isAuthError) {
                context.showSnackBar(state.error);
              }
            },
            builder: (context, state) {
              return ProgressView(
                isLoading: state is AddTimeOffLoadingState,
                child: _AddTimeOffView(widget.managerArray ?? []),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _AddTimeOffView extends StatefulWidget {
  final List<Manager> managerArray;

  const _AddTimeOffView(this.managerArray);

  @override
  State<_AddTimeOffView> createState() => _AddTimeOffViewState();
}

class _AddTimeOffViewState extends State<_AddTimeOffView> {
  @override
  Widget build(BuildContext context) {
    var bloc = context.read<AddTimeOffBloc>();
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Expanded(
          flex: 1,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: <Widget>[
              DropdownSearch<Contact>(
                key: UniqueKey(),
                enabled: context.read<SessionPref>().isAdmin(),
                compareFn: (item1, item2) => item1.id == item2.id,
                items: (f, cs) =>
                    context.read<ContactRepository>().getCacheVadodaraOfficeContacts(),
                itemAsString: (Contact contact) => contact.fullName(),
                decoratorProps: DropDownDecoratorProps(
                  decoration: InputDecoration(
                    labelText: 'timeTrackerJourney_addTimeCard_contactName'.tr(),
                  ),
                ),
                dropdownBuilder: (context, selectedItem) {
                  return Text(
                    TextUtil.unescape(selectedItem?.fullName() ?? ""),
                    maxLines: 1,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  );
                },
                popupProps: PopupProps.dialog(
                  showSearchBox: true,
                  showSelectedItems: true,
                  searchFieldProps: TextFieldProps(
                    decoration: InputDecoration(
                      hintText: 'timeTrackerJourney_addTimeCard_contactName'.tr(),
                      prefixIcon: const Icon(Icons.search),
                    ),
                    padding: const EdgeInsets.fromLTRB(16.0, 30.0, 16.0, 0.0),
                    style: const TextStyle(
                      fontSize: 16,
                      letterSpacing: 0,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                onChanged: (Contact? contact) async {
                  if (contact == null) return;
                  //TODO: This is hack to resolved DropdownSearch known issue
                  await Future.delayed(Duration(milliseconds: 500));
                  setState(() {
                    bloc.contact = contact;
                  });
                },
                selectedItem: bloc.contact,
              ),
              const SizedBox(height: 24),
              AddTimeOffFormView(managerArray: widget.managerArray),
              Row(
                children: <Widget>[
                  Text(
                    'timeOffJourney_addTimeOffScreen_sickLeave'.tr(),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const Spacer(),
                  Switch(
                    value: bloc.isSickLeave,
                    activeColor: Theme.of(context).colorScheme.primary,
                    onChanged: (bool value) {
                      setState(() {
                        bloc.isSickLeave = value;
                      });
                    },
                  )
                ],
              ),
              if (bloc.isSickLeave)
                Row(
                  children: <Widget>[
                    Text(
                      'timeOffJourney_addTimeOffScreen_attachment'.tr(),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const Spacer(),
                    IconButton(onPressed: () => _pickFiles(), icon: const Icon(Icons.add)),
                  ],
                ),
              if (bloc.file != null)
                Row(
                  children: <Widget>[
                    SvgPicture.asset(
                      Assets.icPdf,
                      width: 16,
                      height: 16,
                      colorFilter:
                          ColorFilter.mode(Theme.of(context).colorScheme.primary, BlendMode.dstIn),
                    ),
                    const SizedBox(width: 12),
                    Flexible(
                      child: Text(
                        bloc.file?.name ?? "",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w400,
                              color: Theme.of(context).colorScheme.shadow,
                            ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    IconButton(
                      onPressed: () {
                        setState(() {
                          bloc.file = null;
                        });
                      },
                      icon: SvgPicture.asset(
                        Assets.icDelete,
                        width: 16,
                        height: 16,
                        colorFilter: ColorFilter.mode(
                          Theme.of(context).colorScheme.primary,
                          BlendMode.dstIn,
                        ),
                      ),
                    ),
                  ],
                ),
              if (bloc.file != null)
                Divider(
                  height: 1,
                  color: Theme.of(context).colorScheme.shadow, //appCustomBlackColor,
                )
            ],
          ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: FilledButton(
            onPressed: () {
              KeyboardUtil.hideKeyboard(context);
              context.read<AddTimeOffBloc>().add(AddTimeOffEntryEvent());
            },
            child: Text('timeOffJourney_addTimeOffScreen_btnApplyLeave'.tr().toUpperCase()),
          ),
        ),
        const SizedBox(
          height: 40,
        ),
      ],
    );
  }

  void _pickFiles() async {
    final paths = await FilePicker.platform.pickFiles(
      compressionQuality: 90,
      type: FileType.any,
      allowMultiple: false,
      dialogTitle: "",
      initialDirectory: "",
    );

    final files = paths?.files;
    if (files != null && files.isEmpty) return;

    if (!mounted) return;
    setState(() {
      context.read<AddTimeOffBloc>().file = files?.first;
    });
  }
}
