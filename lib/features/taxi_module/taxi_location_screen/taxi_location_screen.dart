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
import 'package:sixam_mart/features/taxi_module/controller/taxi_location_controller.dart';
import 'package:sixam_mart/features/taxi_module/custom/custom_icon_layout.dart';
import 'package:sixam_mart/features/taxi_module/home/domain/models/vehicle_details_model.dart';
import 'package:sixam_mart/features/taxi_module/taxi_cart_screen/controllers/taxi_cart_controller.dart';
import 'package:sixam_mart/features/taxi_module/taxi_cart_screen/domain/models/car_cart.dart';
import 'package:sixam_mart/features/taxi_module/taxi_cart_screen/domain/models/car_cart_model.dart';
import 'package:sixam_mart/features/taxi_module/taxi_location_screen/widgets/animated_map_icon_extended.dart';
import 'package:sixam_mart/features/taxi_module/taxi_location_screen/widgets/animated_map_icon_minimized.dart';
import 'package:sixam_mart/features/taxi_module/taxi_location_screen/widgets/rider_address_input_field.dart';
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
  final VehicleModel? vehicle;
  final GoogleMapController? mapController;
  final bool? fromSuggestionScreen;
  const TaxiLocationScreen({super.key, this.riderType, this.fromAddress, this.toAddress, this.userData, this.vehicle, this.mapController, this.fromSuggestionScreen = false});

  @override
  State<TaxiLocationScreen> createState() => _TaxiLocationScreenState();
}

class _TaxiLocationScreenState extends State<TaxiLocationScreen> {

  // bool confirmClick = false;
  GoogleMapController? _mapController;
  CameraPosition? _cameraPosition;
  double _currentZoomLevel = 16.0;
  bool _isFirstTime = true;

  // Grey theme JSON as a string
  final String _mapStyle = '''
  [
    {"elementType": "geometry", "stylers": [{"color": "#f5f5f5"}]},
    {"elementType": "labels.icon", "stylers": [{"visibility": "off"}]},
    {"elementType": "labels.text.fill", "stylers": [{"color": "#616161"}]},
    {"elementType": "labels.text.stroke", "stylers": [{"color": "#f5f5f5"}]},
    {"featureType": "administrative.land_parcel", "elementType": "labels.text.fill", "stylers": [{"color": "#bdbdbd"}]},
    {"featureType": "poi", "elementType": "geometry", "stylers": [{"color": "#eeeeee"}]},
    {"featureType": "poi", "elementType": "labels.text.fill", "stylers": [{"color": "#757575"}]},
    {"featureType": "road", "elementType": "geometry", "stylers": [{"color": "#ffffff"}]},
    {"featureType": "road.arterial", "elementType": "labels.text.fill", "stylers": [{"color": "#757575"}]},
    {"featureType": "road.highway", "elementType": "geometry", "stylers": [{"color": "#dadada"}]},
    {"featureType": "road.highway", "elementType": "labels.text.fill", "stylers": [{"color": "#616161"}]},
    {"featureType": "water", "elementType": "geometry", "stylers": [{"color": "#c9c9c9"}]},
    {"featureType": "water", "elementType": "labels.text.fill", "stylers": [{"color": "#9e9e9e"}]}
  ]
  ''';

