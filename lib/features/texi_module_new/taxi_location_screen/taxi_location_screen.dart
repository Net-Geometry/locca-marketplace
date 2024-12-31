import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sixam_mart/common/widgets/custom_app_bar.dart';
import 'package:sixam_mart/common/widgets/custom_button.dart';
import 'package:sixam_mart/common/widgets/custom_snackbar.dart';
import 'package:sixam_mart/features/address/domain/models/address_model.dart';
import 'package:sixam_mart/features/location/widgets/permission_dialog_widget.dart';
import 'package:sixam_mart/features/texi_module_new/controller/taxi_location_controller.dart';
import 'package:sixam_mart/features/texi_module_new/custom/custom_icon_layout.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_cart_screen/controllers/taxi_cart_controller.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_cart_screen/domain/models/car_cart.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_cart_screen/domain/models/car_cart_model.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_location_screen/widgets/animated_map_icon_extended.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_location_screen/widgets/animated_map_icon_minimized.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_location_screen/widgets/rider_address_input_field.dart';
import 'package:sixam_mart/helper/address_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';

import '../custom/custom_floating_action_button.dart';
import '../custom/custom_vertical_dotted_line.dart';


class TaxiLocationScreen extends StatefulWidget {
  final String? riderType;
  final AddressModel? fromAddress;
  final AddressModel? toAddress;
  final UserData? userData;
  const TaxiLocationScreen({super.key, this.riderType, this.fromAddress, this.toAddress, this.userData});

  @override
  State<TaxiLocationScreen> createState() => _TaxiLocationScreenState();
}

class _TaxiLocationScreenState extends State<TaxiLocationScreen> {

