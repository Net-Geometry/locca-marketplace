import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_app_bar.dart';
import 'package:sixam_mart/features/address/domain/models/address_model.dart';
import 'package:sixam_mart/features/texi_module_new/select_vehicle_screen/search_vehicle_screen.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/trip_from_to_card.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/vehicle_card.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/vehicle_filter_widget.dart';
import 'package:sixam_mart/features/texi_module_new/texi_module_repository/vehicle_repository.dart';
import '../../../util/dimensions.dart';
import '../../../util/styles.dart';
import '../custom/taxi_common_button.dart';

class SelectVehicleScreen extends StatefulWidget {
  final AddressModel? fromAddress;
  final AddressModel? toAddress;
  const SelectVehicleScreen({super.key, required this.fromAddress, required this.toAddress});

  @override
  State<SelectVehicleScreen> createState() => _SelectVehicleScreenState();
}

class _SelectVehicleScreenState extends State<SelectVehicleScreen> {
  String searchName = '';

  @override
  Widget build(BuildContext context) {
    final topCars = TopRatedCarRepository().getCarModel();

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Get.back(),
        ),
        title: Text('select_vehicle'.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge)),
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

            const SizedBox(height: Dimensions.paddingSizeLarge),
            //trip info
            TripFromToCard(fromAddress: widget.fromAddress!, toAddress: widget.toAddress!, showTitle: true),
            const SizedBox(height: Dimensions.paddingSizeLarge),

            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('vehicle_list'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault)),

              Row(children: [
                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                    border: Border.all(color: Theme.of(context).disabledColor, width: 1),
                  ),
                  padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                  child: GestureDetector(
                    onTap: () {
                      Get.to(const SearchVehicleScreen())?.then((value) {
                        if(value != null) {
                          setState(() {
                            searchName = value;
                          });
                        }
                      });
                    },
                    child: Icon(Icons.search, size: Dimensions.fontSizeExtraLarge, color: Colors.grey,),
                  ),
                ),
                const SizedBox(width: Dimensions.paddingSizeSmall),

                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                    border: Border.all(color: Theme.of(context).primaryColor, width: 1),
                  ),
                  padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                  child: InkWell(
                    onTap: () {
                      Get.bottomSheet(
                        const VehicleFilterWidget(),
                        backgroundColor: Colors.transparent, isScrollControlled: true,
                      );
                      // showModalBottomSheet(
                      //   context: context,
                      //   isScrollControlled: true,
                      //   shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(Dimensions.radiusLarge), topRight: Radius.circular(Dimensions.radiusLarge))),
                      //   builder: (BuildContext context) => const VehicleFilterBottomSheet(),
                      // );
                    },
                    child: Icon(Icons.filter_list_outlined, size: Dimensions.fontSizeExtraLarge, color: Theme.of(context).primaryColor),
                  ),
                )
              ])
            ]),
            const SizedBox(height: 12),

            //search found heading
            searchName.isNotEmpty ? Container(
              margin: const EdgeInsets.only(bottom: 3),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 1))],
              ),
              padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                RichText(text: TextSpan(children: <TextSpan>[

                  TextSpan(text: '5', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.black)),

                  TextSpan(text: ' result found for ', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.grey)),

                  TextSpan(text: searchName, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.black))

                ])),

                InkWell(
                  onTap: (){
                    setState(() {
                      searchName = '';
                    });
                  },
                  child: Icon(Icons.close, size: Dimensions.fontSizeExtraLarge, color: Colors.grey),
                ),
              ]),
            ) : const SizedBox(),

            ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: TopRatedCarRepository.topCar.length,
              padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeDefault),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return VehicleCard(topRatedCarsModel: topCars[index],);
                },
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
