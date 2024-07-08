import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';



class SearchTextField extends StatefulWidget {
  final ValueChanged<String> onChanged;

  const SearchTextField({super.key, required this.onChanged});

  @override
  SearchTextFieldState createState() => SearchTextFieldState();
}

class SearchTextFieldState extends State<SearchTextField> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    _controller.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    widget.onChanged(_controller.text);
  }
   @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  const EdgeInsets.symmetric(horizontal: 20),
      child: TextField(
        controller: _controller,
        decoration:  InputDecoration(
          prefixIcon: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Icon(Icons.search_rounded),
          ),
          suffixIcon:  IconButton(
            icon: const Icon(Icons.cancel_outlined),
            onPressed: () {
              _controller.clear();
            },
          ),
          labelText: 'Search Emplyee'.tr(),
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey,width: 2.0),
            borderRadius: BorderRadius.all(Radius.circular(8.0)),
            ),
          border: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey,width: 2.0),
            borderRadius: BorderRadius.all(Radius.circular(8.0)),
          ),
         
        ),
      ),
    );
  }
}


/*class SearchTextField extends statefu {
  final ValueChanged<String> onChanged;
  const SearchTextField({super.key , required this.onChanged});
  
  @override
  Widget build(BuildContext context) {
    //final searchCubit = context.read<SearchCubit>();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextFormField(
        decoration: InputDecoration(
          prefixIcon: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Icon(Icons.search_rounded),
          ),
          suffixIcon: IconButton(
            icon: const Icon(Icons.cancel_outlined),
            onPressed: () {
              
            },
          ),
          labelText: 'Search Emplyee'.tr(),
        ),
        // controller: searchCubit.searchTextController,
        onFieldSubmitted: (String? value) {
          // context.read<SearchCubit>().searchVideos();
        },
        onChanged: (value) {
            Widget.on
        },
        style: Theme.of(context).textTheme.bodyMedium,
        textInputAction: TextInputAction.search,
      ),
    );
  }
}*/