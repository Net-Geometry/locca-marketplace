import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/features/texi_module_new/custom/custom_icon_layout.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/edit_trip_type.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/trip_vehicle_list_dialog.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/trip_location_card.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/vehicle_list.dart';

import '../../../util/dimensions.dart';
import '../../../util/styles.dart';
import '../custom/custom_vertical_dotted_line.dart';
import '../texi_module_repository/vehicle_repository.dart';

class TaxiCartScreen extends StatelessWidget {
  const TaxiCartScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final topCars = TopRatedCarRepository().getCarModel() ?? [];
    final vehicleList = VehicleListRepository().getVehicleList() ?? [];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: Icon(Icons.arrow_back_ios, size: Dimensions.fontSizeLarge), onPressed: () {},),
        title: Text('Cart', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge)),
        centerTitle: true,
      ),

      body: SingleChildScrollView(child: SafeArea(
        child: Padding(padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraLarge),
          child: Column(children: [

            //Trip Details
            Padding(padding: const EdgeInsets.only(top: 12, left: Dimensions.paddingSizeDefault, right: Dimensions.paddingSizeDefault),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                Text('Trip Details', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault)),

                GestureDetector(
                  onTap: () {},
                  child: Icon(Icons.edit, size: Dimensions.fontSizeExtraLarge, color: Theme.of(context).primaryColor),
                ),
              ]),
            ),
            const SizedBox(height: 8),

            const TripLocationCard(isTripInfo: false),
            const SizedBox(height: Dimensions.paddingSizeSmall),

            //pickup Now
            Container(height: 63,
              padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault, vertical: Dimensions.paddingSizeSmall),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.radiusDefault), border: Border.all(color: Colors.grey.shade100, width: 1),),
              child: Row(children: [
                Padding(padding: const EdgeInsets.only(right: Dimensions.paddingSizeSmall),
                  child: CustomIconLayout(height: 32, width: 32, icon: Icons.date_range_outlined, boxColor: Colors.grey.shade100, iconColor: Colors.grey.shade600, iconSize: Dimensions.fontSizeExtraLarge)
                ),
                const SizedBox(width: Dimensions.paddingSizeSmall),

                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('PickUp Now', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.black,)),
                    const SizedBox(height: 5),

                    Text('22 Aug 2024, 6:30 pm', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.grey.shade800),),
                  ]),
                ),
                GestureDetector(onTap: () {}, child: Icon(Icons.edit, size: Dimensions.fontSizeExtraLarge, color: Theme.of(context).primaryColor,),)
              ]),
            ),
            const SizedBox(height: Dimensions.paddingSizeSmall),

            //Rent type
            Container(height: 63,
              padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault, vertical: Dimensions.paddingSizeSmall),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.radiusDefault), border: Border.all(color: Colors.grey.shade100, width: 1),),
              child: Row(children: [

                Padding(padding: const EdgeInsets.only(right: Dimensions.paddingSizeSmall),
                  child: CustomIconLayout(height: 32, width: 32, icon: Icons.hourglass_empty_outlined, boxColor: Colors.grey.shade100, iconColor: Colors.grey.shade600, iconSize: Dimensions.fontSizeExtraLarge)
                ),
                const SizedBox(width: Dimensions.paddingSizeSmall),

                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Rent Type', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.black)),
                    const SizedBox(height: 5),

                    Text('Hourly (Estimated 5hr)', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.grey.shade800)),
                  ]),
                ),

                GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (BuildContext context) => const EditTripType(),
                      );
                      },
                    child: Icon(Icons.edit, size: Dimensions.fontSizeExtraLarge, color: Theme.of(context).primaryColor))
              ]),
            ),
            const SizedBox(height: 15),

            Align(alignment: Alignment.topLeft,
                child: Text('Selected Vehicle', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault))
            ),

            ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: TopRatedCarRepository.topCar.length,
              padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeDefault),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return VehicleList(topRatedCarsModel: topCars[index], vehicleListModel: vehicleList[index], isCartPage: false,);
              },
            ),

            InkWell(
                onTap: (){
                  showDialog(context: context,
                    builder: (BuildContext context) {
                      return const TripVehicleListDialog();
                    });
                },
                child: Text('Add More Vehicle +', style: robotoBold.copyWith(fontSize: 14, color: Color(0xFF039D55)),)
            ),
            const SizedBox(height: Dimensions.paddingSizeLarge),
          ]),
        ),
      )),

      bottomNavigationBar: BottomAppBar(height: 103,
        child: Container(
          padding: const EdgeInsets.only(right: Dimensions.paddingSizeExtraLarge, left: Dimensions.paddingSizeExtraLarge, top: 5),
          child: Column(children: [

            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('Estimated 5 hrs', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault)),
              Text('\$3,489.87', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeExtraLarge)),
            ]),

            Container(padding: const EdgeInsets.only(top: Dimensions.paddingSizeExtraSmall),
              child: ElevatedButton(
                onPressed: () {Get.toNamed('/texi-checkout');},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF039D55),
                  minimumSize: const Size(double.infinity, 40),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radiusSmall)),
                ),
                child: Text('Proceed to Checkout', style: robotoBold.copyWith(color: Colors.white, fontSize: Dimensions.fontSizeDefault)),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
