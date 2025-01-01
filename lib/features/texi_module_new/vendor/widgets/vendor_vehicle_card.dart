import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_image.dart';
import 'package:sixam_mart/common/widgets/custom_ink_well.dart';
import 'package:sixam_mart/features/texi_module_new/domain/models/vehicle_model.dart';
import 'package:sixam_mart/features/texi_module_new/screens/vehicle_details_screen.dart';
import 'package:sixam_mart/util/dimensions.dart';

import '../../../../util/styles.dart';
import '../../widgets/featured_item.dart';

class VendorVehicleCard extends StatelessWidget {
  final VehicleModelRemove topRatedCarsModel;
  final VehicleListModel vehicleListModel;

  const VendorVehicleCard({super.key, required this.topRatedCarsModel, required this.vehicleListModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 12, left: 20, right: 20),
      height: 270,
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
        border: Border.all(color: Theme.of(context).disabledColor.withOpacity(0.5), width: 0.5),
      ),
      child: CustomInkWell(
        onTap: () {
          Get.to(() => const VehicleDetailsScreen(vehicleId: null,));
        },
        radius: Dimensions.radiusDefault,
        padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(
                  topRatedCarsModel.carName ?? '', overflow: TextOverflow.ellipsis,
                  style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault),
                ),

                Padding(
                  padding: const EdgeInsets.only(top: Dimensions.paddingSizeExtraSmall),
                  child: Text(
                    topRatedCarsModel.companyName ?? '',
                    style: robotoRegular.copyWith(color: Theme.of(context).disabledColor, fontSize: Dimensions.fontSizeSmall),
                  ),
                )],
              ),
            ),

            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text('\$400.00', style: robotoRegular.copyWith(fontSize: 12, color: Colors.grey.shade700)),

              RichText(text: TextSpan(children: <TextSpan>[
                TextSpan(text: '\$45.00', style: robotoBold.copyWith(fontSize: 16, color: const Color(0xFF039D55))),
                TextSpan(text: ' /hr', style: robotoRegular.copyWith(fontSize: 12, color: const Color(0xFF039D55)))]),
              ),
            ]),

          ]),

          Expanded(
            child: Container(
              margin: const EdgeInsets.only(top: 12),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                child: Stack(children: [

                  const CustomImage(
                    fit: BoxFit.cover, width: double.infinity,
                    image: 'https://media.istockphoto.com/id/1435226078/photo/front-of-a-white-bmw-m4-parked-on-a-street-with-trees-in-the-background.jpg?s=2048x2048&w=is&k=20&c=2EjnlSoH_zXvWqreBkeqG7jVmyHzjOfoRa59rks39FU=',
                  ),

                  Positioned(
                    top: 10, right: 0,
                    child: Container(width: 47, height: 18,
                      decoration: BoxDecoration(color: Colors.red[400], borderRadius: const BorderRadius.only(topLeft: Radius.circular(5), bottomLeft: Radius.circular(5),),),
                      child: Center(
                        child: Text('-${topRatedCarsModel.discountPercentage ?? ''}', style: robotoBold.copyWith(color: Colors.white, fontSize: Dimensions.fontSizeSmall)),
                      ),
                    ),
                  ),

                ]),
              ),

            ),
          ),
          const SizedBox(height: 14),

          // Features
          SizedBox(
            height: 20,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(children: [
                FeatureItem(icon: Icons.star, text: '${topRatedCarsModel.rating ?? ''}', iconColor: Colors.amber,),
                const SizedBox(width: 16),

                FeatureItem(icon: Icons.ac_unit, text: topRatedCarsModel.hasAC ?? '', iconColor: Colors.grey),
                const SizedBox(width: 16),

                FeatureItem(icon: Icons.time_to_leave, text: topRatedCarsModel.carType ?? '', iconColor: Colors.grey),
                const SizedBox(width: 16),

                FeatureItem(icon: Icons.people_alt_outlined, text: '${topRatedCarsModel.seats ?? ''} seats', iconColor: Colors.grey),
                const SizedBox(width: 16),

                FeatureItem(icon: Icons.call_split_rounded, text: vehicleListModel.gear ?? '', iconColor: Colors.grey)],
              ),
            ),
          ),

        ]),
      ),
    );
  }
}