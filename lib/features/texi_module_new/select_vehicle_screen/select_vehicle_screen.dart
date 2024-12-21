import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_button.dart';
import 'package:sixam_mart/common/widgets/paginated_list_view.dart';
import 'package:sixam_mart/features/address/domain/models/address_model.dart';
import 'package:sixam_mart/features/texi_module_new/home/controllers/taxi_home_controller.dart';
import 'package:sixam_mart/features/texi_module_new/select_vehicle_screen/search_vehicle_screen.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_cart_screen/taxi_cart_screen.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/trip_from_to_card.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/vehicle_card.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/vehicle_filter_widget.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';

class SelectVehicleScreen extends StatefulWidget {
  final AddressModel? fromAddress;
  final AddressModel? toAddress;
  const SelectVehicleScreen({super.key, required this.fromAddress, required this.toAddress});

  @override
  State<SelectVehicleScreen> createState() => _SelectVehicleScreenState();
}

class _SelectVehicleScreenState extends State<SelectVehicleScreen> {
  String searchName = '';
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    Get.find<TaxiHomeController>().getSelectedCars(offset: 1, name: null);
  }

  @override
  Widget build(BuildContext context) {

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

      body: GetBuilder<TaxiHomeController>(
        builder: (taxiHomeController) {
          return Column(children: [

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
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
                            Get.to(()=> const SearchVehicleScreen())?.then((value) async {
                              if(value != null) {
                                setState(() {
                                  searchName = value;
                                });
                                await taxiHomeController.getSelectedCars(offset: 1, name: searchName);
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

                        TextSpan(text: '${taxiHomeController.selectedCarsModel?.totalSize??0} ', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.black)),

                        TextSpan(text: 'result_found_for'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.grey)),

                        TextSpan(text: ' $searchName', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.black))

                      ])),

                      InkWell(
                        onTap: () async {
                          setState(() {
                            searchName = '';
                          });
                          await taxiHomeController.getSelectedCars(offset: 1, name: null);
                        },
                        child: Icon(Icons.close, size: Dimensions.fontSizeExtraLarge, color: Colors.grey),
                      ),
                    ]),
                  ) : const SizedBox(),

                  taxiHomeController.selectedCarsModel != null ? taxiHomeController.selectedCarsModel!.vehicles!.isNotEmpty ? PaginatedListView(
                    scrollController: _scrollController,
                    totalSize: taxiHomeController.selectedCarsModel!.totalSize,
                    offset: taxiHomeController.selectedCarsModel!.offset,
                    onPaginate: (int? offset) async => await taxiHomeController.getSelectedCars(offset: offset!, name: searchName),
                    itemView: ListView.builder(
                      scrollDirection: Axis.vertical,
                      itemCount: taxiHomeController.selectedCarsModel!.vehicles!.length,
                      padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeDefault),
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return VehicleCard(vehicle: taxiHomeController.selectedCarsModel!.vehicles![index]);
                      },
                    ),
                  ) : const SizedBox() : const Center(child: CircularProgressIndicator()),

                  // taxiHomeController.selectedCarsModel != null ? taxiHomeController.selectedCarsModel!.vehicles!.isNotEmpty ? ListView.builder(
                  //   scrollDirection: Axis.vertical,
                  //   itemCount: taxiHomeController.selectedCarsModel!.vehicles!.length,
                  //   padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeDefault),
                  //   shrinkWrap: true,
                  //   physics: const NeverScrollableScrollPhysics(),
                  //   itemBuilder: (context, index) {
                  //     return VehicleCard(vehicle: taxiHomeController.selectedCarsModel!.vehicles![index]);
                  //     },
                  // ) : const SizedBox() : const Center(child: CircularProgressIndicator()),
                ]),
              ),
            ),

            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                boxShadow: [BoxShadow(color: Theme.of(context).disabledColor.withOpacity(0.5), blurRadius: 10)],
              ),
              padding: const EdgeInsets.only(right: Dimensions.paddingSizeExtraLarge, left: Dimensions.paddingSizeExtraLarge, top: Dimensions.paddingSizeExtraSmall),
              child: SafeArea(
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('2 Vehicle Selected', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault, color: const Color(0xFF313F38))),

                  CustomButton(
                    buttonText: 'view_cart'.tr,
                    width: 100, height: 40,
                    onPressed: ()=> Get.to(()=> const TaxiCartScreen()),
                  ),
                ]),
              ),
            ),

          ]);
        }
      ),

      // bottomNavigationBar: BottomAppBar(height: 72,
      //   child: Container(
      //     decoration: BoxDecoration(
      //       color: Theme.of(context).cardColor,
      //       boxShadow: [BoxShadow(color: Theme.of(context).disabledColor.withOpacity(0.5), blurRadius: 10)],
      //     ),
      //     padding: const EdgeInsets.only(right: Dimensions.paddingSizeExtraLarge, left: Dimensions.paddingSizeExtraLarge, top: Dimensions.paddingSizeExtraSmall),
      //     child: SafeArea(
      //       child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      //         Text('2 Vehicle Selected', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault, color: const Color(0xFF313F38))),
      //
      //         CustomButton(
      //           buttonText: 'view_cart'.tr,
      //           width: 100,
      //           onPressed: ()=> Get.to(()=> const TaxiCartScreen()),
      //         ),
      //       ]),
      //     ),
      //   ),
      // ),
    );
  }
}
