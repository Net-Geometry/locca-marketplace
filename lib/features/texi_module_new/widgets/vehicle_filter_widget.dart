import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_button.dart';
import 'package:sixam_mart/common/widgets/custom_ink_well.dart';
import 'package:sixam_mart/features/texi_module_new/controller/taxi_location_controller.dart';
import 'package:sixam_mart/features/texi_module_new/custom/taxi_common_button.dart';
import 'package:sixam_mart/features/texi_module_new/texi_module_repository/vehicle_repository.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';


class VehicleFilterWidget extends StatelessWidget {

  const VehicleFilterWidget({super.key});

  @override
  Widget build(BuildContext context) {

    final carBrands = VehicleListRepository().getVehicleList();

    List<String> vehicleType = ['zip', 'Luxury', 'Suv', 'Sedan', 'Limousine'];
    List<String> totalSeats = ['2 Seats', '4 Seats', '3 Seats', '2 Seats', '1 Seats'];
    List<String> colling = ['Air Conditioned','Non Air Conditioned'];

    return Container(
      constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.7),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(15.0), topRight: Radius.circular(15.0)),
      ),
      padding: const EdgeInsets.only(top: 10),
      child: Column(
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const SizedBox(width: 20),

            Container(
              width: 33, height: 4.0, decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(23.0)),
            ),

            Container(
              padding: const EdgeInsets.only(right: 10),
              alignment: Alignment.centerRight,
              child: InkWell(
                onTap: () => Get.back(),
                child: Icon(Icons.close, size: 24, color: Colors.grey[300]),
              ),
            ),

          ]),

          Flexible(child: SingleChildScrollView(
            child: GetBuilder<TaxiLocationController>(
              builder: (taxiLocationController) {
                return Column(mainAxisSize: MainAxisSize.min, children: [

                  Padding(padding: const EdgeInsets.only(bottom: 10, top: 20),
                    child: Text('filter_by'.tr, style: robotoMedium.copyWith(fontSize: 16.0, color: Theme.of(context).primaryColor)),
                  ),

                  Padding(padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                      Text('price_range'.tr, style: robotoBold.copyWith(fontSize: 14),),
                      const SizedBox(height: 14),

                      Container(
                        margin: const EdgeInsets.only(bottom: 5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey.shade100, width: 1),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeExtraSmall),
                        child: Row( mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [

                          RichText(text: TextSpan(children: <TextSpan>[
                            TextSpan(text: '\$50', style: robotoRegular.copyWith(color: Colors.black, fontSize: 14)),
                            TextSpan(text: '/hr', style: robotoRegular.copyWith(color: Colors.grey.shade600, fontSize: 14))])
                          ),

                          Container(width: 1, height: 23, color: const Color(0xFFCFD6E4),),

                          RichText(text: TextSpan(children: <TextSpan>[
                            TextSpan(text: '\$150', style: robotoRegular.copyWith(color: Colors.black, fontSize: 14)),
                            TextSpan(text: '/hr', style: robotoRegular.copyWith(color: Colors.grey.shade600, fontSize: 14))])
                          )],
                        ),
                      ),

                      //RangeSlider
                      // const CustomSlider(),

                      RangeSlider(
                        values: RangeValues(40, 100),
                        max: 200,
                        min: 0,
                        divisions: 200,
                        activeColor: Theme.of(context).primaryColor,
                        inactiveColor: Theme.of(context).primaryColor.withOpacity(0.3),
                        // labels: RangeLabels(searchController.lowerValue.toString(), searchController.upperValue.toString()),
                        onChanged: (RangeValues rangeValues) {
                          print('=======range: $rangeValues');
                          // searchController.setLowerAndUpperValue(rangeValues.start, rangeValues.end);
                        },
                      ),

                      Text('brands'.tr, style: robotoBold.copyWith(fontSize: 14),),
                      const SizedBox(height: 10),

                      SizedBox(
                        height: 65,
                        child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: carBrands.length,
                            padding: const EdgeInsets.only(bottom: 2),
                            itemBuilder: (context, index) {
                              bool selected = index == taxiLocationController.filterBrandIndex;
                              return Padding(
                                padding: const EdgeInsets.only(right: Dimensions.paddingSizeSmall),
                                child: CustomInkWell(
                                  onTap: () {
                                    taxiLocationController.selectFilterBrand(index);
                                  },
                                  radius: Dimensions.radiusDefault,
                                  child: Stack(children: [
                                    Container(
                                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey, width: 0.2)),
                                      padding: const EdgeInsets.all(10.0),
                                      child: Image(image: AssetImage(carBrands[index].carLogo ?? '')),
                                    ),

                                    selected ? Positioned(
                                      right: 2, top: 2,
                                      child: Image.asset(Images.checkMark, height: 14, width: 14),
                                    ) : const SizedBox(),

                                  ]),
                                ),
                              );
                            }
                        ),
                      ),
                      const SizedBox(height: Dimensions.paddingSizeDefault),

                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Text('vehicle_type'.tr, style: robotoBold.copyWith(fontSize: 14)),
                      ),

                      SizedBox(
                        height: 30,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: vehicleType.length,

                          itemBuilder: (context, index) {
                            bool selected = index == taxiLocationController.filterVehicleTypeIndex;
                            return Padding(
                              padding: const EdgeInsets.only(right: Dimensions.paddingSizeSmall),
                              child: CustomInkWell(
                                onTap: (){
                                  taxiLocationController.selectVehicleType(index);
                                },
                                radius: 5,
                                child: Stack(children: [

                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      border: Border.all(color: Colors.grey.shade400, width: selected ? 0.7 : 0.2),
                                    ),
                                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                                    child: Text(vehicleType[index], style: robotoRegular.copyWith(fontSize: 12, fontWeight: selected ? FontWeight.bold : FontWeight.normal)),
                                  ),

                                  if (selected)
                                    Positioned(
                                      right: 0.1, top: 0.1,
                                      child: Image.asset(Images.checkMark, height: 14, width: 14),
                                    ),
                                ]),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: Dimensions.paddingSizeDefault),

                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Text('seats'.tr, style: robotoBold.copyWith(fontSize: 14)),
                      ),

                      SizedBox(
                        height: 30,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: totalSeats.length,
                          itemBuilder: (context, index) {
                            bool selected = index == taxiLocationController.filterSeatIndex;
                            return Padding(
                              padding: const EdgeInsets.only(right: Dimensions.paddingSizeSmall),
                              child: CustomInkWell(
                                onTap: (){
                                  taxiLocationController.selectSeat(index);
                                },
                                radius: 5,
                                child: Stack(children: [

                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      border: Border.all(color: Colors.grey.shade400, width: selected ? 0.7 : 0.2),
                                    ),
                                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                                    child: Text(totalSeats[index], style: robotoRegular.copyWith(fontSize: 12, fontWeight: selected ? FontWeight.bold : FontWeight.normal)),
                                  ),

                                  if (selected)
                                    Positioned(
                                      right: 0.1, top: 0.1,
                                      child: Image.asset(Images.checkMark, height: 14, width: 14),
                                    ),
                                ]),
                              ),
                            );

                          },
                        ),
                      ),
                      const SizedBox(height: Dimensions.paddingSizeDefault),

                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Text('colling'.tr, style: robotoBold.copyWith(fontSize: 14)),
                      ),

                      SizedBox(
                        height: 30,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: colling.length,
                          itemBuilder: (context, index) {
                            bool selected = index == taxiLocationController.filterColling;
                            return Padding(
                              padding: const EdgeInsets.only(right: Dimensions.paddingSizeSmall),
                              child: CustomInkWell(
                                onTap: (){
                                  taxiLocationController.selectColling(index);
                                },
                                radius: 5,
                                child: Stack(children: [

                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      border: Border.all(color: Colors.grey.shade400, width: selected ? 0.7 : 0.2),
                                    ),
                                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                                    child: Text(colling[index], style: robotoRegular.copyWith(fontSize: 12, fontWeight: selected ? FontWeight.bold : FontWeight.normal)),
                                  ),

                                  if (selected)
                                    Positioned(
                                      right: 0.1, top: 0.1,
                                      child: Image.asset(Images.checkMark, height: 14, width: 14),
                                    ),
                                ]),
                              ),
                            );

                          },
                        ),
                      ),
                      const SizedBox(height: Dimensions.paddingSizeLarge),

                    ]),
                  ),
                ]);
              }
            ),
          ),
          ),

          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              boxShadow: [BoxShadow(color: Theme.of(context).disabledColor.withOpacity(0.5), blurRadius: 10)],
            ),
            padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall, vertical: Dimensions.paddingSizeSmall),
            child: SafeArea(
              child: CustomButton(
                buttonText: 'apply_filter'.tr, height: 40,
                onPressed: () => Get.back(),
              ),
            ),
          )
          // Padding(padding: const EdgeInsets.all(16),
          //   child: TaxiCommonButton(label: 'Apply Filter', color: Theme.of(context).primaryColor, onPressed: () {Get.toNamed('/vehicle-details');}, minHeight: 40,minWidth: double.infinity,)
          // ),
        ],
      ),
    );
  }
}