import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/widget/app_icon_button.dart';

class ProfileImage extends StatelessWidget {
  final String imageUrl;

  const ProfileImage({super.key, required this.imageUrl});

  static showImage(BuildContext context, String imageUrl) {
    AnalyticsScreen.employeeProfileImage.logScreenView();

    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (BuildContext context) {
        return ProfileImage(imageUrl: imageUrl);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent, // Background stays transparent
      body: Center(
        child: SizedBox(
          width: MediaQuery.of(context).size.width,
          child: Card(
            margin: const EdgeInsets.all(8.0),
            clipBehavior: Clip.hardEdge,
            child: AspectRatio(
              aspectRatio: 1,
              child: Stack(
                children: [
                  BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10), // Blur effect
                    child: Container(
                      color: Colors.black.withOpacity(0.5), // Darkened background with opacity
                    ),
                  ),
                  Image.network(
                    imageUrl,
                    width: MediaQuery.of(context).size.width, // Fill the width
                    fit: BoxFit.contain, // Image covers the entire screen
                  ),
                  Container(
                    alignment: Alignment.topRight,
                    padding: const EdgeInsets.all(12.0),
                    child: AppIconButton(
                      icon: Icons.close,
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
