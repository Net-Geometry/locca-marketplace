import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sixam_mart/features/address/domain/models/address_model.dart';
import 'package:sixam_mart/features/splash/controllers/splash_controller.dart';
import 'package:sixam_mart/features/texi_module_new/domain/services/taxi_location_service_interface.dart';
import 'package:sixam_mart/util/images.dart';

class TaxiLocationController extends GetxController implements GetxService {
  final TaxiLocationServiceInterface taxiLocationServiceInterface;

  TaxiLocationController({required this.taxiLocationServiceInterface});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  LatLng _initialPosition = LatLng(
    double.parse(Get.find<SplashController>().configModel!.defaultLocation!.lat ?? '0'),
    double.parse(Get.find<SplashController>().configModel!.defaultLocation!.lng ?? '0'),
  );
  LatLng get initialPosition => _initialPosition;

  GoogleMapController? _mapController;
  GoogleMapController? get mapController => _mapController;

  Set<Marker> _markers = {};
  Set<Marker> get markers => _markers;

  AddressModel? _fromAddress;
  AddressModel? get fromAddress => _fromAddress;

  AddressModel? _toAddress;
  AddressModel? get toAddress => _toAddress;

  final MarkerId _myMarkerId = const MarkerId('my_marker');
  final MarkerId _fromMarkerId = const MarkerId('from_marker');
  final MarkerId _toMarkerId = const MarkerId('to_marker');

  TextEditingController formTextEditingController = TextEditingController();
  TextEditingController toTextEditingController = TextEditingController();


  void setMapController(GoogleMapController mapController) {
    _mapController = mapController;
  }

  Future<Position?> getInitialLocation(AddressModel? address) async {
    Position? position;
    try {
      if(address == null){
        // await Geolocator.requestPermission();
        // position = await Geolocator.getCurrentPosition(locationSettings: const LocationSettings(accuracy: LocationAccuracy.high));
        // _initialPosition = LatLng(position.latitude, position.longitude);
      }else{
        _initialPosition = LatLng(double.parse(address.latitude!), double.parse(address.longitude!));
      }
      _mapController?.animateCamera(CameraUpdate.newLatLngZoom(_initialPosition, 16));
      // _markers[_fromMarkerId] = Marker(markerId: _fromMarkerId, visible: false, position: _initialPosition);
      final Uint8List liveMarkerIcon = await getBytesFromAsset(Images.liveMarker, 70);
      Marker marker = Marker(
        markerId: _myMarkerId,
        position: _initialPosition,
        icon: BitmapDescriptor.fromBytes(liveMarkerIcon),
      );
      // _markers = {};
      _markers.add(marker);
      update();
    }catch(_){}
    return position;
  }

  Future<Uint8List> getBytesFromAsset(String path, int width) async {
    ByteData data = await rootBundle.load(path);
    ui.Codec codec = await ui.instantiateImageCodec(data.buffer.asUint8List(), targetWidth: width);
    ui.FrameInfo fi = await codec.getNextFrame();
    return (await fi.image.toByteData(format: ui.ImageByteFormat.png))!.buffer.asUint8List();
  }

  void setLocationFromPlace(String? placeID, String? address, bool isFrom) async {
    Response response = await riderRepo.getPlaceDetails(placeID);
    if(response.statusCode == 200) {
      PlaceDetailsModel placeDetails = PlaceDetailsModel.fromJson(response.body);
      if(placeDetails.status == 'OK') {
        AddressModel address0 = AddressModel(
          address: address, addressType: 'others', latitude: placeDetails.result!.geometry!.location!.lat.toString(),
          longitude: placeDetails.result!.geometry!.location!.lng.toString(),
          contactPersonName: AddressHelper.getUserAddressFromSharedPref()!.contactPersonName,
          contactPersonNumber: AddressHelper.getUserAddressFromSharedPref()!.contactPersonNumber,
        );
        ZoneResponseModel response0 = await Get.find<LocationController>().getZone(address0.latitude, address0.longitude, false);
        if (response0.isSuccess) {
          if(AddressHelper.getUserAddressFromSharedPref()!.zoneIds!.contains(response0.zoneIds[0])) {
            address0.zoneId =  response0.zoneIds[0];
            address0.zoneIds = [];
            address0.zoneIds!.addAll(response0.zoneIds);
            address0.zoneData = [];
            address0.zoneData!.addAll(response0.zoneData);
            if(isFrom) {
              _formTextEditingController.text = address0.address!;
              setFromAddress(address0);
            }else {
              _toTextEditingController.text = address0.address!;
              setToAddress(address0);
            }
          }else {
            showCustomSnackBar('your_selected_location_is_from_different_zone_store'.tr);
          }
        } else {
          showCustomSnackBar(response0.message);
        }
      }
    }
    update();
  }

}