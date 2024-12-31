import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_app_bar.dart';
import 'package:sixam_mart/common/widgets/custom_button.dart';
import 'package:sixam_mart/common/widgets/no_data_screen.dart';
import 'package:sixam_mart/features/address/domain/models/address_model.dart';
import 'package:sixam_mart/features/texi_module_new/common/widgets/pickup_rant_type_card.dart';
import 'package:sixam_mart/features/texi_module_new/controller/taxi_location_controller.dart';
import 'package:sixam_mart/features/texi_module_new/common/widgets/pickup_time_card.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/vehicle_details_model.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_cart_screen/controllers/taxi_cart_controller.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_checkout_screen/taxi_checkout_screen.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_location_screen/taxi_location_screen.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/trip_from_to_card.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/trip_vehicle_list_dialog.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/vehicle_card.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/util/images.dart';

import '../../../util/dimensions.dart';
import '../../../util/styles.dart';
import '../texi_module_repository/vehicle_repository.dart';

class TaxiCartScreen extends StatefulWidget {
  const TaxiCartScreen({super.key});

  @override
  State<TaxiCartScreen> createState() => _TaxiCartScreenState();
}

class _TaxiCartScreenState extends State<TaxiCartScreen> {

  @override
  void initState() {
    super.initState();

    Get.find<TaxiCartController>().getCarCartList();
  }

  @override
  Widget build(BuildContext context) {

    final topCars = TopRatedCarRepository().getCarModel() ?? [];
    final vehicleList = VehicleListRepository().getVehicleList() ?? [];

    return Scaffold(
      appBar: CustomAppBar(title: 'cart'.tr),
      body: GetBuilder<TaxiCartController>(builder: (taxiCartController) {

        return taxiCartController.cartList.isNotEmpty ? Column(children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
              child: Column(children: [

                const SizedBox(height: Dimensions.paddingSizeSmall),

                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                  Text('trip_details'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault)),

                  InkWell(
                    onTap: () {
                      Get.to(()=> TaxiLocationScreen(
                        fromAddress: AddressModel(
                          address: taxiCartController.carCartModel!.userData!.pickupLocation!.locationName,
                          latitude: taxiCartController.carCartModel!.userData!.pickupLocation!.lat,
                          longitude: taxiCartController.carCartModel!.userData!.pickupLocation!.lng,
                        ),
                        toAddress: AddressModel(
                          address: taxiCartController.carCartModel!.userData!.destinationLocation!.locationName,
                          latitude: taxiCartController.carCartModel!.userData!.destinationLocation!.lat,
                          longitude: taxiCartController.carCartModel!.userData!.destinationLocation!.lng,
                        ),
                        userData: taxiCartController.carCartModel!.userData,
                      ));
                    },
                    child: Image.asset(Images.taxiEditIcon, height: 20, width: 20),
                  ),
                ]),
                const SizedBox(height: Dimensions.paddingSizeSmall),

                TripFromToCard(
                  fromAddress: AddressModel(address: taxiCartController.carCartModel?.userData?.pickupLocation?.locationName??''),
                  toAddress: AddressModel(address: taxiCartController.carCartModel?.userData?.destinationLocation?.locationName??''),
                ),
                const SizedBox(height: Dimensions.paddingSizeDefault),

                PickupTimeCard(taxiLocationController: Get.find<TaxiLocationController>(), onlinePickupTime: taxiCartController.carCartModel?.userData?.pickupTime, fromCart: true),
                const SizedBox(height: Dimensions.paddingSizeDefault),

                //Rent type
                PickupRantTypeCard(
                  taxiLocationController: Get.find<TaxiLocationController>(),
                  userData: taxiCartController.carCartModel!.userData,
                ),
                const SizedBox(height: Dimensions.paddingSizeDefault),

                Align(alignment: Alignment.topLeft,
                    child: Text('selected_vehicle'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault))
                ),

                taxiCartController.cartList.isNotEmpty ? ListView.builder(
                  scrollDirection: Axis.vertical,
                  itemCount: taxiCartController.cartList.length,
                  padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeDefault),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return VehicleCard(vehicle: taxiCartController.cartList[index].vehicle!,
                        index: index, carts: taxiCartController.cartList[index]);
                  },
                ) : Center(child: Text('cart_is_empty'.tr)),

                InkWell(
                  onTap: (){
                    Get.back();
                    // Get.dialog(const TripVehicleListDialog());
                  },
                  child: Text('add_more_vehicle'.tr, style: robotoBold.copyWith(fontSize: 14, color: Theme.of(context).primaryColor)),
                ),
                const SizedBox(height: Dimensions.paddingSizeLarge),
              ]),
            ),
          ),

          Container(
            decoration: BoxDecoration(
              boxShadow: [BoxShadow(color: Theme.of(context).disabledColor.withOpacity(0.2), blurRadius: 10)],
              color: Theme.of(context).cardColor,
            ),
            padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge, vertical: Dimensions.paddingSizeSmall),
            child: Column(children: [

              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('${'estimated'.tr} ${taxiCartController.carCartModel?.userData?.estimatedHours??0} hrs', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault)),
                Text(PriceConverter.convertPrice(taxiCartController.carCartModel?.userData?.totalCartPrice), style: robotoBold.copyWith(fontSize: Dimensions.fontSizeExtraLarge)),
              ]),
              const SizedBox(height: Dimensions.paddingSizeSmall),

              SafeArea(
                child: CustomButton(
                  buttonText: 'proceed_to_checkout'.tr,
                  onPressed: () {
                    Get.to(()=> const TaxiCheckoutScreen());
                  },
                ),
              ),
            ]),
          ),

        ]) : const NoDataScreen(isCart: true, text: '', showFooter: true);
      }),
    );
  }
}
