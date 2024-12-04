import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/vehicle_filter_bottomsheet.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/vehicle_list.dart';
import 'package:sixam_mart/features/texi_module_new/texi_module_repository/vehicle_repository.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/trip_location_card.dart';
import '../../../util/dimensions.dart';
import '../../../util/styles.dart';
import '../custom/taxi_common_button.dart';

class SelectVehicleScreen extends StatelessWidget {
  const SelectVehicleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final topCars = TopRatedCarRepository().getCarModel() ?? [];
    final vehicleList = VehicleListRepository().getVehicleList() ?? [];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: Icon(Icons.arrow_back_ios, size: Dimensions.fontSizeLarge), onPressed: () {},),
        title: Text('Select Vehicle', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge)),
        centerTitle: true,
        actions: [Stack(children: [

          IconButton(icon: const Icon(Icons.car_crash, size: 20), onPressed: () {Get.toNamed('/cart-vehicle');}),

          Positioned(right: 7, top: 7,
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(color: Theme.of(context).primaryColor, borderRadius: BorderRadius.circular(50)),
              constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
              child: Text('2', style: robotoMedium.copyWith(color: Colors.white, fontSize: Dimensions.fontSizeExtraSmall), textAlign: TextAlign.center,),
            ),
          ),
        ])],
      ),

      body: SingleChildScrollView(child: SafeArea(
        child: Padding(padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
          child: Column(children: [

            //trip info
            const TripLocationCard(isTripInfo: true),
            const SizedBox(height: Dimensions.paddingSizeDefault),

            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('Vehicle List', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault)),

              Row(children: [
                Container(height: Dimensions.paddingSizeExtremeLarge, width: Dimensions.paddingSizeExtremeLarge,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.radiusSmall), border: Border.all(color: Colors.grey.shade300, width: 1)),
                  child: GestureDetector(
                    onTap: () {Get.toNamed('/search-vehicle');},
                    child: Icon(Icons.search, size: Dimensions.fontSizeExtraLarge, color: Colors.grey,),
                  ),
                ),
                const SizedBox(width: Dimensions.paddingSizeSmall),

                Container(height: Dimensions.paddingSizeExtremeLarge, width: Dimensions.paddingSizeExtremeLarge,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.radiusSmall), border: Border.all(color: Theme.of(context).primaryColor, width: 1)),
                  child: GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(Dimensions.radiusLarge), topRight: Radius.circular(Dimensions.radiusLarge))),
                        builder: (BuildContext context) => const VehicleFilterBottomSheet(),
                      );
                    },
                    child: Icon(Icons.filter_list_outlined, size: Dimensions.fontSizeExtraLarge, color: Theme.of(context).primaryColor),
                  ),
                )
              ])
            ]),
            const SizedBox(height: 12),

            //search found heading
            Container(height: 36,
              margin: const EdgeInsets.only(bottom: 3),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 1))],
              ),
              child: Padding(padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                  RichText(text: TextSpan(children: <TextSpan>[

                    TextSpan(text: '5', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.black)),

                    TextSpan(text: ' result found for ', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.grey)),

                    TextSpan(text: 'Toyota', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.black))

                  ])),

                  Icon(Icons.close, size: Dimensions.fontSizeExtraLarge, color: Colors.grey)
                ]),
              ),
            ),

            ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: TopRatedCarRepository.topCar.length,
              padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeDefault),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return VehicleList(topRatedCarsModel: topCars[index], vehicleListModel: vehicleList[index], isCartPage: true,);},
            )
          ]),
        ),
      )),

      bottomNavigationBar: BottomAppBar(height: 72,
        child: Container(padding: const EdgeInsets.only(right: Dimensions.paddingSizeExtraLarge, left: Dimensions.paddingSizeExtraLarge, top: Dimensions.paddingSizeExtraSmall),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('2 Vehicle Selected', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault, color: const Color(0xFF313F38))),

            TaxiCommonButton(label: 'View Cart', color: Theme.of(context).primaryColor, onPressed: (){Get.toNamed('/cart-vehicle');}, minWidth: 150, minHeight: 40)
          ]),
        ),
      ),
    );
  }
}
