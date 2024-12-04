import 'package:flutter/material.dart';
import 'package:sixam_mart/util/dimensions.dart';

class CustomIconLayout extends StatelessWidget {
  final double height;
  final double width;
  final IconData icon;
  final Color boxColor;
  final Color iconColor;
  final double iconSize;

  const CustomIconLayout({super.key, required this.height, required this.width, required this.icon, required this.boxColor, required this.iconColor, required this.iconSize,});

  @override
  Widget build(BuildContext context) {
    return Container(height: height, width: width,
      decoration: BoxDecoration(color: boxColor, borderRadius: BorderRadius.circular(Dimensions.radiusSmall)),
      child: Icon(icon, color: iconColor, size: iconSize),
    );
  }
}
