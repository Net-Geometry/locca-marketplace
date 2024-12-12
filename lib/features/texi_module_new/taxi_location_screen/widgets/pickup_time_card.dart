import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_ink_well.dart';
import 'package:sixam_mart/features/texi_module_new/controller/taxi_location_controller.dart';
import 'package:sixam_mart/features/texi_module_new/custom/custom_icon_layout.dart';
import 'package:sixam_mart/helper/date_converter.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import '../../../../../../util/styles.dart';
import '../../widgets/date_time_picker_sheet.dart';

class PickupTimeCard extends StatelessWidget {
  final TaxiLocationController taxiLocationController;
  const PickupTimeCard({super.key, required this.taxiLocationController});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault, vertical: Dimensions.paddingSizeSmall),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Theme.of(context).disabledColor.withOpacity(0.5), width: 0.5),
      ),
      child: Row(children: [

        const CustomIconLayout(height: 32, width: 32, icon: Icons.date_range_outlined),
        const SizedBox(width: Dimensions.paddingSizeDefault),

        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

            Text('pickup_now'.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall)),
            const SizedBox(height: Dimensions.paddingSizeExtraSmall),

            Text(
                taxiLocationController.finalTripDateTime != null ? DateConverter.formatDate(taxiLocationController.finalTripDateTime!) : 'not_set_yet'.tr,
              // '22 Aug 2024, 6:30 pm',
              style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor),
            ),
          ]),
        ),

        CustomInkWell(
          onTap: () {
            Get.bottomSheet(
              const DateTimePickerSheet(),
              backgroundColor: Colors.transparent, isScrollControlled: true,
            );
          },
          radius: Dimensions.radiusSmall,
          child: Padding(
            padding: const EdgeInsets.all(3),
            child: Image.asset(Images.taxiEditIcon, height: 20, width: 20),
          ),
        ),

        // GestureDetector(
        //   onTap: () {
        //     Get.bottomSheet(
        //       DateTimePickerSheet(),
        //       backgroundColor: Colors.transparent, isScrollControlled: true,
        //     );
        //   },
        //   child: Icon(Icons.edit, size: 18, color: Theme.of(context).primaryColor),
        // ),
      ]),
    );
  }
}