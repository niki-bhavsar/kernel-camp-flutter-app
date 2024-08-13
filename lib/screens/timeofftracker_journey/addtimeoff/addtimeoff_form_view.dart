import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/util/text_util.dart';

import '../../../data/entity/model/manager.dart';
import '../../../theme/colors.dart';
import '../../../util/intl_util.dart';
import 'addtimeoff_bloc.dart';

class AddTimeOffFormView extends StatefulWidget {
  final List<Manager>? managerArray;
  const AddTimeOffFormView({super.key, required this.managerArray});

  @override
  State<AddTimeOffFormView> createState() => _AddTimeOffFormViewState();
}

class _AddTimeOffFormViewState extends State<AddTimeOffFormView> {


  @override
  Widget build(BuildContext context) {
    var bloc = context.read<AddTimeOffBloc>();
    return Form(
      key: bloc.formKey,
      child: Column(
        children: [
          Row(
            children: <Widget>[
              Expanded(
                flex: 1,
                child: TextFormField(
                  controller: bloc.startDatePickerController,
                  decoration: const InputDecoration(
                    labelText: "From Date",
                  ),
                  onSaved: (String? value) {},
                  style: Theme.of(context).textTheme.titleMedium,
                  autovalidateMode: bloc.autoValidateMode,
                  validator: _startDateValidator,
                  onTap: () {
                    openDatePicker(context, true, bloc);
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 1,
                child: TextFormField(
                  controller:  bloc.endDatePickerController,
                  decoration: const InputDecoration(
                    labelText: "End Date",
                  ),
                  style: Theme.of(context).textTheme.titleMedium,
                  autovalidateMode: bloc.autoValidateMode,
                  validator: _endDateValidator,
                  onTap: () {
                    openDatePicker(context, false, bloc);
                  },
                ),
              )
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          TextFormField(
            controller:  bloc.descController,
            decoration: const InputDecoration(
              labelText: "Description",
            ),
            maxLines: 3,
            minLines: 2,
            style: Theme.of(context).textTheme.titleMedium,
            textInputAction: TextInputAction.done,
            autovalidateMode: bloc.autoValidateMode,
            validator: _descriptionValidator,
          ),
          const SizedBox(
            height: 20,
          ),
          DropdownSearch<Manager>(
            popupProps: const PopupProps.dialog(
                showSearchBox: true,
                showSelectedItems: false,
                searchFieldProps: TextFieldProps(
                  decoration: InputDecoration(
                      hintText: "Search TL/HOD",
                      prefixIcon: Icon(Icons.search)),
                    padding:  EdgeInsets.fromLTRB(16.0, 30.0, 16.0, 0.0),                       
                  style: TextStyle(
                    fontSize: 16,
                    letterSpacing: 0,
                    fontWeight: FontWeight.w600,
                  ),
                )
            ),

            items: widget.managerArray ?? [],
            validator: (value) {
              if(value == null){
                return "Please select TL/HOD";
              }
              return null;
            },
            autoValidateMode:  bloc.autoValidateMode,
            itemAsString: (Manager manager) => manager.userName ?? "",
            dropdownDecoratorProps: const DropDownDecoratorProps(
              baseStyle: TextStyle(
                fontSize: 16,
                letterSpacing: 0,
                fontWeight: FontWeight.w600,
              ),
              dropdownSearchDecoration: InputDecoration(
                labelText: "Select TL/HOD",
                labelStyle: TextStyle(
                  color: appCustomGreenColor,
                ),
              ),
            ),
            onChanged: (Manager? manager) async {
             bloc.selectedManager = manager;
            },
            selectedItem: null,
          ),
          const SizedBox(
            height: 20,
          ),
        ],
      ),
    );
  }

  void openDatePicker(BuildContext context, bool isStartDate,AddTimeOffBloc bloc ){
    showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      initialDate: DateTime.now(),
      lastDate: DateTime(DateTime.now().year + 2),
    ).then((pickedDate){
      if (pickedDate == null) {
        return;
      }
      if (isStartDate) {
        bloc.startDate = pickedDate;
        bloc.startDatePickerController.text =
            IntlUtil.convertDateToSting(pickedDate) ?? "";
      } else {
        bloc.endDate = pickedDate;
        bloc.endDatePickerController.text =
            IntlUtil.convertDateToSting(pickedDate) ?? "";
      }
    });
  }
  String? _startDateValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return "Please select from date";
    }
    return null;
  }
  String? _endDateValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return "Please select end date";
    }
    return null;
  }
  String? _descriptionValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return "Please enter task description";
    }
    return null;
  }


}
