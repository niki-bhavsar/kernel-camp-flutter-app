import 'dart:async';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/manager.dart';
import 'package:kernel_camp/data/repository/timeoff_repository.dart';
import 'package:kernel_camp/screens/addtimeoff_journey/addtimeoff_bloc.dart';
import 'package:kernel_camp/screens/addtimeoff_journey/bloc/addtimeoff_event.dart';
import 'package:kernel_camp/theme/colors.dart';
import 'package:kernel_camp/util/keyboard_util.dart';
import 'package:logging/logging.dart';
import '../../theme/assets.dart';
import '../../widget/progress.dart';
import 'addtimeoff_form_view.dart';
import 'bloc/addtimeoff_state.dart';

class AddTimeOffPage extends StatefulWidget {
  final List<Manager>? managerArray;
  const AddTimeOffPage({super.key, required this.managerArray});

  @override
  State<AddTimeOffPage> createState() => _AddTimeOffPageState();
}

class _AddTimeOffPageState extends State<AddTimeOffPage> {
  @override
  Widget build(BuildContext context) {
    return _AddTimeOffScaffold(widget.managerArray);
  }
}

class _AddTimeOffScaffold extends StatelessWidget {
  final List<Manager>? managerArray;
  const _AddTimeOffScaffold(this.managerArray);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Apply Time Off'),
        centerTitle: false,
      ),
      body:BlocProvider(
        create: (_) => AddTimeOffBloc(
          timeoffRepository: GetIt.instance.get<TimeOffRepository>(),
        ),
        child: BlocConsumer<AddTimeOffBloc, AddTimeOffState>(
        listener: (context, state) {
          if (state is AddTimeOffErrorState && state.isAuthError) {
            context.navigateAndReplace(AppRoute.login);
          }
          if (state is AddTimeOffResultState ) {
            showAlert(context, "Timeoff successfully applied");
            Timer(const Duration(seconds: 1), () {
              Navigator.of(context).pop();
            });

          }
        },
        builder: (context, state) {
          return ProgressView(
            isLoading: state is AddTimeOffLoadingState,
            child: _AddTimeOffView(managerArray)
          );
        },
      ),
      )
    );
  }
  void showAlert(BuildContext context, String message) {
    SnackBar snackBar =  SnackBar(
      content: Text(message),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
enum LeaveType {fullDay, halfDay }

class _AddTimeOffView extends StatefulWidget {
  final List<Manager>? managerArray;
  const _AddTimeOffView(this.managerArray);

  @override
  State<_AddTimeOffView> createState() => _AddTimeOffViewState();
}

class _AddTimeOffViewState extends State<_AddTimeOffView> {
  LeaveType? _leaveType = LeaveType.fullDay;
  bool _sickLeave = false;
  bool _fileSelected = false;

  List<PlatformFile>? _paths;
  String? _extension;
  final bool _lockParentWindow = false;


  @override
  Widget build(BuildContext context) {
    var bloc = context.read<AddTimeOffBloc>();
    bloc.hours = 8;
    return Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            flex: 1,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: <Widget>[
               Text(
                 "Leave Type",
                 style: Theme.of(context)
                     .textTheme
                     .titleMedium
                     ?.copyWith(fontWeight: FontWeight.w600, color: appCustomDarkGray),
               ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      flex: 1,
                      child: Row(
                        children: <Widget>[
                          Radio<LeaveType>(
                              value: LeaveType.fullDay,
                              groupValue: _leaveType,
                              onChanged: (LeaveType? value) {
                                setState(() {
                                  _leaveType = value;
                                  bloc.isFullDay = true;
                                  bloc.hours = 8;
                                });
                              }
                          ),
                          const Expanded(
                            child: Text(
                                "Full Day"
                            ),
                          )
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Row(
                        children: <Widget>[
                          Radio<LeaveType>(
                              value: LeaveType.halfDay,
                              groupValue: _leaveType,
                              onChanged: (LeaveType? value) {
                                setState(() {
                                  _leaveType = value;
                                  bloc.isFullDay = false;
                                  bloc.hours = 4;
                                });
                              }
                          ),
                          const Expanded(
                              child: Text(
                                  "Half Day"
                              )
                          )
                        ],
                      ),
                    ),
                  ],
                ),
                AddTimeOffFormView(managerArray: widget.managerArray),
                Row(
                    children: <Widget>[
                      Text(
                        "Sick Leave",
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.w500, color: appCustomDarkGray),
                      ),
                      const Spacer(),
                        Switch(
                          value: _sickLeave,
                          activeColor: appCustomGreenColor,
                          onChanged: (bool value) {
                            setState(() {
                              _sickLeave = value;
                              bloc.sickLeave = value;
                            });
                          },
                      )
                    ],
                  ),
                if(_sickLeave)
                Row(
                  children: <Widget>[
                    Text(
                      "Attachment",
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w400, color: appCustomDarkGray),
                    ),
                    const Spacer(),
                    IconButton(
                    onPressed: () => _pickFiles(),
                      icon:const Icon(Icons.add)
                    ),
                  ],
                ),
                if(_fileSelected)
                Row(
                  children: <Widget>[
                    SvgPicture.asset(
                      Assets.icPdf,
                      width: 16,
                      height: 16,
                      colorFilter: const ColorFilter.mode(appCustomGreenColor,BlendMode.dstIn),
                    ),
                    const SizedBox(width: 10),
                    Text(
                     _paths?.single.name ?? "",
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w400, color: appCustomBlackColor),
                    ),
                    const Spacer(),
                    IconButton(
                        onPressed: () {

                        },
                        icon:SvgPicture.asset(
                          Assets.icDelete,
                          width: 16,
                          height: 16,
                          colorFilter: const ColorFilter.mode(appCustomGreenColor,BlendMode.dstIn),
                        )
                    ),
                  ],
                ),
                if(_fileSelected)
                const Divider(
                  height: 1,
                  color: appCustomBlackColor,
                )
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: FilledButton(
              onPressed: () {
                if (bloc.startDate.compareTo(bloc.endDate) > 0) {
                  SnackBar snackBar = const SnackBar(
                    content: Text('End date cannot be before the start date.'),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                  return;
                }
                KeyboardUtil.hideKeyboard(context);
                bloc.filePath = _paths?.single.path ?? "";
                context.read<AddTimeOffBloc>().add(AddTimeOffEntryEvent());
              },
              child: const Text("APPLY FOR LEAVE"),
            ),
          ),
          const SizedBox(
            height: 40,
          ),
        ],
    );
  }
  void _pickFiles() async {
    _resetState();

      _paths = (await FilePicker.platform.pickFiles(
        compressionQuality: 30,
        type: FileType.any,
        allowMultiple: false,
        onFileLoading: (FilePickerStatus status) => Logger(status as String),
        allowedExtensions: (_extension?.isNotEmpty ?? false)
            ? _extension?.replaceAll(' ', '').split(',')
            : null,
        dialogTitle: "",
        initialDirectory: "",
        lockParentWindow: _lockParentWindow,
      ))
          ?.files;
      if(_paths != null){
        _fileSelected = true;
      }

    if (!mounted) return;
    setState(() {
      _paths != null ? _paths!.map((e) => e.name).toString() : '...';
    });
  }

  void _resetState() {
    if (!mounted) {
      return;
    }
    setState(() {
      _paths = null;
    });
  }

}
