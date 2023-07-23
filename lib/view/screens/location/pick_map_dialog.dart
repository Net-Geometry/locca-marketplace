import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:sixam_mart/controller/location_controller.dart';
import 'package:sixam_mart/controller/parcel_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/data/model/response/address_model.dart';
import 'package:sixam_mart/data/model/response/prediction_model.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_button.dart';
import 'package:sixam_mart/view/base/custom_snackbar.dart';
import 'package:sixam_mart/view/base/menu_drawer.dart';
import 'package:sixam_mart/view/base/web_menu_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sixam_mart/view/screens/location/widget/location_search_dialog.dart';
import 'package:sixam_mart/view/screens/location/widget/serach_location_widget.dart';

class PickMapDialog extends StatefulWidget {
  final bool fromSignUp;
  final bool fromAddAddress;
  final bool canRoute;
  final String? route;
  final GoogleMapController? googleMapController;
  final Function(AddressModel address)? onPicked;
  const PickMapDialog({Key? key,
    required this.fromSignUp, required this.fromAddAddress, required this.canRoute,
    required this.route, this.googleMapController, this.onPicked,
  }) : super(key: key);

  @override
  State<PickMapDialog> createState() => _PickMapDialogState();
}

class _PickMapDialogState extends State<PickMapDialog> {
  GoogleMapController? _mapController;
  CameraPosition? _cameraPosition;
  late LatLng _initialPosition;
  final TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();

