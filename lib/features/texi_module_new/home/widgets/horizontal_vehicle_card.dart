import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/add_favourite_view.dart';
import 'package:sixam_mart/common/widgets/custom_image.dart';
import 'package:sixam_mart/common/widgets/custom_ink_well.dart';
import 'package:sixam_mart/common/widgets/discount_tag.dart';
import 'package:sixam_mart/features/texi_module_new/common/widgets/taxi_add_favourite_view.dart';
import 'package:sixam_mart/features/texi_module_new/home/controllers/taxi_home_controller.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/vehicle_details_model.dart';
import 'package:sixam_mart/features/texi_module_new/screens/vehicle_details_screen.dart';
import 'package:sixam_mart/features/texi_module_new/vendor/screens/vendor_detail_screen.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/featured_item.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';

class HorizontalVehicleCard extends StatefulWidget {
  final VehicleModel vehicleModel;
  final TaxiHomeController taxiHomeController;
  // final VehicleModel vehicle;

  const HorizontalVehicleCard({super.key, required this.vehicleModel, required this.taxiHomeController});

  @override
  State<HorizontalVehicleCard> createState() => _HorizontalVehicleCardState();
}

class _HorizontalVehicleCardState extends State<HorizontalVehicleCard> {
  bool isInfoExpanded = false;

  @override
  Widget build(BuildContext context) {

    double discount = widget.vehicleModel.discountPrice ?? 0;
    String discountType = widget.vehicleModel.discountType ?? 'percent';

    return Container(
        width: 240,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
          border: Border.all(color: Theme.of(context).disabledColor.withOpacity(0.5), width: 0.5),
        ),
        child: CustomInkWell(
          onTap: ()=> Get.to(() => VehicleDetailsScreen(vehicleId: widget.vehicleModel.id)),
          radius: Dimensions.radiusDefault,
          padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
          child: Column(children: [

            Stack(children: [
              Container(
                width: 230, height: 105,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(5.00),
                  image: DecorationImage(image: NetworkImage('${widget.vehicleModel.imagesFullUrl}'), fit: BoxFit.cover,),
                ),
                child: CustomImage(image: widget.vehicleModel.thumbnailFullUrl??''),
              ),

              DiscountTag(
                discount: discount, discountType: discountType,
                freeDelivery: false, isFloating: false,
              ),

              // Positioned(
              //   top: 10, left: 0,
              //   child: Container(width: 47, height: 18,
              //     decoration: BoxDecoration(color: Colors.red[400], borderRadius: const BorderRadius.only(topRight:Radius.circular(5), bottomRight: Radius.circular(5)),),
              //     child: Center(
              //       child: Text('-${widget.vehicleModel.discountPercentage}', style: robotoBold.copyWith(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),),
              //     ),
              //
              //   ),
              // ),

              // Positioned(
              //   right: 8, top: 8,
              //   child: InkWell(
              //     onTap: (){},
              //     child: Icon(Icons.favorite_border, color: Theme.of(context).primaryColor,size: Dimensions.fontSizeOverLarge)
              //   )
              // ),

              TaxiAddFavouriteView(
                right: 8, top: 8,
                vehicle: widget.vehicleModel,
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
                      '${'same_vehicle'.tr} ${widget.vehicleModel.vehicleIdentitiesCount??0} ${'quantity_available'.tr}',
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
            const SizedBox(height: 10),

            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SizedBox(
                width: double.infinity,
                child: Text('${widget.vehicleModel.name}', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeSmall), textAlign: TextAlign.left,),
              ),

              CustomInkWell(
                onTap: (){
                  Get.to(()=> const VendorDetailScreen());
                },
                child: Padding(
                  padding: const EdgeInsets.only(top: 4, bottom: 4),
                  child: SizedBox(
                    width: double.infinity,
                    child: Text('${widget.vehicleModel.provider!.name}', style: robotoRegular.copyWith(color: Theme.of(context).disabledColor, fontSize: 10,), textAlign: TextAlign.left,),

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

                  FeatureItem(icon: Icons.star, text: '${widget.vehicleModel.avgRating}', iconColor: Colors.amber),
                  const SizedBox(width: 16),

                  widget.vehicleModel.airCondition! ? const FeatureItem(icon: Icons.ac_unit, text: 'AC', iconColor: Colors.grey) : const SizedBox(),
                  SizedBox(width: widget.vehicleModel.airCondition! ? Dimensions.paddingSizeDefault : 0),

                  FeatureItem(icon: Icons.time_to_leave, text: '${widget.vehicleModel.type}', iconColor: Colors.grey),
                  const SizedBox(width: 16),

                  FeatureItem(icon: Icons.people_alt_outlined, text: '${widget.vehicleModel.seatingCapacity} ${"seats".tr}', iconColor: Colors.grey),
                ]),
              ),
            ),
          ]),
        )
    );
  }
}
