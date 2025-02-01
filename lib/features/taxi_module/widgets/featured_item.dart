import 'package:flutter/material.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';

class FeatureItem extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color iconColor;

  const FeatureItem({super.key, required this.icon, required this.text, required this.iconColor,});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [BoxShadow(color: Colors.grey.withValues(alpha: 0.2), blurRadius: 2, offset: const Offset(0.5, 0.5))],
      ),
      margin: const EdgeInsets.symmetric(vertical: 2),
      child: Center(
        child: Padding(padding: const EdgeInsets.all(4),
          child: Row(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.center, children: [

            Icon(icon, size: 16, color: iconColor),

            Text(' $text', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeExtraSmall)),

          ]),
        ),
      ),
    );
  }
}