import 'package:flutter/material.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';

class BottomNavItem extends StatelessWidget {
  final IconData iconData;
  final String title;
  final Function? onTap;
  final bool isSelected;
  const BottomNavItem({Key? key, required this.iconData, this.onTap, this.isSelected = false, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        IconButton(
          icon: Icon(iconData, color: isSelected ? Theme.of(context).cardColor : Theme.of(context).disabledColor.withOpacity(0.8), size: 25),
          onPressed: onTap as void Function()?,
        ),
        SizedBox(height: isSelected ? 0 : Dimensions.paddingSizeSmall),

        isSelected ? Text(
          title,
          style: robotoRegular.copyWith(color: isSelected ? Theme.of(context).cardColor : Theme.of(context).disabledColor.withOpacity(0.8), fontSize: 12),
        ): const SizedBox(),
        ],
      ),
    );
  }
}
