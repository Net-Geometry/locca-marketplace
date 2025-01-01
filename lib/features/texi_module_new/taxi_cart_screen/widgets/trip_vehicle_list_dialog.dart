import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_button.dart';
import 'package:sixam_mart/common/widgets/custom_image.dart';
import 'package:sixam_mart/features/texi_module_new/custom/taxi_common_button.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_cart_screen/controllers/taxi_cart_controller.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_cart_screen/domain/models/car_cart.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/util/styles.dart';

import '../../../../util/dimensions.dart';
import '../../../../util/images.dart';
import '../../texi_module_repository/vehicle_repository.dart';

class TripVehicleListDialog extends StatelessWidget {
  final String rentalType;
  final CarCart cart;
  final int userId;
  const TripVehicleListDialog({super.key, required this.rentalType, required this.cart, required this.userId});

  @override
  Widget build(BuildContext context) {
    final tripVehicleDialog = tripVehicleDialogRepository().getTripVehicleDialog();
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radiusSmall)),
      insetPadding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
      clipBehavior: Clip.antiAliasWithSaveLayer,
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
        ),
        padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
        child: GetBuilder<TaxiCartController>(
          builder: (taxiCartController) {
            return Column(mainAxisSize: MainAxisSize.min, children: [

              Padding(
                padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeSmall),
                child: Row(children: [
                  Expanded(child: Text('trip_vehicle_list'.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge))),

                  InkWell(
                    onTap: () => Get.back(),
                    child: Icon(Icons.close, size: Dimensions.fontSizeOverLarge, color: Colors.grey.shade400),
                  ),
                ]),
              ),

              Column(mainAxisSize: MainAxisSize.min, children: [
                ListView.builder(
                  itemCount: taxiCartController.cartList.length,
                  shrinkWrap: true,
                  // physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    bool isExist = false;
                    if(rentalType == 'hourly') {
                      isExist = taxiCartController.cartList[index].vehicle!.tripHourly!;
                    } else {
                      isExist = taxiCartController.cartList[index].vehicle!.tripDistance!;
                    }
                    return Column(children: [
                      Row(children: [

                        Container(
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.radiusSmall),),
                          height: 60, width: 60,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                            child: CustomImage(image: taxiCartController.cartList[index].vehicle?.thumbnailFullUrl??''),
                          ),
                        ),
                        const SizedBox(width: Dimensions.paddingSizeSmall),

                        Expanded(flex: 10,
                          child: Column(spacing: Dimensions.paddingSizeExtraSmall, crossAxisAlignment: CrossAxisAlignment.start, children: [

                            Text('${taxiCartController.cartList[index].vehicle?.name}', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeSmall)),

                            Text('${taxiCartController.cartList[index].vehicle!.tripHourly! ? '${'hourly'.tr},' : ''} ${taxiCartController.cartList[index].vehicle!.tripDistance! ? 'distance_wise'.tr : ''}', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.grey.shade700),),

                            Row(spacing: Dimensions.paddingSizeExtraSmall, children: [
                              Text(PriceConverter.convertPrice(taxiCartController.cartList[index].vehicle!.tripHourly! ?taxiCartController.cartList[index].vehicle!.hourlyPrice : taxiCartController.cartList[index].vehicle!.distancePrice!), style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeExtraSmall, decoration: TextDecoration.lineThrough, color: Colors.grey)),

                              Text('\$${tripVehicleDialog[index].currentPrice}', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeSmall))
                            ]),
                          ]),
                        ),
                        const SizedBox(width: Dimensions.paddingSizeSmall),

                        Container(
                          alignment: Alignment.centerRight,
                          decoration: BoxDecoration(
                            color: isExist ? Colors.green : Colors.orange,
                            shape: BoxShape.circle,
                          ),
                          padding: const EdgeInsets.all(2),
                          child: Icon(isExist ? Icons.check : Icons.warning_amber_rounded, color: Colors.white, size: 16,),
                        )
                      ]),

                      const Divider(height: Dimensions.paddingSizeLarge),

                    ]);
                  },
                ),

                //warning statement
                Padding(padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeLarge),
                  child: Wrap(children: [
                    Text(
                      'One or more of the selected vehicles does not match the chosen rental type. Please ensure that the vehicle(s) you select match with preferred rental type.',
                      style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall),
                    )
                  ]),
                ),

                GetBuilder<TaxiCartController>(
                  builder: (taxiCartController) {
                    return Row(children: [
                      Expanded(
                        flex: 3,
                        child: CustomButton(
                          buttonText: 'cancel'.tr,
                          color: Theme.of(context).disabledColor,
                          onPressed: ()=> Get.back(),
                        ),
                      ),
                      const SizedBox(width: Dimensions.paddingSizeSmall),

                      Expanded(
                        flex: 5,
                        child: CustomButton(
                          buttonText: 'remove_and_continue'.tr,
                          onPressed: (){

                          },
                        ),
                      ),
                    ]);
                  }
                )
              ]),

            ]);
          }
        ),
      ),
    );

    return AlertDialog(

      title: Row(children: [

        Expanded(child: Text('Trip Vehicle List', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge))),

        GestureDetector(onTap: () {Get.back();},
          child: Icon(Icons.close, size: Dimensions.fontSizeOverLarge, color: Colors.grey.shade400,),
        )
      ]),

      content: SizedBox(width: double.maxFinite,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          SizedBox(height: 160,
            child: ListView.builder(
              itemCount: tripVehicleDialog.length,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return Column(children: [
                  Row(children: [

                    Expanded(flex: 3, child: Container(
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.radiusSmall),),
                      height: 60,
                      child: ClipRRect(borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                        child: Image.asset('${tripVehicleDialog[index].image}', fit: BoxFit.cover,),
                      )),
                    ),
                    const SizedBox(width: Dimensions.paddingSizeSmall),

                    Expanded(flex: 10,
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                        Text('${tripVehicleDialog[index].carName}', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeSmall)),

                        Padding(padding: const EdgeInsets.only(top: Dimensions.paddingSizeSmall, bottom: Dimensions.paddingSizeExtraSmall),
                          child: Row(children: [

                            Text('${tripVehicleDialog[index].rentType}', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.grey.shade700),),

                            Text('\$${tripVehicleDialog[index].previousPrice} ', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeExtraSmall, decoration: TextDecoration.lineThrough, color: Colors.grey)),

                            Text('\$${tripVehicleDialog[index].currentPrice}', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeSmall))

                          ]),
                        ),

                        Row(children: [

                          Text('Distance: ', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.grey.shade700)),
                          Text('\$${tripVehicleDialog[index].distance}', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeSmall))

                        ])
                      ]),
                    ),

                    Expanded(flex: 1,
                      child: Container(alignment: Alignment.centerRight,
                        child: Image.asset(Images.checked, fit: BoxFit.cover),
                      ),
                    )
                  ]),

                  Padding(padding: const EdgeInsets.only(top: 8, bottom: 8),
                    child: Container(height: 1.5, color: Colors.grey.withOpacity(0.2),),
                  )
                ]);
              },
            ),
          ),

          //warning statement
          Padding(padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeLarge),
            child: Wrap(children: [
              Text(
                'One or more of the selected vehicles does not match the chosen rental type. Please ensure that the vehicle(s) you select match with preferred rental type.',
                style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall),
              )
            ]),
          ),

          //Action Button
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

            ElevatedButton(onPressed: () {Get.back();},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey.shade200,
                minimumSize: const Size(100, 40),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.paddingSizeExtraSmall), side: BorderSide(color: Colors.grey.shade300, width: 1)),
              ),
              child: Text('Cancel', style: robotoBold.copyWith(color: Colors.grey.shade700, fontSize: Dimensions.fontSizeDefault),),
            ),

            TaxiCommonButton(label: 'Remove & Continue', color: Theme.of(context).primaryColor, onPressed: (){}, minHeight: 40, minWidth: 100)

          ])
        ]),
      ),
    );
  }
}

