import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sixam_mart/controller/location_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/data/model/response/address_model.dart';
import 'package:sixam_mart/data/model/response/ride_request_model.dart';
import 'package:sixam_mart/data/model/response/rider_model.dart';
import 'package:sixam_mart/data/repository/rider_repo.dart';
import 'package:sixam_mart/helper/rider_type.dart';
import 'package:sixam_mart/util/images.dart';

class RiderController extends GetxController implements GetxService {
  final RiderRepo riderRepo;

  RiderController({@required this.riderRepo});

  LatLng _initialPosition = LatLng(
    double.parse(Get.find<SplashController>().configModel.defaultLocation.lat ?? '0'),
    double.parse(Get.find<SplashController>().configModel.defaultLocation.lng ?? '0'),
  );

  GoogleMapController _mapController;
  Map<MarkerId, Marker> _markers = {};
  Map<PolylineId, Polyline> _polyLines = {};
  RiderType _rideStatus;
  AddressModel _fromAddress;
  AddressModel _toAddress;
  bool _isLoading = false;
  double _carDistance;
  RiderModel _assignedRider;
  double _carTime;
  RideRequestModel _rideRequest;
  int _riderRating = 0;
  bool _isReturnSameLocation = false;

  List<String> banners = [Images.banner1, Images.banner2];
  int _activeBanner = 0;

  MarkerId _myMarkerId = MarkerId('my_marker');
  MarkerId _fromMarkerId = MarkerId('from_marker');
  MarkerId _toMarkerId = MarkerId('to_marker');

  LatLng get initialPosition => _initialPosition;
  GoogleMapController get mapController => _mapController;
  Map<MarkerId, Marker> get markers => _markers;
  Map<PolylineId, Polyline> get polyLines => _polyLines;
  RiderType get rideStatus => _rideStatus;
  AddressModel get fromAddress => _fromAddress;
  AddressModel get toAddress => _toAddress;
  bool get isLoading => _isLoading;
  double get carDistance => _carDistance;
  RiderModel get assignedRider => _assignedRider;
  double get carTime => _carTime;
  int get riderRating => _riderRating;
  bool get isReturnSameLocation => _isReturnSameLocation;
  int get activeBanner => _activeBanner;

  List<String> cancelReasons = [
    'I don’t want to share',
    'Can\'t contact the driver',
    'Driver is late',
    'The price is not reasonable',
    'Pickup address is incorrect',
  ];

  void changeBanner(int index){
    _activeBanner = index;
    update();
  }

  void initializeData(String riderType) {
    print("riderType_initializeData:$riderType");
    _fromAddress = Get.find<LocationController>().getUserAddress();
    _toAddress = null;
    _markers = {};
    _polyLines = {};
    _rideStatus = RiderType.values.where((element) => element.name == riderType).first;
    _assignedRider = null;
    _carDistance = -1;
    _carTime = -1;
    _rideRequest = null;
    _isLoading = false;
    _riderRating = 0;
  }

  void setMapController(GoogleMapController mapController) {
    _mapController = mapController;
  }

  Future<Position> getCurrentLocation() async {
    Position _position;
    try {
      await Geolocator.requestPermission();
      _position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
      _initialPosition = LatLng(_position.latitude, _position.longitude);
      _mapController?.animateCamera(CameraUpdate.newLatLngZoom(_initialPosition, 15));
      final Uint8List _liveMarkerIcon = await Get.find<RiderController>().getBytesFromAsset(Images.live_marker, 100);
      Marker _marker = Marker(
        markerId: _myMarkerId,
        position: _initialPosition,
        icon: BitmapDescriptor.fromBytes(_liveMarkerIcon),
      );
      _markers[_myMarkerId] = _marker;
      update();
    }catch(e){}
    return _position;
  }

  void clearRideData() {
    _markers.clear();
    _polyLines.clear();
  }

  void setRideStatus(RiderType rideStatus,{bool shouldUpdate = true}) {
    _rideStatus = rideStatus;
    if(shouldUpdate){
      update();
    }
  }

  Future<Uint8List> getBytesFromAsset(String path, int width) async {
    ByteData data = await rootBundle.load(path);
    ui.Codec codec = await ui.instantiateImageCodec(data.buffer.asUint8List(), targetWidth: width);
    ui.FrameInfo fi = await codec.getNextFrame();
    return (await fi.image.toByteData(format: ui.ImageByteFormat.png)).buffer.asUint8List();
  }

  void toggleIsReturnSameLocation(bool value){
    _isReturnSameLocation = value;
    update();
  }
}