import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_button.dart';
import 'package:sixam_mart/common/widgets/custom_image.dart';
import 'package:sixam_mart/common/widgets/custom_ink_well.dart';
import 'package:sixam_mart/common/widgets/discount_tag.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/top_rated_cars_model.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/vehicle_details_model.dart';
import 'package:sixam_mart/features/texi_module_new/screens/vehicle_details_screen.dart';
import 'package:sixam_mart/features/texi_module_new/texi_module_repository/vehicle_repository.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/featured_item.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';

class VehicleCard extends StatefulWidget {
  final VehicleModel vehicle;
  const VehicleCard({super.key, required this.vehicle});

  @override
  State<VehicleCard> createState() => _VehicleCardState();
}

class _VehicleCardState extends State<VehicleCard> {
  bool isInfoExpanded = false;

  @override
  Widget build(BuildContext context) {
    double discount = widget.vehicle.discountPrice ?? 0;
    String discountType = widget.vehicle.discountType ?? 'percent';

    return Container(
      margin: const EdgeInsets.only(top: 12),
      height: 320,
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Theme.of(context).disabledColor.withOpacity(0.5), width: 0.5),
      ),
      child: CustomInkWell(
        onTap: () {
          Get.to(() => VehicleDetailsScreen(vehicleId: widget.vehicle.id!));
        },
        radius: Dimensions.radiusDefault,
        child: Padding(
          padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
          child: Column(children: [

            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Padding(padding: const EdgeInsets.only(bottom: 4),
                child: SizedBox(width: double.infinity,
                  child: Text(widget.vehicle.provider?.name??'', style: robotoRegular.copyWith(color: Colors.grey, fontSize: 10,), textAlign: TextAlign.left,),
                ),
              ),

              Text(widget.vehicle.name??'', style: robotoMedium.copyWith(fontSize: 14, fontWeight: FontWeight.bold,), textAlign: TextAlign.left,),
            ]),
            const SizedBox(height: Dimensions.paddingSizeSmall),

            SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(mainAxisAlignment: MainAxisAlignment.start, children: [

              FeatureItem(icon: Icons.star, text: '${widget.vehicle.avgRating}', iconColor: Colors.amber),
              const SizedBox(width: 16),

              widget.vehicle.airCondition! ? const FeatureItem(icon: Icons.ac_unit, text: 'AC', iconColor: Colors.grey) : const SizedBox(),
              SizedBox(width: widget.vehicle.airCondition! ? 16 : 0),

              FeatureItem(icon: Icons.time_to_leave, text: '${widget.vehicle.type}', iconColor: Colors.grey),
              const SizedBox(width: 16),

              FeatureItem(icon: Icons.people_alt_outlined, text: '${widget.vehicle.seatingCapacity??0} ${'seats'.tr}', iconColor: Colors.grey),
              const SizedBox(width: 16),

              FeatureItem(icon: Icons.local_gas_station_sharp, text: '${widget.vehicle.fuelType}', iconColor: Colors.grey),

            ])),
            const SizedBox(height: Dimensions.paddingSizeExtraSmall),

            Expanded(
              child: Stack(children: [

                ClipRRect(
                  borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                  child: CustomImage(image: widget.vehicle.thumbnailFullUrl??'', fit: BoxFit.cover, width: double.infinity,),
                ),

                DiscountTag(
                  discount: discount, discountType: discountType,
                  freeDelivery: false, isFloating: false,
                ),

                Positioned(
                  bottom: 10, right: 10,
                  child: Row(children: [

                    AnimatedContainer(
                      width: isInfoExpanded ? 160 : 0,
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(Dimensions.radiusLarge)),
                      duration: const Duration(milliseconds: 600),
                      child: Text(
                        '${'same_vehicle'.tr} ${widget.vehicle.vehicleIdentitiesCount??0} ${'quantity_available'.tr}',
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
            ),
            const SizedBox(height: 10),

            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                Text(
                  PriceConverter.convertPrice(widget.vehicle.tripHourly! ? widget.vehicle.hourlyPrice??0 : widget.vehicle.distancePrice??0),
                  style: robotoRegular.copyWith (fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor, decoration: TextDecoration.lineThrough),
                ),
                const SizedBox(height: 2),

                Row(children: [
                  Text(
                    PriceConverter.convertPrice(widget.vehicle.tripHourly! ? widget.vehicle.hourlyPrice??0 : widget.vehicle.distancePrice??0, discount: discount, discountType: discountType),
                    style: robotoBold.copyWith (color: Theme.of(context).primaryColor),
                  ),

                  Text(widget.vehicle.tripHourly! ? ' /hr' : ' /km', style: robotoMedium.copyWith (fontSize: 12, color: const Color(0xFF039D55)))],
                )],
              ),

              /*isCartPage ? */CustomButton(
                buttonText: 'rent_this'.tr,
                width: 100, height: 40,
                onPressed: (){},
              )
                 /* : SizedBox(height: 30, child: Row(children: [

                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(padding: EdgeInsets.zero, backgroundColor: Colors.green, shape: const CircleBorder(),),
                  child: Text('-', style: robotoBold.copyWith(color: Colors.white, fontSize: 14,),),
                ),

                Text('3', style: robotoMedium.copyWith(fontSize: 16),),

                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(padding: EdgeInsets.zero, backgroundColor: Colors.green, shape: const CircleBorder(),),
                  child: Text('+', style: robotoBold.copyWith(color: Colors.white, fontSize: 14,),),
                )]),*/
            ]),
          ]),
        ),
      ),
    );
  }
}