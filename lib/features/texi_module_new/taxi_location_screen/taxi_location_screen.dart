import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sixam_mart/common/widgets/custom_app_bar.dart';
import 'package:sixam_mart/common/widgets/custom_button.dart';
import 'package:sixam_mart/features/address/domain/models/address_model.dart';
import 'package:sixam_mart/features/texi_module_new/controller/destination_visibility_controller.dart';
import 'package:sixam_mart/features/texi_module_new/controller/taxi_location_controller.dart';
import 'package:sixam_mart/features/texi_module_new/custom/custom_icon_layout.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_location_screen/widgets/rider_address_input_field.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/map_popular_destination.dart';
import 'package:sixam_mart/helper/address_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';

import '../custom/custom_floating_action_button.dart';
import '../custom/custom_vertical_dotted_line.dart';
import '../custom/taxi_common_button.dart';
import '../widgets/location_bottom_sheet_restriction.dart';
import '../widgets/map_bottom_sheet_trip_confirmation.dart';
import '../widgets/map_recent_saved_address.dart';


class TaxiLocationScreen extends StatefulWidget {
  final String? riderType;
  final AddressModel? address;
  const TaxiLocationScreen({super.key, this.riderType, this.address});

  @override
  State<TaxiLocationScreen> createState() => _TaxiLocationScreenState();
}

class _TaxiLocationScreenState extends State<TaxiLocationScreen> {

