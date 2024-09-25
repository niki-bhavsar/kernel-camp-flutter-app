import 'dart:ui';

import 'package:flutter/material.dart';

class FullscreenImage extends StatelessWidget {
  final String imageUrl;
  const FullscreenImage({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent, // Background stays transparent
      body: Stack(
        children: [
          // Blurred and slightly opaque background
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10), // Blur effect
            child: Container(
              color: Colors.black.withOpacity(0.5), // Darkened background with opacity
            ),
          ),
          SafeArea(
            child: Center(
              child: Hero(
                  tag: 'profilePhoto',
                  child: AspectRatio(
                    aspectRatio: 1.0,
                    child: Image.network(
                      imageUrl,
                      width: MediaQuery.of(context).size.width, // Fill the width
                      fit: BoxFit.contain, // Image covers the entire screen
                    ),
                  )

                  // child: CircleAvatar(
                  //   radius: MediaQuery.of(context).size.width / 2.5, // Adjust size for full screen circular avatar
                  //   backgroundImage: NetworkImage(imageUrl),
                  // ),
                  ),
            ),
          ),
          // Close button at the top-right corner
          Positioned(
            top: 40,
            right: 20,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white, size: 30),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
        ],
      ),
    );
  }
}
