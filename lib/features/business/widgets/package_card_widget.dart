import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/features/business/widgets/curve_clipper_widget.dart';
import 'package:sixam_mart/features/business/widgets/package_widget.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';

class PackageCardWidget extends StatelessWidget {
  final int? currentIndex;
  const PackageCardWidget({super.key, this.currentIndex});

  @override
  Widget build(BuildContext context) {

    bool isDesktop = ResponsiveHelper.isDesktop(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Stack(children: [

        Container(
          height: 350,
          decoration: BoxDecoration(
            color: currentIndex != null ? Colors.cyan.shade700 : Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
            boxShadow:  const [BoxShadow(color: Colors.black12, spreadRadius: 1, blurRadius: 5)],
          ),
        ),

        Positioned(
          top: 0, left: 23,
          child: ClipRRect(
            borderRadius: const BorderRadius.only(topRight: Radius.circular(Dimensions.radiusDefault)),
            child: CustomPaint(
              size: const Size(183, 122),
              painter: RPSCustomPainter(
                color: currentIndex != null ? Colors.white : Colors.grey,
              ),
            ),
          ),
        ),

        Positioned(
          top: 30, left: 0, right: 0,
          child: Column(children: [

            Text('STANDARED', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge, color: currentIndex != null ? Theme.of(context).cardColor : Colors.cyan.shade700)),
            const SizedBox(height: Dimensions.paddingSizeSmall),

            Text(
              PriceConverter.convertPrice(30),
              style: robotoBold.copyWith(fontSize: 35, color: currentIndex != null ? Theme.of(context).cardColor : Colors.cyan.shade700),
            ),

            Text('60 ' 'days'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor)),

            Divider(color: Theme.of(context).disabledColor.withOpacity(0.5), indent: 70, endIndent: 70, thickness: 1),
            const SizedBox(height: Dimensions.paddingSizeDefault),



            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                //PackageWidget(title: '${'max_order'.tr} (${package.maxOrder})'),

                //PackageWidget(title: '${'max_product'.tr} (${package.maxProduct})'),

                PackageWidget(title: 'pos'.tr, isSelect: currentIndex != null ? true : false),

                PackageWidget(title: 'mobile_app'.tr, isSelect: currentIndex != null ? true : false),

                PackageWidget(title: 'chat'.tr, isSelect: currentIndex != null ? true : false),

                PackageWidget(title: 'review'.tr, isSelect: currentIndex != null ? true : false),

                //PackageWidget(title: 'self_delivery'.tr),
              ],
            ),

          ]),
        ),

      ]),
    );
  }
}
