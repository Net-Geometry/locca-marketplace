import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_app_bar.dart';
import 'package:sixam_mart/common/widgets/custom_button.dart';
import 'package:sixam_mart/features/texi_module_new/custom/taxi_common_button.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/vehicle_details_banner.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/vehicle_grid_item.dart';
import 'package:sixam_mart/util/dimensions.dart';

import '../../../util/images.dart';
import '../../../util/styles.dart';
import '../widgets/trip_type_card.dart';
import '../texi_module_repository/vehicle_repository.dart';

class VehicleDetailsScreen extends StatelessWidget {
  const VehicleDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: CustomAppBar(title: 'vehicle_details'.tr),

      body: Column(children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

              const VehicleDetailsBanner(),
              const SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Container(
                    margin: const EdgeInsets.only(top: 12),
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.shade200, width: 1)),

                    child: Column(children: [

                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                        Text('Mercedes-Benz S500', style: robotoBold),

                        Container(
                          padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(7), border: Border.all(color: Colors.grey.shade100, width: 1), color: Colors.grey.shade100),
                          child: Row(children: [

                            Text('similar_vehicle'.tr, style: robotoRegular.copyWith(fontSize: 10, color: Colors.grey.shade600)),
                            const SizedBox(width: 5),

                            Container(
                              decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.grey.shade100, width: 1), color: Colors.white),
                              child: Padding(padding: const EdgeInsets.all(5.0),
                                child: Text('05', style: robotoMedium.copyWith(fontSize: 14)),
                              )
                            ),
                          ]),
                        ),
                      ]),

                      Padding(
                        padding: const EdgeInsets.only(top: Dimensions.paddingSizeSmall, bottom: Dimensions.paddingSizeDefault),
                        child: Text('Lorem ipsum dolor sit amet, consectetur adipiscing elit. Aenean ut sapien id ex pretium feugiat. Sed a orci accumsan, mollis eros vitae, porttitor ex.',
                          style: robotoRegular.copyWith(fontSize: 12, color: Colors.grey.shade700),
                        ),
                      ),

                      GridView.builder(
                        shrinkWrap: true,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          mainAxisSpacing: 8,
                          crossAxisSpacing: 8,
                          childAspectRatio: 3,
                        ),
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: VehicleDetailsRepository.vehicle_list.length,
                        itemBuilder: (context, index) {
                          final vehicle = VehicleDetailsRepository.vehicle_list[index];
                          return VehicleGridItem(
                            label: vehicle.featureName ?? '',
                            assetImage: vehicle.image,
                          );},
                      ),
                    ])
                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 19, bottom: 10),
                    child: Text("trip_type".tr, style: robotoBold.copyWith(fontSize: 14)),
                  ),

                  //Trip Type
                  const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                    Expanded(child: TripTypeCard(
                      tripType: 'hourly', amount: '345', fareType: ' /hr', indicatorIcon: Icons.radio_button_checked,
                      isVehicleDetailScene: false, isClockIcon: false, fromVehicleDetails: true,
                    )),
                    SizedBox(width: Dimensions.paddingSizeDefault),

                    Expanded(child: TripTypeCard(
                      tripType: 'distance_wise', amount: '45', fareType: ' /km', indicatorIcon: Icons.radio_button_off,
                      isVehicleDetailScene: false, isClockIcon: false, fromVehicleDetails: true,
                    )),
                  ]),


                  Padding(padding: const EdgeInsets.only(top: 19, bottom: 10),
                    child: Text("Vendor", style: robotoBold.copyWith(fontSize: 14)),
                  ),

                  //provider
                  InkWell(
                    onTap: () {Get.toNamed('/vehicle-provider-details');},
                    child: Container(height: 85,
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.shade200, width: 1)),
                      child: Row(children: [

                        Container(height: 55,
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(50), border: Border.all(color: Colors.grey.shade200, width: 1)),
                          child: ClipRRect(borderRadius: BorderRadius.circular(50), child: Image.asset(Images.bmwLogo)),
                        ),
                        const SizedBox(width: 10),

                        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                          Padding(padding: const EdgeInsets.only(top:20),
                            child: Text('ABC rent a car', style: robotoBold.copyWith(fontSize: 12, color: Colors.grey.shade800)),
                          ),

                          Padding(padding: const EdgeInsets.symmetric(vertical: 7),
                            child: RichText(text: TextSpan(children: <InlineSpan>[const WidgetSpan(child: Icon(Icons.star, color: Colors.amber, size: 12)),

                              TextSpan(text: ' 4.5 ', style: robotoRegular.copyWith(fontSize: 12, color: Colors.grey.shade700)),

                              TextSpan(text: '(25+)', style: robotoRegular.copyWith(fontSize: 12, color: Colors.grey.shade700))
                            ])),
                          )
                        ])
                      ]),
                    ),
                  ),


                  const SizedBox(height: 15),
                ]),
              ),

            ]),
          ),
        ),

        Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            boxShadow: [BoxShadow(color: Theme.of(context).disabledColor.withOpacity(0.5), blurRadius: 10)],
          ),
          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall, vertical: Dimensions.paddingSizeSmall),
          child: Column(children: [

            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

              Text('Estimated 5 hrs', style: robotoRegular.copyWith(fontSize: 14),),

              Text('\$3,489.87', style: robotoBold.copyWith(fontSize: 18))
            ]),
            const SizedBox(height: Dimensions.paddingSizeSmall),

            SafeArea(child: CustomButton(buttonText: 'rent_this_vehicle'.tr, onPressed: (){})),

          ]),
        ),

      ]),

      // bottomNavigationBar: BottomAppBar(height: 200,
      //   child: Container(padding: const EdgeInsets.only(right: 26, left: 26, top: 5),
      //     child: Column(children: [
      //       Column(children: [
      //
      //         Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      //
      //           Text('Estimated 5 hrs', style: robotoRegular.copyWith(fontSize: 14),),
      //
      //           Text('\$3,489.87', style: robotoBold.copyWith(fontSize: 18))
      //         ]),
      //
      //         CustomButton(buttonText: 'rent_this_vehicle'.tr, onPressed: (){}),
      //
      //       ]),
      //
      //       //After click Rent
      //       // Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      //       //
      //       //   Row(children: [
      //       //
      //       //     Container(
      //       //       decoration: BoxDecoration(borderRadius: BorderRadius.circular(50),border: Border.all(color: Colors.grey.shade400)),
      //       //       child: Icon(Icons.remove, color: Colors.grey.shade400, size: 30,),
      //       //     ),
      //       //
      //       //     Padding(padding: const EdgeInsets.symmetric(horizontal: 15),
      //       //       child: Text('1', style: robotoMedium.copyWith(fontSize: 16)),
      //       //     ),
      //       //
      //       //     Container(
      //       //       decoration: BoxDecoration(borderRadius: BorderRadius.circular(50),border: Border.all(color: Colors.grey.shade400)),
      //       //       child: Icon(Icons.remove, color: Colors.grey.shade400, size: 30,),
      //       //     ),
      //       //   ]),
      //       //
      //       //   TaxiCommonButton(label: 'Rent This Vehicle', color: Theme.of(context).primaryColor, onPressed: (){}, minWidth: 220, minHeight: 40)
      //       // ]),
      //       //
      //       // //After Vehicle added successfully
      //       // Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      //       //
      //       //   Text('Vehicle Added Successfully', style: robotoRegular.copyWith(fontSize: 14, color: const Color(0xFF313F38))),
      //       //
      //       //   TaxiCommonButton(label: 'View Cart', color: Theme.of(context).primaryColor, onPressed: (){}, minWidth: 150, minHeight: 40)
      //       // ])
      //     ]),
      //   ),
      // ),
    );
  }
}
