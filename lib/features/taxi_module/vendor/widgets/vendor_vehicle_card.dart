import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_image.dart';
import 'package:sixam_mart/common/widgets/custom_ink_well.dart';
import 'package:sixam_mart/features/taxi_module/domain/models/vehicle_model.dart';
import 'package:sixam_mart/features/taxi_module/vehicle_details_screen/vehicle_details_screen.dart';
import 'package:sixam_mart/features/taxi_module/vendor/domain/models/vendor_vehicles_model.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/util/dimensions.dart';

import '../../../../util/styles.dart';
import '../../widgets/featured_item.dart';

class VendorVehicleCard extends StatefulWidget {
  final Vehicles vehicle;

  const VendorVehicleCard({super.key, required this.vehicle});

  @override
  State<VendorVehicleCard> createState() => _VendorVehicleCardState();
}

class _VendorVehicleCardState extends State<VendorVehicleCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 12, left: 20, right: 20),
      height: 270,
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
        border: Border.all(color: Theme.of(context).disabledColor.withValues(alpha: 0.5), width: 0.5),
      ),
      child: CustomInkWell(
        onTap: () {
          Get.to(() => VehicleDetailsScreen(vehicleId: widget.vehicle.id));
        },
        radius: Dimensions.radiusDefault,
        padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(widget.vehicle.name ?? '', overflow: TextOverflow.ellipsis,
                  maxLines: 1, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault),
                ),

                Padding(
                  padding: const EdgeInsets.only(top: Dimensions.paddingSizeExtraSmall),
                  child: Text(widget.vehicle.provider?.name ?? '', maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: robotoRegular.copyWith(color: Theme.of(context).disabledColor, fontSize: Dimensions.fontSizeSmall),
                  ),
                )],
              ),
            ),

            if ((widget.vehicle.tripDistance == 1 && widget.vehicle.tripHourly == 0) ||
                (widget.vehicle.tripDistance == 1 && widget.vehicle.tripHourly == 1 &&
                    (widget.vehicle.distancePrice ?? 0) > (widget.vehicle.hourlyPrice ?? 0)))
            RichText(text: TextSpan(children: <TextSpan>[
              TextSpan(text: PriceConverter.convertPrice(widget.vehicle.distancePrice), style: robotoBold.copyWith(color: Theme.of(context).primaryColor)),
              TextSpan(text: ' /km', style: robotoRegular.copyWith(fontSize: 12, color: Theme.of(context).primaryColor)),
            ])),

            if ((widget.vehicle.tripHourly == 1 && widget.vehicle.tripDistance == 0) ||
                (widget.vehicle.tripDistance == 1 && widget.vehicle.tripHourly == 1 &&
                    (widget.vehicle.hourlyPrice ?? 0) > (widget.vehicle.distancePrice ?? 0)))
              RichText(text: TextSpan(children: <TextSpan>[
                TextSpan(text: PriceConverter.convertPrice(widget.vehicle.hourlyPrice), style: robotoBold.copyWith(color: Theme.of(context).primaryColor)),
                TextSpan(text: ' /hr', style: robotoRegular.copyWith(fontSize: 12, color: Theme.of(context).primaryColor)),
              ])),

          ]),

          Expanded(
            child: Container(
              margin: const EdgeInsets.only(top: 12),
              child: ClipRRect(borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                child: Stack(children: [

                  CustomImage(fit: BoxFit.cover, width: double.infinity, image: widget.vehicle.thumbnailFullUrl ?? ''),

                  Positioned(top: 10, right: 0,
                    child: Container(width: 47, height: 20,
                      decoration: BoxDecoration(color: Colors.red[400], borderRadius: const BorderRadius.only(topLeft: Radius.circular(5), bottomLeft: Radius.circular(5),),),
                      child: Center(
                        child: Text('-${widget.vehicle.discountPrice ?? ''}', style: robotoBold.copyWith(color: Colors.white, fontSize: Dimensions.fontSizeSmall)),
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
                FeatureItem(icon: Icons.star, text: widget.vehicle.avgRating?.toStringAsFixed(2)??'', iconColor: Colors.amber,),
                const SizedBox(width: 16),

                FeatureItem(icon: Icons.ac_unit, text: '${widget.vehicle.airCondition}', iconColor: Colors.grey),
                const SizedBox(width: 16),

                FeatureItem(icon: Icons.time_to_leave, text: widget.vehicle.type ?? '', iconColor: Colors.grey),
                const SizedBox(width: 16),

                FeatureItem(icon: Icons.people_alt_outlined, text: '${widget.vehicle.seatingCapacity ?? ''} seats', iconColor: Colors.grey),
                const SizedBox(width: 16),

                FeatureItem(icon: Icons.call_split_rounded, text: widget.vehicle.transmissionType ?? '', iconColor: Colors.grey)],
              ),
            ),
          ),

        ]),
      ),
    );
  }
}