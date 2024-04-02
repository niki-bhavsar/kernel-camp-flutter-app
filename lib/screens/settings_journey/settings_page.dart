import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kernel_camp/theme/assets.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => SettingsPageState();
}

class SettingData {  
  final String title;  
  final _SettingsIcon icon;  
  const SettingData({required this.title, required this.icon});  
}  

class SettingsPageState extends State<SettingsPage> {
 late int selectedIndex;

  List<SettingData> dataArray =  <SettingData>[  
  const SettingData(title: 'App Settings', icon: _SettingsIcon(icon: Assets.icSettings)),  
  const SettingData(title: 'Change Password', icon: _SettingsIcon(icon: Assets.icPassword)),  
  const SettingData(title: 'Holidays', icon: _SettingsIcon(icon: Assets.icHoliday)),  
  const SettingData(title: 'About Kernel Camp', icon:  _SettingsIcon(icon: Assets.icSettings)),  
  const SettingData(title: 'Privacy Policy', icon:  _SettingsIcon(icon: Assets.icPolicy)),  
  const SettingData(title: 'Logout', icon: _SettingsIcon(icon: Assets.icLogout))

];  


 
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: false,
      ),
      body: ListView.separated(
    padding: const EdgeInsets.all(15),
    itemCount: dataArray.length,
    itemBuilder: (BuildContext context, int index) {
      return ListTile(
              leading: dataArray[index].icon,
             title: Text(dataArray[index].title),
             onTap:(){
                setState(() {
                selectedIndex = index;
                  });
                  _itemSelected(index);
             }  ,
            );
    },
    separatorBuilder: (BuildContext context, int index) => const Divider(),
  )
     ,
    );
  }

   _itemSelected(int index){
      print(selectedIndex);
      
  }
}
class _SettingsIcon extends StatelessWidget {
  final String icon;
  const _SettingsIcon({required this.icon});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(icon, width: 24, height: 24);
  }
}