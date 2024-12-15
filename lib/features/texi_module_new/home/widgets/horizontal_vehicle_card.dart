import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_common/get_reset.dart';
import 'package:sixam_mart/common/widgets/custom_ink_well.dart';
import 'package:sixam_mart/features/texi_module_new/domain/models/vehicle_model.dart';
import 'package:sixam_mart/features/texi_module_new/screens/vehicle_details_screen.dart';
import 'package:sixam_mart/features/texi_module_new/texi_module_repository/vehicle_repository.dart';
import 'package:sixam_mart/features/texi_module_new/vendor/screens/vendor_detail_screen.dart';
import 'package:sixam_mart/util/dimensions.dart';

import '../../../../util/styles.dart';
import '../../widgets/featured_item.dart';

class HorizontalVehicleCard extends StatefulWidget {
  final TopRatedCarsModel topRatedCarsModel;

  const HorizontalVehicleCard({super.key, required this.topRatedCarsModel});

  @override
  State<HorizontalVehicleCard> createState() => _HorizontalVehicleCardState();
}

class _HorizontalVehicleCardState extends State<HorizontalVehicleCard> {
  bool isInfoExpanded = false;

  @override
  Widget build(BuildContext context) {
    final vehicleListModel = VehicleListRepository().getVehicleList();
    return Container(
        width: 240,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
          border: Border.all(color: Theme.of(context).disabledColor.withOpacity(0.5), width: 0.5),
        ),
        child: CustomInkWell(
          onTap: ()=> Get.to(() => const VehicleDetailsScreen()),
          radius: Dimensions.radiusDefault,
          padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
          child: Column(children: [
            Stack(children: [
              Container(
                width: 230, height: 105,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(5.00),
                  image: DecorationImage(image: AssetImage('${widget.topRatedCarsModel.image}'), fit: BoxFit.cover,),
                ),
                child: Stack(children: [

                  Positioned(top: 10, left: 0,
                    child: Container(width: 47, height: 18,
                      decoration: BoxDecoration(color: Colors.red[400], borderRadius: const BorderRadius.only(topRight:Radius.circular(5), bottomRight: Radius.circular(5)),),
                      child: Center(
                        child: Text('-${widget.topRatedCarsModel.discountPercentage}', style: robotoBold.copyWith(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),),
                      ),

                    ),
                  ),

                  Positioned(
                    bottom: 5, right: 5,
                    child: Row(children: [

                      AnimatedContainer(
                        width: isInfoExpanded ? 160 : 0,
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(Dimensions.radiusLarge)),
                        duration: const Duration(milliseconds: 600),
                        child: Text(
                          '${'same_vehicle'.tr} ${widget.topRatedCarsModel.quantity} ${'quantity_available'.tr}',
                          maxLines: 1, overflow: TextOverflow.ellipsis,
                          style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeExtraSmall),
                        ),
                      ),
                      const SizedBox(width: 2),

                      CustomInkWell(
                        onTap: () {
                          setState(() {
                            isInfoExpanded = !isInfoExpanded;
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(Dimensions.radiusLarge)),
                          child: Icon(Icons.info, size: 18, color: Colors.blue.shade200),
                        ),
                      ),

                    ]),
                  ),

                ]),
              )],
            ),
            const SizedBox(height: 10),

            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SizedBox(
                width: double.infinity,
                child: Text('${widget.topRatedCarsModel.carName}', style: robotoRegular.copyWith(fontSize: 10, fontWeight: FontWeight.bold,), textAlign: TextAlign.left,),
              ),

              CustomInkWell(
                onTap: (){
                  Get.to(()=> const VendorDetailScreen());
                },
                child: Padding(
                  padding: const EdgeInsets.only(top: 4, bottom: 4),
                  child: SizedBox(
                    width: double.infinity,
                    child: Text('${widget.topRatedCarsModel.companyName}', style: robotoRegular.copyWith(color: Colors.grey, fontSize: 10,), textAlign: TextAlign.left,),
                  ),
                ),
              ),

            ]),
            const SizedBox(height: Dimensions.paddingSizeSmall-3),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(children: [

                  FeatureItem(icon: Icons.star, text: '${widget.topRatedCarsModel.rating}', iconColor: Colors.amber),
                  const SizedBox(width: 16),

                  FeatureItem(icon: Icons.ac_unit, text: '${widget.topRatedCarsModel.hasAC}', iconColor: Colors.grey),
                  const SizedBox(width: 16),

                  FeatureItem(icon: Icons.time_to_leave, text: '${widget.topRatedCarsModel.carType}', iconColor: Colors.grey),
                  const SizedBox(width: 16),

                  FeatureItem(icon: Icons.people_alt_outlined, text: '${widget.topRatedCarsModel.seats} seats', iconColor: Colors.grey)],
                ),
              ),
            )],
          ),
        )
    );
  }
}