    if(widget.fromAddAddress) {
      Get.find<LocationController>().setPickData();
    }
    _initialPosition = LatLng(
      double.parse(Get.find<SplashController>().configModel!.defaultLocation!.lat ?? '0'),
      double.parse(Get.find<SplashController>().configModel!.defaultLocation!.lng ?? '0'),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radiusSmall)),
      insetPadding: const EdgeInsets.all(30),
      clipBehavior: Clip.antiAliasWithSaveLayer,
      child: Container(
          height: ResponsiveHelper.isDesktop(context) ? 600 : null,
          width: ResponsiveHelper.isDesktop(context) ? 600 : Dimensions.webMaxWidth,
          decoration: context.width > 700 ? BoxDecoration(
            color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
          ) : null,

          child: GetBuilder<LocationController>(builder: (locationController) {
            /*print('--------------${'${locationController.pickPlaceMark.name ?? ''} '
                '${locationController.pickPlaceMark.locality ?? ''} '
                '${locationController.pickPlaceMark.postalCode ?? ''} ${locationController.pickPlaceMark.country ?? ''}'}');*/

            return ResponsiveHelper.isDesktop(context) ?
            Padding(
              padding: const  EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall, horizontal: Dimensions.paddingSizeLarge),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      onPressed: () => Get.back(),
                      icon: const Icon(Icons.clear),
                    ),
                  ),
                  const SizedBox(height: Dimensions.paddingSizeDefault),

                  Text('type_your_address_here_to_pick_form_map'.tr, style: robotoBold),
                  const SizedBox(height: Dimensions.paddingSizeDefault),

                  SearchLocationWidget(mapController: _mapController, pickedAddress: locationController.pickAddress, isEnabled: true, fromDialog: true),



                  // Scrollable(viewportBuilder: (context,viewPortOffset) => Container(
                  //   // margin: EdgeInsets.only(top: ResponsiveHelper.isWeb() ? 80 : 0),
                  //   decoration: BoxDecoration(
                  //     color: Theme.of(context).cardColor,
                  //     borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                  //     border: Border.all(
                  //       color: Theme.of(context).disabledColor, width:  1,
                  //     ),
                  //   ),
                  //   // padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                  //   alignment: Alignment.topCenter,
                  //   child: Material(
                  //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radiusSmall)),
                  //     child: SizedBox(width: Dimensions.webMaxWidth, child: TypeAheadField(
                  //       textFieldConfiguration: TextFieldConfiguration(
                  //         controller: controller,
                  //         textInputAction: TextInputAction.search,
                  //         autofocus: true,
                  //         textCapitalization: TextCapitalization.words,
                  //         keyboardType: TextInputType.streetAddress,
                  //         decoration: InputDecoration(
                  //           hintText: 'search_location'.tr,
                  //           border: OutlineInputBorder(
                  //             borderRadius: BorderRadius.circular(10),
                  //             borderSide: const BorderSide(style: BorderStyle.none, width: 0),
                  //           ),
                  //           hintStyle: Theme.of(context).textTheme.displayMedium!.copyWith(
                  //             fontSize: Dimensions.fontSizeDefault, color: Theme.of(context).disabledColor,
                  //           ),
                  //           filled: true, fillColor: Theme.of(context).cardColor,
                  //         ),
                  //         style: Theme.of(context).textTheme.displayMedium!.copyWith(
                  //           color: Theme.of(context).textTheme.bodyLarge!.color, fontSize: Dimensions.fontSizeLarge,
                  //         ),
                  //       ),
                  //       suggestionsCallback: (pattern) async {
                  //         return await Get.find<LocationController>().searchLocation(context, pattern);
                  //       },
                  //       itemBuilder: (context, PredictionModel suggestion) {
                  //         return Padding(
                  //           padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                  //           child: Row(children: [
                  //             const Icon(Icons.location_on),
                  //             Expanded(
                  //               child: Text(suggestion.description!, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.displayMedium!.copyWith(
                  //                 color: Theme.of(context).textTheme.bodyLarge!.color, fontSize: Dimensions.fontSizeLarge,
                  //               )),
                  //             ),
                  //           ]),
                  //         );
                  //       },
                  //       onSuggestionSelected: (PredictionModel suggestion) {
                  //           Get.find<LocationController>().setLocation(suggestion.placeId, suggestion.description, _mapController);
                  //       },
                  //     )),
                  //   ),
                  // )),



                  // InkWell(
                  //   onTap: () {
                  //     Get.dialog(LocationSearchDialog(mapController: _mapController, isPickedUp: null));
                  //     Get.find<ParcelController>().setIsPickedUp(null, true);
                  //   },
                  //   child: Container(
                  //     height: 50,
                  //     padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                  //     decoration: BoxDecoration(
                  //       color: Theme.of(context).cardColor,
                  //       borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                  //       border: Border.all(
                  //         color: Theme.of(context).primaryColor, width: 1,
                  //       ),
                  //     ),
                  //     child: Row(children: [
                  //       ( locationController.pickAddress != null && locationController.pickAddress!.isNotEmpty) ? Text('search_location'.tr, style: robotoRegular.copyWith(color: Theme.of(context).disabledColor)) :
                  //       Icon(
                  //         Icons.location_on, size: 25,
                  //         color: (locationController.pickAddress == null) ? Theme.of(context).primaryColor : Theme.of(context).disabledColor,
                  //       ),
                  //       const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                  //       Expanded(
                  //         child: (locationController.pickAddress != null && locationController.pickAddress!.isNotEmpty) ? Text(
                  //           locationController.pickAddress!,
                  //           style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeLarge), maxLines: 1, overflow: TextOverflow.ellipsis,
                  //         ) : Text( '',
                  //           style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeLarge, color: Theme.of(context).hintColor),
                  //           maxLines: 1, overflow: TextOverflow.ellipsis,
                  //         ),
                  //       ),
                  //       const SizedBox(width: Dimensions.paddingSizeSmall),
                  //       Icon(Icons.search, size: 25, color: Theme.of(context).textTheme.bodyLarge!.color),
                  //     ]),
                  //   ),
                  // ),


                  const SizedBox(height: Dimensions.paddingSizeDefault),

                  SizedBox(
                    height: 350,
                    child:  Stack(children: [
                      ClipRRect(
                        borderRadius:BorderRadius.circular(Dimensions.radiusDefault),
                        child: GoogleMap(
                          initialCameraPosition: CameraPosition(
                            target: widget.fromAddAddress ? LatLng(locationController.position.latitude, locationController.position.longitude)
                                : _initialPosition,
                            zoom: 16,
                          ),
                          minMaxZoomPreference: const MinMaxZoomPreference(0, 16),
                          myLocationButtonEnabled: false,
                          onMapCreated: (GoogleMapController mapController) {
                            _mapController = mapController;
                            if(!widget.fromAddAddress) {
                              Get.find<LocationController>().getCurrentLocation(false, mapController: mapController);
                            }
                          },
                          scrollGesturesEnabled: !Get.isDialogOpen!,
                          zoomControlsEnabled: false,
                          onCameraMove: (CameraPosition cameraPosition) {
                            _cameraPosition = cameraPosition;
                          },
                          onCameraMoveStarted: () {
                            locationController.disableButton();
                          },
                          onCameraIdle: () {
                            Get.find<LocationController>().updatePosition(_cameraPosition, false);
                          },
                        ),
                      ),

                      Center(child: !locationController.loading ? Image.asset(Images.pickMarker, height: 50, width: 50)
                          : const CircularProgressIndicator()),

                      Positioned(
                        bottom: 30, right: Dimensions.paddingSizeLarge,
                        child: FloatingActionButton(
                          mini: true, backgroundColor: Theme.of(context).cardColor,
                          onPressed: () => Get.find<LocationController>().checkPermission(() {
                            Get.find<LocationController>().getCurrentLocation(false, mapController: _mapController);
                          }),
                          child: Icon(Icons.my_location, color: Theme.of(context).primaryColor),
                        ),
                      ),
                    ]),
                  ),
                  const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                  CustomButton(
                    isBold: false,
                    radius: Dimensions.radiusSmall,
                    buttonText: locationController.inZone ? widget.fromAddAddress ? 'pick_address'.tr : 'pick_location'.tr
                        : 'service_not_available_in_this_area'.tr,
                    isLoading: locationController.isLoading,
                    onPressed: locationController.isLoading ? (){} : (locationController.buttonDisabled || locationController.loading) ? null : () {
                      if(locationController.pickPosition.latitude != 0 && locationController.pickAddress!.isNotEmpty) {
                        if(widget.onPicked != null) {
                          AddressModel address = AddressModel(
                            latitude: locationController.pickPosition.latitude.toString(),
                            longitude: locationController.pickPosition.longitude.toString(),
                            addressType: 'others', address: locationController.pickAddress,
                            contactPersonName: locationController.getUserAddress()!.contactPersonName,
                            contactPersonNumber: locationController.getUserAddress()!.contactPersonNumber,
                          );
                          widget.onPicked!(address);
                          Get.back();
                        }else if(widget.fromAddAddress) {
                          if(widget.googleMapController != null) {
                            widget.googleMapController!.moveCamera(CameraUpdate.newCameraPosition(CameraPosition(target: LatLng(
                              locationController.pickPosition.latitude, locationController.pickPosition.longitude,
                            ), zoom: 16)));
                            locationController.setAddAddressData();
                          }
                          Get.back();
                        }else {
                          AddressModel address = AddressModel(
                            latitude: locationController.pickPosition.latitude.toString(),
                            longitude: locationController.pickPosition.longitude.toString(),
                            addressType: 'others', address: locationController.pickAddress,
                          );
                          locationController.saveAddressAndNavigate(
                            address, widget.fromSignUp, widget.route, widget.canRoute, ResponsiveHelper.isDesktop(context),
                          );
                        }
                      }else {
                        showCustomSnackBar('pick_an_address'.tr);
                      }
                    },
                  ),

                ],
              ),
            ):
            Stack(children: [
              GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: widget.fromAddAddress ? LatLng(locationController.position.latitude, locationController.position.longitude)
                      : _initialPosition,
                  zoom: 16,
                ),
                minMaxZoomPreference: const MinMaxZoomPreference(0, 16),
                myLocationButtonEnabled: false,
                onMapCreated: (GoogleMapController mapController) {
                  _mapController = mapController;
                  if(!widget.fromAddAddress) {
                    Get.find<LocationController>().getCurrentLocation(false, mapController: mapController);
                  }
                },
                scrollGesturesEnabled: !Get.isDialogOpen!,
                zoomControlsEnabled: false,
                onCameraMove: (CameraPosition cameraPosition) {
                  _cameraPosition = cameraPosition;
                },
                onCameraMoveStarted: () {
                  locationController.disableButton();
                },
                onCameraIdle: () {
                  Get.find<LocationController>().updatePosition(_cameraPosition, false);
                },
              ),

              Center(child: !locationController.loading ? Image.asset(Images.pickMarker, height: 50, width: 50)
                  : const CircularProgressIndicator()),

              Positioned(
                top: Dimensions.paddingSizeLarge, left: Dimensions.paddingSizeSmall, right: Dimensions.paddingSizeSmall,
                child: SearchLocationWidget(mapController: _mapController, pickedAddress: locationController.pickAddress, isEnabled: null),
              ),

              Positioned(
                bottom: 80, right: Dimensions.paddingSizeLarge,
                child: FloatingActionButton(
                  mini: true, backgroundColor: Theme.of(context).cardColor,
                  onPressed: () => Get.find<LocationController>().checkPermission(() {
                    Get.find<LocationController>().getCurrentLocation(false, mapController: _mapController);
                  }),
                  child: Icon(Icons.my_location, color: Theme.of(context).primaryColor),
                ),
              ),

              Positioned(
                bottom: Dimensions.paddingSizeLarge, left: Dimensions.paddingSizeLarge, right: Dimensions.paddingSizeLarge,
                child: CustomButton(
                  buttonText: locationController.inZone ? widget.fromAddAddress ? 'pick_address'.tr : 'pick_location'.tr
                      : 'service_not_available_in_this_area'.tr,
                  isLoading: locationController.isLoading,
                  onPressed: locationController.isLoading ? (){} : (locationController.buttonDisabled || locationController.loading) ? null : () {
                    if(locationController.pickPosition.latitude != 0 && locationController.pickAddress!.isNotEmpty) {
                      if(widget.onPicked != null) {
                        AddressModel address = AddressModel(
                          latitude: locationController.pickPosition.latitude.toString(),
                          longitude: locationController.pickPosition.longitude.toString(),
                          addressType: 'others', address: locationController.pickAddress,
                          contactPersonName: locationController.getUserAddress()!.contactPersonName,
                          contactPersonNumber: locationController.getUserAddress()!.contactPersonNumber,
                        );
                        widget.onPicked!(address);
                        Get.back();
                      }else if(widget.fromAddAddress) {
                        if(widget.googleMapController != null) {
                          widget.googleMapController!.moveCamera(CameraUpdate.newCameraPosition(CameraPosition(target: LatLng(
                            locationController.pickPosition.latitude, locationController.pickPosition.longitude,
                          ), zoom: 16)));
                          locationController.setAddAddressData();
                        }
                        Get.back();
                      }else {
                        AddressModel address = AddressModel(
                          latitude: locationController.pickPosition.latitude.toString(),
                          longitude: locationController.pickPosition.longitude.toString(),
                          addressType: 'others', address: locationController.pickAddress,
                        );
                        locationController.saveAddressAndNavigate(
                          address, widget.fromSignUp, widget.route, widget.canRoute, ResponsiveHelper.isDesktop(context),
                        );
                      }
                    }else {
                      showCustomSnackBar('pick_an_address'.tr);
                    }
                  },
                ),
              ),
            ]);

          }),
        ),
    );
  }
}
