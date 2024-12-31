import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_ink_well.dart';
import 'package:sixam_mart/features/texi_module_new/controller/taxi_location_controller.dart';
import 'package:sixam_mart/features/texi_module_new/custom/custom_icon_layout.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_cart_screen/widgets/trip_type_bottom_sheet_widget.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
class PickupRantTypeCard extends StatelessWidget {
  final TaxiLocationController taxiLocationController;
  final String? onlineTripType;
  final double? estimatedTime;
  final bool fromCart;
  final int? userId;
  const PickupRantTypeCard({super.key, required this.taxiLocationController, this.onlineTripType, this.estimatedTime, required this.fromCart, this.userId});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault, vertical: Dimensions.paddingSizeSmall),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Theme.of(context).disabledColor.withOpacity(0.5), width: 0.5),
      ),
      child: Row(children: [

        const CustomIconLayout(height: 32, width: 32, icon: Icons.hourglass_empty_outlined),
        const SizedBox(width: Dimensions.paddingSizeDefault),

        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

            Text('rant_type'.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall)),
            const SizedBox(height: Dimensions.paddingSizeExtraSmall),

            Text(
              '${onlineTripType != null ? onlineTripType!.tr : taxiLocationController.tripType.tr} (${'estimated'.tr} ${estimatedTime ?? taxiLocationController.estimateTimeController.text} ${'hour'.tr})',
              style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall),
            ),
          ]),
        ),

        CustomInkWell(
          onTap: () {
            Get.bottomSheet(
              TripTypeBottomSheetWidget(onlineTripType: onlineTripType, estimatedTime: estimatedTime, fromCart: fromCart, userId: userId),
              backgroundColor: Colors.transparent, isScrollControlled: true,
            );
          },
          radius: Dimensions.radiusSmall,
          child: Padding(
            padding: const EdgeInsets.all(3),
            child: Image.asset(Images.taxiEditIcon, height: 20, width: 20),
          ),
        ),

      ]),
    );
  }
}
