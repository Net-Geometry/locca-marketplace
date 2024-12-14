import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_app_bar.dart';
import 'package:sixam_mart/common/widgets/custom_button.dart';
import 'package:sixam_mart/features/address/domain/models/address_model.dart';
import 'package:sixam_mart/features/texi_module_new/common/widgets/pickup_rant_type_card.dart';
import 'package:sixam_mart/features/texi_module_new/controller/taxi_location_controller.dart';
import 'package:sixam_mart/features/texi_module_new/custom/custom_icon_layout.dart';
import 'package:sixam_mart/features/texi_module_new/common/widgets/pickup_time_card.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/edit_trip_type.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/trip_from_to_card.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/trip_vehicle_list_dialog.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/vehicle_card.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/horizontal_vehicle_card.dart';

import '../../../util/dimensions.dart';
import '../../../util/styles.dart';
import '../custom/custom_vertical_dotted_line.dart';
import '../texi_module_repository/vehicle_repository.dart';

class TaxiCartScreen extends StatelessWidget {
  const TaxiCartScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final topCars = TopRatedCarRepository().getCarModel() ?? [];
    final vehicleList = VehicleListRepository().getVehicleList() ?? [];

    return Scaffold(
      appBar: CustomAppBar(title: 'cart'.tr),
      body: Column(children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraLarge),
            child: GetBuilder<TaxiLocationController>(
              builder: (taxiLocationController) {
                return Column(children: [

                  //Trip Details
                  Padding(padding: const EdgeInsets.only(top: 12, left: Dimensions.paddingSizeDefault, right: Dimensions.paddingSizeDefault),
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                      Text('trip_details'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault)),

                      GestureDetector(
                        onTap: () {},
                        child: Icon(Icons.edit, size: Dimensions.fontSizeExtraLarge, color: Theme.of(context).primaryColor),
                      ),
                    ]),
                  ),
                  const SizedBox(height: 8),

                  TripFromToCard(fromAddress: taxiLocationController.fromAddress!, toAddress: taxiLocationController.toAddress!),
                  const SizedBox(height: Dimensions.paddingSizeDefault),

                  PickupTimeCard(taxiLocationController: taxiLocationController),
                  const SizedBox(height: Dimensions.paddingSizeDefault),

                  //Rent type
                  PickupRantTypeCard(taxiLocationController: taxiLocationController),
                  const SizedBox(height: Dimensions.paddingSizeDefault),

                  Align(alignment: Alignment.topLeft,
                      child: Text('selected_vehicle'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault))
                  ),

                  ListView.builder(
                    scrollDirection: Axis.vertical,
                    itemCount: TopRatedCarRepository.topCar.length,
                    padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeDefault),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return VehicleCard(topRatedCarsModel: topCars[index]);
                    },
                  ),

                  InkWell(
                    onTap: (){
                      Get.dialog(const TripVehicleListDialog());
                      // showDialog(context: context,
                      //   builder: (BuildContext context) {
                      //     return const TripVehicleListDialog();
                      //   });
                    },
                    child: Text('add_more_vehicle'.tr, style: robotoBold.copyWith(fontSize: 14, color: Theme.of(context).primaryColor)),
                  ),
                  const SizedBox(height: Dimensions.paddingSizeLarge),
                ]);
              }
            ),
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
              Text('Estimated 5 hrs', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault)),
              Text('\$3,489.87', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeExtraLarge)),
            ]),
            const SizedBox(height: Dimensions.paddingSizeExtraSmall),

            CustomButton(
              buttonText: 'proceed_to_checkout'.tr,
              onPressed: () {},
            ),
          ]),
        ),

      ]),
    );
  }
}
