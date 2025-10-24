import 'package:flutter/material.dart';

class BottomWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    // Start from top-left
    path.lineTo(0, size.height - 0);

    // Create one smooth wave
    path.quadraticBezierTo(
      size.width / 2, size.height, // control point in middle bottom
      size.width, size.height - 40, // end point near bottom-right
    );

    // Right side straight up
    path.lineTo(size.width, 0);

    // Close the path
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
