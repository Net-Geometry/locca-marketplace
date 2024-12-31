import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_button.dart';
import 'package:sixam_mart/common/widgets/custom_text_field.dart';
import 'package:sixam_mart/features/texi_module_new/controller/taxi_location_controller.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_cart_screen/controllers/taxi_cart_controller.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_cart_screen/domain/models/car_cart.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/trip_type_card.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
class TripTypeBottomSheetWidget extends StatefulWidget {
  final String? onlineTripType;
  final double? estimatedTime;
  final bool fromCart;
  final int? userId;
  const TripTypeBottomSheetWidget({super.key, this.onlineTripType, this.estimatedTime, required this.fromCart, this.userId});

  @override
  State<TripTypeBottomSheetWidget> createState() => _TripTypeBottomSheetWidgetState();
}

class _TripTypeBottomSheetWidgetState extends State<TripTypeBottomSheetWidget> {
  TextEditingController estimateTimeController = TextEditingController();

  @override
  void initState() {
    super.initState();

    estimateTimeController.text = '${widget.estimatedTime??0}';
    Get.find<TaxiLocationController>().selectTripType(widget.onlineTripType??'hourly', willUpdate: false);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.7),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: const BorderRadius.only(topLeft: Radius.circular(Dimensions.radiusLarge), topRight: Radius.circular(Dimensions.radiusLarge)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(
          margin: const EdgeInsets.only(top: 10),
          width: 33, height: 4.0,
          decoration: BoxDecoration(
            color: Theme.of(context).disabledColor, borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
          ),
        ),

        //cross icon
        Container(
            padding: const EdgeInsets.only(right: 10),
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: () => Get.back(),
              child: Icon(Icons.close, size: 24, color: Colors.grey[300],),
            )
        ),

        Text('edit_trip_type'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge),),
        const SizedBox(height: Dimensions.paddingSizeDefault),

        const SizedBox(height: Dimensions.paddingSizeSmall),

        const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

          Expanded(child: TripTypeCard(tripType: 'hourly', amount: '345', fareType: ' /hr', indicatorIcon: Icons.radio_button_checked, isVehicleDetailScene: false, isClockIcon: false,)),
          SizedBox(width: Dimensions.paddingSizeDefault),

          Expanded(child: TripTypeCard(tripType: 'distance_wise', amount: '45', fareType: ' /km', indicatorIcon: Icons.radio_button_off, isVehicleDetailScene: false, isClockIcon: false,)),
        ]),
        const SizedBox(height: Dimensions.paddingSizeExtraLarge),

        CustomTextField(
          controller: estimateTimeController,
          hintText: 'Ex: 5',
          inputType: TextInputType.number,
          labelText: 'estimate_time'.tr,
        ),

        SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeLarge),
            child: Row(children: [

              Expanded(
                child: CustomButton(
                  buttonText: 'cancel'.tr,
                  color: Theme.of(context).disabledColor,
                  onPressed: ()=> Get.back(),
                ),
              ),
              const SizedBox(width: Dimensions.paddingSizeSmall),

              Expanded(
                child: CustomButton(
                  buttonText: 'update'.tr,
                  onPressed: () {
                    if(widget.fromCart) {
                      CarCart cart = CarCart(rentalType: Get.find<TaxiLocationController>().tripType, estimatedHour: estimateTimeController.text);
                      Get.find<TaxiCartController>().updateUserData(cart: cart, userId: widget.userId!);
                    } else {
                      Get.back();
                    }
                  },
                ),
              ),

            ]),
          ),
        ),

      ]),
    );
  }
}
