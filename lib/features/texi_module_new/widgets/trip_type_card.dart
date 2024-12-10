import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_ink_well.dart';
import 'package:sixam_mart/features/texi_module_new/controller/taxi_location_controller.dart';
import '../../../../../util/styles.dart';
import '../../../util/dimensions.dart';
import '../../../util/images.dart';

class TripTypeCard extends StatelessWidget {

  final String tripType;
  final String amount;
  final String fareType;
  final IconData indicatorIcon;
  final bool isVehicleDetailScene;
  final bool isClockIcon;

  const TripTypeCard({super.key, required this.tripType, required this.amount, required this.fareType, required this.indicatorIcon, required this.isVehicleDetailScene, required this.isClockIcon,});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TaxiLocationController>(
      builder: (taxiController) {
        bool isSelected = taxiController.tripType == tripType;
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
            color: Theme.of(context).cardColor,
            border: Border.all(color: Theme.of(context).disabledColor.withOpacity(0.3), width: 1),
            boxShadow: isSelected ? [BoxShadow(color: Theme.of(context).disabledColor.withOpacity(0.3), blurRadius: 10)] : null,
          ),
          child: CustomInkWell(
            radius: Dimensions.radiusDefault,
            onTap: () => taxiController.selectTripType(tripType),
            child: Column(children: [

              Container(
                padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                  border: Border.all(color: Theme.of(context).disabledColor.withOpacity(0.2), width: 1),
                ),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                  Text(tripType.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault)),

                  Icon(isSelected ? Icons.radio_button_on : Icons.radio_button_off_outlined,
                    size: 22, color: isSelected ? Theme.of(context).primaryColor: Theme.of(context).disabledColor,
                  ),
                  // GestureDetector(
                  //   onTap: () {},
                  //   child: /*isVehicleDetailScene ? Image.asset( isClockIcon? Images.clockDark : Images.distancePath, height: 22, width: 22,) :*/
                  //   Icon(indicatorIcon, size: Dimensions.fontSizeLarge, color: Theme.of(context).primaryColor)
                  // )
                ]),
              ),

              Container(
                padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall, horizontal: Dimensions.paddingSizeDefault),
                alignment: Alignment.centerLeft,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                  Text('start_from'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: const Color(0xFF868FA1))),

                  RichText(text: TextSpan(children: <TextSpan>[

                    TextSpan(text: '\$ ', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.black)),

                    TextSpan(text: amount, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge, color: Colors.black)),

                    TextSpan(text: fareType.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: const Color(0xFF868FA1)))

                  ]))
                ]),
              )
            ]),
          ),
        );
      }
    );
  }
}