import 'package:flutter/material.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';

class TaxiCommonButton extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onPressed;
  final double? minWidth;
  final double? minHeight;

  const TaxiCommonButton({super.key, required this.label, required this.color, required this.onPressed, this.minWidth, this.minHeight,});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        minimumSize: Size(minWidth ?? double.infinity, minHeight ?? 40),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radiusSmall)),
      ),
      child: Text(
        label,
        style: robotoBold.copyWith(color: Theme.of(context).cardColor, fontSize: Dimensions.fontSizeDefault),
      ),
    );
  }
}
