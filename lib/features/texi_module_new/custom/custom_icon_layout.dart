import 'package:flutter/material.dart';
import 'package:sixam_mart/util/dimensions.dart';

class CustomIconLayout extends StatelessWidget {
  final double height;
  final double width;
  final IconData? icon;
  final String? iconImage;

  const CustomIconLayout({super.key, this.height = 10, this.width = 10, this.icon, this.iconImage});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).disabledColor.withOpacity(0.2), borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
      ),
      padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
      child: iconImage != null ? Image.asset(iconImage!, height: height, width: width) : Icon(icon, size: 20),
    );
  }
}
