import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_button.dart';
import 'package:sixam_mart/common/widgets/custom_ink_well.dart';
import 'package:sixam_mart/features/texi_module_new/domain/models/vehicle_model.dart';
import 'package:sixam_mart/features/texi_module_new/screens/vehicle_details_screen.dart';
import 'package:sixam_mart/features/texi_module_new/texi_module_repository/vehicle_repository.dart';
import 'package:sixam_mart/util/dimensions.dart';
import '../../../../../util/styles.dart';
import 'featured_item.dart';

class VehicleCard extends StatefulWidget {
  final TopRatedCarsModel topRatedCarsModel;
  const VehicleCard({super.key, required this.topRatedCarsModel});

  @override
  State<VehicleCard> createState() => _VehicleCardState();
}

class _VehicleCardState extends State<VehicleCard> {
  bool isInfoExpanded = false;

  @override
  Widget build(BuildContext context) {
    final vehicleListModel = VehicleListRepository().getVehicleList();
    return Container(
      margin: const EdgeInsets.only(top: 12),
      height: 320,
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Theme.of(context).disabledColor.withOpacity(0.5), width: 0.5),
      ),
      // constraints: const BoxConstraints(minWidth: 50,),
      child: CustomInkWell(
        onTap: () {
          Get.to(() => const VehicleDetailsScreen());
        },
        radius: Dimensions.radiusDefault,
        child: Padding(
          padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
          child: Column(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Padding(padding: const EdgeInsets.only(bottom: 4),
                  child: SizedBox(width: double.infinity,
                    child: Text('${widget.topRatedCarsModel.companyName}', style: robotoRegular.copyWith(color: Colors.grey, fontSize: 10,), textAlign: TextAlign.left,),
                  ),
                ),

                SizedBox(width: double.infinity,
                  child: Text('${widget.topRatedCarsModel.carName}', style: robotoMedium.copyWith(fontSize: 14, fontWeight: FontWeight.bold,), textAlign: TextAlign.left,),
                )]
              ),
            ),
            const SizedBox(height: 5),

            SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(children: [

              FeatureItem(icon: Icons.star, text: '${widget.topRatedCarsModel.rating}', iconColor: Colors.amber),
              const SizedBox(width: 16),

              FeatureItem(icon: Icons.ac_unit, text: '${widget.topRatedCarsModel.hasAC}', iconColor: Colors.grey),
              const SizedBox(width: 16),

              FeatureItem(icon: Icons.time_to_leave, text: '${widget.topRatedCarsModel.carType}', iconColor: Colors.grey),
              const SizedBox(width: 16),

              FeatureItem(icon: Icons.people_alt_outlined, text: '${widget.topRatedCarsModel.seats} seats', iconColor: Colors.grey),
              const SizedBox(width: 16),

              FeatureItem(icon: Icons.call_split_rounded, text: '${vehicleListModel[0].gear}', iconColor: Colors.grey),

            ]),
            ),

            Container(
              height: 145, margin: const EdgeInsets.only(top: 12),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(5.00),
                image: DecorationImage(image: AssetImage('${widget.topRatedCarsModel.image}'), fit: BoxFit.cover,),
              ),
              child: Stack(children: [

                Positioned(
                  top: 10, left: 0,
                  child: Container(width: 47, height: 18,
                    decoration: BoxDecoration(color: Colors.red[400], borderRadius: const BorderRadius.only(topRight:Radius.circular(5), bottomRight: Radius.circular(5)),),
                    child: Center(
                      child: Text('-${widget.topRatedCarsModel.discountPercentage} %', style: robotoBold.copyWith(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),),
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
            ),
            const SizedBox(height: 10),

            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                Text('\$ ${vehicleListModel[0].prev_price}', style: robotoRegular.copyWith (fontSize: 12, color: Colors.grey, decoration: TextDecoration.lineThrough,),),
                const SizedBox(width: 2),

                Row(children: [
                  Text('\$ ${vehicleListModel[0].current_price}', style: robotoBold.copyWith (fontSize: 16, color: const Color(0xFF039D55),),),

                  Text(' /hr', style: robotoMedium.copyWith (fontSize: 12, color: const Color(0xFF039D55)))],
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