  bool confirmClick = false;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 400), (){
      Get.find<TaxiLocationController>().getInitialLocation(AddressHelper.getUserAddressFromSharedPref());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'location'.tr),
      body: GetBuilder<TaxiLocationController>(
        builder: (taxiLocationController) {
          return Stack(children: [
            GoogleMap(
              mapType: MapType.normal,
              markers: taxiLocationController.markers,
              initialCameraPosition: CameraPosition(target: Get.find<TaxiLocationController>().initialPosition, zoom: 15),
              onMapCreated: (controller) {
                taxiLocationController.setMapController(controller);
                taxiLocationController.getInitialLocation(widget.address);
              },
              onCameraMove: (CameraPosition cameraPosition) {
                taxiLocationController.setCameraPosition(cameraPosition);
              },
              onCameraMoveStarted: () {
                print('========camera move started=====');
                // locationController.disableButton();
              },
              onCameraIdle: () {
                if(!confirmClick) {
                  taxiLocationController.updatePosition(taxiLocationController.cameraPosition, taxiLocationController.isFormSelected);
                }
              },

            ),

            !taxiLocationController.showFromToMarker ? Center(child: !taxiLocationController.isLoading ? Image.asset(Images.taxiMarker, height: 50, width: 50)
                : const CircularProgressIndicator()) : const SizedBox(),

             Positioned(
              top: Dimensions.paddingSizeLarge,
              left: Dimensions.paddingSizeLarge,
              right: Dimensions.paddingSizeLarge,
              child: Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                  boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), spreadRadius: 2, blurRadius: 4, offset: const Offset(0, 2))],
                ),
                child: Row(
                  children: [
                    const Padding(
                      padding: EdgeInsets.all(Dimensions.paddingSizeSmall),
                      child: Column(children: [

                        CustomIconLayout(height: 20, width: 20, icon: Icons.location_on_rounded),

                        CustomVerticalDottedLine(dotCount: 6,),

                        CustomIconLayout(height: 15, width: 15, iconImage: Images.navigationArrowIcon),
                      ]),
                    ),

                    Expanded(child: Column(children: [
                      RiderAddressInputField(isFormAddress: true),

                      Divider(endIndent: 10,),
                      RiderAddressInputField(isFormAddress: false),
                    ])),
                    // Column(mainAxisSize: MainAxisSize.min, children: [
                    //   const SizedBox(height: Dimensions.paddingSizeSmall),
                    //
                    //   /*riderController.rideStatus == RiderType.initial ?*/
                    //   const Column(mainAxisSize: MainAxisSize.min, children: [
                    //
                    //     RiderAddressInputField(isFormAddress: true),
                    //     SizedBox(height: Dimensions.paddingSizeSmall),
                    //
                    //     // RiderAddressInputField(isFormAddress: false),
                    //
                    //   ]) /*:
                    //   const SizedBox(),*/
                    //
                    // ]),
                  ],
                ),
              ),
            ),

            // GetBuilder<DestinationVisibilityController>(
            //   builder: (controller) {
            //     return controller.showRecentAddresses ? const MapRecentSavedAddress() : const SizedBox.shrink();
            //   },
            // ),
            //
            // GetBuilder<DestinationVisibilityController>(
            //   builder: (controller) {
            //     return controller.showPopularDestination ? const MapPopularDestination() : const SizedBox.shrink();
            //   },
            // ),

            Positioned(right: 16, bottom: 120,
              child: Column(children: [

                CustomFloatingActionButton(
                  icon: Icons.add, heroTag: 'add_button',
                  onTap: () {},
                ),

                CustomFloatingActionButton(
                  icon: Icons.remove, heroTag: 'remove_button',
                  onTap: () {},
                ),

                Container(width: 50, height: 50,
                  decoration: BoxDecoration(shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: 0.5, offset: const Offset(0, 4))],
                  ),
                  child: FloatingActionButton(backgroundColor: Colors.white,
                    onPressed: () {
                    taxiLocationController.getInitialLocation(null);
                      // showModalBottomSheet(
                      //   isScrollControlled: true,
                      //   context: context,
                      //   shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.zero),),
                      //   builder: (BuildContext context) => const MapBottomSheetTripConfirmation(),
                      // );
                    },
                    child: Icon(Icons.my_location, size: 35, color: Theme.of(context).primaryColor),
                  ),
                )]
              ),
            ),

            Positioned(
              bottom: 0, right: 0, left: 0,
              child: Container(
                decoration: BoxDecoration(
                  boxShadow: [BoxShadow(color: Theme.of(context).disabledColor.withOpacity(0.2), blurRadius: 10)],
                  color: Theme.of(context).cardColor,
                ),
                padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                child: SafeArea(
                  child: CustomButton(
                    buttonText: 'confirm'.tr,
                    onPressed: taxiLocationController.formTextEditingController.text.isEmpty && taxiLocationController.toTextEditingController.text.isEmpty ? null : () {
                      confirmClick = true;
                        taxiLocationController.setFromToMarker(
                        from: LatLng(double.parse(taxiLocationController.fromAddress!.latitude!), double.parse(taxiLocationController.fromAddress!.longitude!)),
                        to: LatLng(double.parse(taxiLocationController.toAddress!.latitude!), double.parse(taxiLocationController.toAddress!.longitude!)),
                      );
                    },
                  ),
                ),
              ),
            ),

            /*Padding(padding: const EdgeInsets.all(16.0),
              child: Align(alignment: Alignment.topCenter,
                child: Container(height: 105,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), spreadRadius: 2, blurRadius: 4, offset: const Offset(0, 2))],
                  ),
                  child: Padding(padding: const EdgeInsets.only(top: 20, right: 16, bottom: 20),
                    child: Row(mainAxisAlignment: MainAxisAlignment.start, children: [

                      Expanded(flex: 1,
                        child: Column(children: [

                          CustomIconLayout(height: 20, width: 20, icon: Icons.location_on_rounded, boxColor: Colors.grey.shade50, iconColor: Colors.black, iconSize: 12),

                          const CustomVerticalDottedLine(),

                          CustomIconLayout(height: 20, width: 20, icon: Icons.navigation, boxColor: Colors.grey.shade50, iconColor: Colors.grey, iconSize: 12)],
                        ),
                      ),

                      Expanded(flex: 5,
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                          TextField(
                            decoration: InputDecoration(
                              hintText: 'enter_your_pick_up_point'.tr,
                              // hintStyle: robotoRegular.copyWith(fontSize: 14),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                            onTap: () {
                              final controller = Get.find<DestinationVisibilityController>();
                              controller.togglePopularDestination();
                            },
                          ),

                          Padding(padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Container(height: 1, color: Colors.grey.withOpacity(0.2)),
                          ),

                          TextField(
                            decoration: InputDecoration(
                              hintText: 'Enter your destination',
                              hintStyle: robotoRegular.copyWith(color: Colors.grey, fontSize: 14),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                            onTap: () {
                              final controller = Get.find<DestinationVisibilityController>();
                              controller.toggleRecentAddresses();
                            },
                          )]
                        ),
                      )],
                    ),
                  ),
                ),
              ),
            ),*/


          ]);
        }
      ),
      /*body: SafeArea(child: GetBuilder<TaxiLocationController>(
        builder: (taxiLocationController) {
          return Column(children: [

            // Map
            Stack(children: [

              GoogleMap(
                mapType: MapType.normal,
                // markers: taxiLocationController.markers,
                initialCameraPosition: CameraPosition(target: taxiLocationController.initialPosition, zoom: 15),
                onMapCreated: (controller) {
                  // taxiLocationController.setMapController(controller);
                  // taxiLocationController.getInitialLocation(widget.address);
                },
              ),

              Padding(padding: const EdgeInsets.all(16.0),
                child: Align(alignment: Alignment.topCenter,
                  child: Container(height: 105,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), spreadRadius: 2, blurRadius: 4, offset: const Offset(0, 2))],
                    ),
                    child: Padding(padding: const EdgeInsets.only(top: 20, right: 16, bottom: 20),
                      child: Row(mainAxisAlignment: MainAxisAlignment.start, children: [

                        Expanded(flex: 1,
                          child: Column(children: [

                            CustomIconLayout(height: 20, width: 20, icon: Icons.location_on_rounded, boxColor: Colors.grey.shade50, iconColor: Colors.black, iconSize: 12),

                            const CustomVerticalDottedLine(),

                            CustomIconLayout(height: 20, width: 20, icon: Icons.navigation, boxColor: Colors.grey.shade50, iconColor: Colors.grey, iconSize: 12)],
                          ),
                        ),

                        Expanded(flex: 5,
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                            TextField(
                              decoration: InputDecoration(
                                hintText: 'Jl Tirto Utomo No 41',
                                hintStyle: robotoRegular.copyWith(fontSize: 14),
                                border: InputBorder.none,
                                isDense: true,
                                contentPadding: EdgeInsets.zero,
                              ),
                              onTap: () {
                                final controller = Get.find<DestinationVisibilityController>();
                                controller.togglePopularDestination();
                                },
                            ),

                            Padding(padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Container(height: 1, color: Colors.grey.withOpacity(0.2)),
                            ),

                            TextField(
                              decoration: InputDecoration(
                                hintText: 'Enter your destination',
                                hintStyle: robotoRegular.copyWith(color: Colors.grey, fontSize: 14),
                                border: InputBorder.none,
                                isDense: true,
                                contentPadding: EdgeInsets.zero,
                              ),
                              onTap: () {
                                final controller = Get.find<DestinationVisibilityController>();
                                controller.toggleRecentAddresses();
                                },
                            )]
                          ),
                        )],
                      ),
                    ),
                  ),
                ),
              ),

              GetBuilder<DestinationVisibilityController>(
                builder: (controller) {
                  return controller.showRecentAddresses ? const MapRecentSavedAddress() : const SizedBox.shrink();
                  },
              ),

              GetBuilder<DestinationVisibilityController>(
                builder: (controller) {
                  return controller.showPopularDestination ? const MapPopularDestination() : const SizedBox.shrink();
                  },
              ),

              Positioned(right: 16, bottom: 30,
                child: Column(children: [

                  const CustomFloatingActionButton(icon: Icons.add, heroTag: 'add_button',),

                  const CustomFloatingActionButton(icon: Icons.remove, heroTag: 'remove_button',),

                  Container(width: 50, height: 50,
                    decoration: BoxDecoration(shape: BoxShape.circle,
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: 0.5, offset: const Offset(0, 4))],
                    ),
                    child: FloatingActionButton(backgroundColor: Colors.white,
                      onPressed: () {
                      showModalBottomSheet(
                        isScrollControlled: true,
                        context: context,
                        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.zero),),
                        builder: (BuildContext context) => const MapBottomSheetTripConfirmation(),
                      );
                      },
                      child: Icon(Icons.my_location, size: 35, color: Theme.of(context).primaryColor),
                    ),
                  )]
                ),
              )],
            ),

            // Confirm Button
            Padding(padding: const EdgeInsets.all(16.0),
              child:
              TaxiCommonButton(
                  label: 'Rent This Vehicle',
                  color: Theme.of(context).primaryColor,
                  onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (BuildContext context) => const LocationBottomSheetRestriction(),
                      );
                  },
                  minWidth: double.infinity,
                  minHeight: 40
              )
            )],
          );
        }
      )),*/
    );
  }
}