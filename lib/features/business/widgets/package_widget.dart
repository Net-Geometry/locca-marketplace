import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';

class PackageWidget extends StatelessWidget {
  final String title;
  const PackageWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(
        padding: EdgeInsets.only(left: ResponsiveHelper.isDesktop(Get.context) ? MediaQuery.of(Get.context!).size.width * 0.05 : 30),
        child: Row(mainAxisAlignment: MainAxisAlignment.start, children: [
          const Icon(Icons.check_circle, size: 18, color: Colors.white),
          const SizedBox(width: Dimensions.paddingSizeSmall),

          Text(title.tr, style: robotoMedium),
        ]),
      ),

      Divider(indent: 20, endIndent: 50, color: Theme.of(Get.context!).disabledColor.withOpacity(0.5), thickness: 1),

    ]);
  }
}