  // bool confirmClick = false;
  GoogleMapController? _mapController;
  CameraPosition? _cameraPosition;
  double _currentZoomLevel = 16.0;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 400), (){
      if(widget.toAddress == null) {
        Get.find<TaxiLocationController>().selectLocationType(isForm: true);
        Get.find<TaxiLocationController>().initialSetup();
        Get.find<TaxiLocationController>().getInitialLocation(widget.fromAddress ?? AddressHelper.getUserAddressFromSharedPref(), _mapController);
      } else {
        Get.find<TaxiLocationController>().setFromToMarker(
          _mapController,
          from: LatLng(double.parse(widget.fromAddress!.latitude!), double.parse(widget.fromAddress!.longitude!)),
          to: LatLng(double.parse(widget.toAddress!.latitude!), double.parse(widget.toAddress!.longitude!)),
          canUpdateProfile: false,
        );
      }
    });
  }

  @override
  void dispose() {
    _mapController?.dispose();

    super.dispose();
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
              polylines: Set<Polyline>.of(taxiLocationController.polyLines.values),
              zoomControlsEnabled: false,
              initialCameraPosition: CameraPosition(target: Get.find<TaxiLocationController>().initialPosition, zoom: _currentZoomLevel),
              onMapCreated: (controller) {
                _mapController = controller;
                taxiLocationController.getInitialLocation(widget.fromAddress, _mapController);
              },
              onCameraMove: (CameraPosition cameraPosition) {
                _cameraPosition = cameraPosition;
              },
              onCameraMoveStarted: () {
                taxiLocationController.updateCameraMovingStatus(true);
                taxiLocationController.disableButton();
              },
              onCameraIdle: () {
                taxiLocationController.updateCameraMovingStatus(false);
                try{
                  if(!taxiLocationController.showFromToMarker) {
                    taxiLocationController.updatePosition(_cameraPosition?.target, taxiLocationController.isFormSelected, _mapController);
                  }
                }catch(e){
                  if (kDebugMode) {
                    print(e);
                  }
                }
              },

            ),

            // !taxiLocationController.showFromToMarker ? Center(child: !taxiLocationController.isLoading ? Image.asset(Images.taxiMarker, height: 50, width: 50)
            //     : const CircularProgressIndicator()) : const SizedBox(),

            !taxiLocationController.showFromToMarker ? Center(child: Padding(
              padding: const EdgeInsets.only(bottom: Dimensions.pickMapIconSize * 0.65),
              child: taxiLocationController.isCameraMoving ? const AnimatedMapIconExtended() : const AnimatedMapIconMinimised(),
            )) : const SizedBox(),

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
                      RiderAddressInputField(isFormAddress: true, showInMapView: true, mapController: _mapController),

                      const Divider(endIndent: 10),
                      RiderAddressInputField(isFormAddress: false, showInMapView: true, mapController: _mapController),
                    ])),

                  ],
                ),
              ),
            ),

            Positioned(right: 16, bottom: GetPlatform.isIOS ? 120 : 100,
              child: Column(children: [

                CustomFloatingActionButton(
                  icon: Icons.add, heroTag: 'add_button',
                  onTap: () {
                    _currentZoomLevel++;
                    _mapController?.animateCamera(CameraUpdate.zoomTo(_currentZoomLevel));
                  },
                ),

                CustomFloatingActionButton(
                  icon: Icons.remove, heroTag: 'remove_button',
                  onTap: () {
                    _currentZoomLevel--;
                    _mapController?.animateCamera(CameraUpdate.zoomTo(_currentZoomLevel));
                  },
                ),

                Container(width: 50, height: 50,
                  decoration: BoxDecoration(shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: 0.5, offset: const Offset(0, 4))],
                  ),
                  child: FloatingActionButton(backgroundColor: Colors.white,
                    onPressed: () {
                      _checkPermission(() {
                        taxiLocationController.getCurrentLocation(_mapController);
                      });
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
                  child: Builder(
                    builder: (context) {
                      print('======from to addedss: ${taxiLocationController.fromAddress} // ${taxiLocationController.toAddress} // ${taxiLocationController.buttonDisabled} || ${taxiLocationController.isLoading}');
                      return CustomButton(
                        buttonText: 'confirm'.tr,
                        onPressed: (taxiLocationController.fromAddress == null || taxiLocationController.toAddress == null) || (/*taxiLocationController.buttonDisabled ||*/ taxiLocationController.isLoading)
                            ? null : () {
                          if(widget.toAddress == null) {
                            taxiLocationController.setFromToMarker(
                              _mapController,
                              from: LatLng(double.parse(taxiLocationController.fromAddress!.latitude!), double.parse(taxiLocationController.fromAddress!.longitude!)),
                              to: LatLng(double.parse(taxiLocationController.toAddress!.latitude!), double.parse(taxiLocationController.toAddress!.longitude!)),
                            );
                          } else {
                            ///TODO: need work from here..
                            Location pick = Location(lat: taxiLocationController.fromAddress!.latitude, lng: taxiLocationController.fromAddress!.longitude, locationName: taxiLocationController.fromAddress!.address);
                            Location destination = Location(lat: taxiLocationController.toAddress!.latitude, lng: taxiLocationController.toAddress!.longitude, locationName: taxiLocationController.toAddress!.address);
                            CarCart cart = CarCart(
                              applyMethod: true, distance: widget.userData!.distance, destinationTime: widget.userData!.destinationTime,
                              rentalType: Get.find<TaxiLocationController>().tripType, estimatedHour: '${widget.userData!.estimatedHours??0}',
                              pickupLocation: pick, destinationLocation: destination,
                            );
                            Get.find<TaxiCartController>().updateUserData(cart: cart, userId: widget.userData!.id!);
                          }


                        },
                      );
                    }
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

  void _checkPermission(Function onTap) async {
    LocationPermission permission = await Geolocator.checkPermission();
    if(permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if(permission == LocationPermission.denied) {
      showCustomSnackBar('you_have_to_allow'.tr);
    }else if(permission == LocationPermission.deniedForever) {
      Get.dialog(const PermissionDialogWidget());
    }else {
      onTap();
    }
  }
}