  @override
  void initState() {
    super.initState();
    print('========user data : ${widget.userData}');

    if(widget.mapController != null) {
      _mapController = widget.mapController;
    }

    Future.delayed(const Duration(milliseconds: 400), (){
      Get.find<TaxiLocationController>().initialSetup();
      // Get.find<TaxiLocationController>().getHistoryAddresses();
      Get.find<TaxiLocationController>().getZoneList();

      print('=====init: ${widget.toAddress == null}, ${widget.fromSuggestionScreen}, showFromToMarker = ${Get.find<TaxiLocationController>().showFromToMarker}');

      if(widget.toAddress == null) {
        print('====it call 1=====');
        Get.find<TaxiLocationController>().selectLocationType(isForm: true);
        Get.find<TaxiLocationController>().getInitialLocation(widget.fromAddress ?? AddressHelper.getUserAddressFromSharedPref(), _mapController);
      } else if(widget.fromSuggestionScreen! && widget.userData == null) {
        print('====it call 2=====');

        Get.find<TaxiLocationController>().setAddressFromUpdate(widget.fromAddress!, widget.toAddress!);
        Get.find<TaxiLocationController>().setFromToMarker(
          _mapController,
          from: LatLng(double.parse(widget.fromAddress!.latitude!), double.parse(widget.fromAddress!.longitude!)),
          to: LatLng(double.parse(widget.toAddress!.latitude!), double.parse(widget.toAddress!.longitude!)),
          /*userData: widget.userData, canUpdateProfile: widget.userData != null,*/ clickFromButton: false,
        );
      } else {
        print('====it call 3=====');

        Get.find<TaxiLocationController>().setAddressFromUpdate(widget.fromAddress!, widget.toAddress!);
        Get.find<TaxiLocationController>().setFromToMarker(
          _mapController,
          from: LatLng(double.parse(widget.fromAddress!.latitude!), double.parse(widget.fromAddress!.longitude!)),
          to: LatLng(double.parse(widget.toAddress!.latitude!), double.parse(widget.toAddress!.longitude!)),
          userData: widget.userData, canUpdateProfile: widget.userData != null, clickFromButton: false,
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
              polygons: taxiLocationController.polygons,
              zoomControlsEnabled: false,
              initialCameraPosition: CameraPosition(target: Get.find<TaxiLocationController>().initialPosition, zoom: _currentZoomLevel),
              onMapCreated: (controller) {
                _mapController = controller;
                taxiLocationController.getInitialLocation(widget.fromAddress, _mapController);
                _mapController?.setMapStyle(_mapStyle);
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
                    print('======sss----- its updating // $_isFirstTime');
                    if(!_isFirstTime) {
                      taxiLocationController.updatePosition(_cameraPosition?.target, taxiLocationController.isFormSelected, _mapController);
                    } else {
                      _isFirstTime = false;
                    }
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
                  boxShadow: [BoxShadow(color: Colors.grey.withValues(alpha: 0.2), spreadRadius: 2, blurRadius: 4, offset: const Offset(0, 2))],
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
                      RiderAddressInputField(
                        isFormAddress: true, showInMapView: true, mapController: _mapController,
                        userData: widget.userData, vehicle: widget.vehicle,
                      ),

                      const Divider(endIndent: 10),
                      RiderAddressInputField(
                        isFormAddress: false, showInMapView: true, mapController: _mapController,
                        userData: widget.userData, vehicle: widget.vehicle,
                      ),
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

                Container(
                  width: 50, height: 50,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Theme.of(context).cardColor,
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 6, spreadRadius: 0.5, offset: const Offset(0, 4))],
                  ),
                  child: FloatingActionButton(
                    backgroundColor: Theme.of(context).cardColor,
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
                  boxShadow: [BoxShadow(color: Theme.of(context).disabledColor.withValues(alpha: 0.2), blurRadius: 10)],
                  color: Theme.of(context).cardColor,
                ),
                padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                child: SafeArea(
                  child: Builder(
                    builder: (context) {
                      return CustomButton(
                        buttonText: 'confirm'.tr,
                        onPressed: (taxiLocationController.fromAddress == null || taxiLocationController.toAddress == null) || (/*taxiLocationController.buttonDisabled ||*/ taxiLocationController.isLoading)
                            ? null : () {
                            taxiLocationController.setFromToMarker(
                              _mapController,
                              from: LatLng(double.parse(taxiLocationController.fromAddress!.latitude!), double.parse(taxiLocationController.fromAddress!.longitude!)),
                              to: LatLng(double.parse(taxiLocationController.toAddress!.latitude!), double.parse(taxiLocationController.toAddress!.longitude!)),
                              userData: widget.userData, canUpdateProfile: widget.toAddress != null && widget.userData != null, vehicle: widget.vehicle,
                            );
                        },
                      );
                    }
                  ),
                ),
              ),
            ),

          ]);
        }
      ),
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