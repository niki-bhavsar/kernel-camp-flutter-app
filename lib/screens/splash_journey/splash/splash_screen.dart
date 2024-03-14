import 'package:flutter/material.dart';
import 'package:kernel_camp/app/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      _moveToNextScreen(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  _moveToNextScreen(BuildContext context) {
    Future.delayed(const Duration(seconds: 2), (){
      context.navigate(AppRoute.login);
    });
  }

}
