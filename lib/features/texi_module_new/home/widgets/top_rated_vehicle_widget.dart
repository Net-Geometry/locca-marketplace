import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/features/texi_module_new/home/controllers/taxi_home_controller.dart';
import 'package:sixam_mart/features/texi_module_new/home/screens/all_vehicle_screen.dart';
import 'package:sixam_mart/features/texi_module_new/home/widgets/horizontal_vehicle_card.dart';
import 'package:sixam_mart/util/dimensions.dart';
import '../../widgets/headers_new.dart';

class TopRatedVehicleWidget extends StatelessWidget {
  const TopRatedVehicleWidget({super.key});

  @override
  Widget build(BuildContext context) {

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

      Padding(
        padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
        child: HeadersNew(title: 'top_rated_cars'.tr, onSeeAllPressed: () {
          Get.to(()=> const AllVehicleScreen());
        }),
      ),
      const SizedBox(height: Dimensions.paddingSizeSmall),

      GetBuilder<TaxiHomeController>(
        builder: (taxiHomeController) {
          return taxiHomeController.topRatedCarsModel != null && taxiHomeController.topRatedCarsModel!.vehicles != null ? taxiHomeController.topRatedCarsModel!.vehicles!.isNotEmpty ? SizedBox(
            height: 210,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: taxiHomeController.topRatedCarsModel!.vehicles!.length,
              padding: const EdgeInsets.only(left: 16),
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: Dimensions.paddingSizeDefault),
                  child: HorizontalVehicleCard(vehicleModel: taxiHomeController.topRatedCarsModel!.vehicles![index], taxiHomeController: taxiHomeController,),
                );
              },
            ),
          ) : const SizedBox() : const Center(child: CircularProgressIndicator());
        }
      ),
      const SizedBox(height: 20),
    ]);
  }
}