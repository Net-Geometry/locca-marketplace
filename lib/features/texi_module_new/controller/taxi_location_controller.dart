import 'dart:collection';
import 'dart:convert';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sixam_mart/common/widgets/custom_snackbar.dart';
import 'package:sixam_mart/features/address/domain/models/address_model.dart';
import 'package:sixam_mart/features/checkout/controllers/checkout_controller.dart';
import 'package:sixam_mart/features/location/controllers/location_controller.dart';
import 'package:sixam_mart/features/location/domain/models/zone_data_model.dart';
import 'package:sixam_mart/features/location/domain/models/zone_response_model.dart';
import 'package:sixam_mart/features/parcel/domain/models/place_details_model.dart';
import 'package:sixam_mart/features/splash/controllers/splash_controller.dart';
import 'package:sixam_mart/features/texi_module_new/domain/services/taxi_location_service_interface.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/vehicle_details_model.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_cart_screen/controllers/taxi_cart_controller.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_cart_screen/domain/models/car_cart_model.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_location_screen/taxi_location_result_screen.dart';
import 'package:sixam_mart/helper/address_helper.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_cart_screen/domain/models/car_cart.dart';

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

  Set<Marker> _markers = {};
  Set<Marker> get markers => _markers;

  Set<Polygon> _polygons = {};
  Set<Polygon> get polygons => _polygons;

  Map<PolylineId, Polyline> _polyLines = {};
  Map<PolylineId, Polyline> get polyLines => _polyLines;

  AddressModel? _fromAddress;
  AddressModel? get fromAddress => _fromAddress;

  AddressModel? _toAddress;
  AddressModel? get toAddress => _toAddress;

  List<AddressModel>? _historyAddress;
  List<AddressModel>? get historyAddress => _historyAddress;

  final MarkerId _myMarkerId = const MarkerId('my_marker');
  final MarkerId _fromMarkerId = const MarkerId('from_marker');
  final MarkerId _toMarkerId = const MarkerId('to_marker');

  TextEditingController _formTextEditingController = TextEditingController();
  TextEditingController get formTextEditingController => _formTextEditingController;

  TextEditingController _toTextEditingController = TextEditingController();
  TextEditingController get toTextEditingController => _toTextEditingController;

  TextEditingController estimateTimeController = TextEditingController();

  double? _distance = -1;
  double? get distance => _distance;

  double? _duration = -1;
  double? get duration => _duration;

  bool _isFormSelected = true;
  bool get isFormSelected => _isFormSelected;

  bool _showFromToMarker = false;
  bool get showFromToMarker => _showFromToMarker;

  bool _updateAddAddressData = true;

  bool _isCameraMoving = false;
  bool get isCameraMoving => _isCameraMoving;

  bool _buttonDisabled = true;
  bool get buttonDisabled => _buttonDisabled;

  Uint8List? _mapScreenshot;
  Uint8List? get mapScreenshot => _mapScreenshot;

  String _tripType = 'hourly';
  String get tripType => _tripType;

  DateTime? _selectedTripDate;
  DateTime? get selectedTripDate => _selectedTripDate;

  DateTime? _selectedTripTime;
  DateTime? get selectedTripTime => _selectedTripTime;

  DateTime? _finalTripDateTime;
  DateTime? get finalTripDateTime => _finalTripDateTime;

  int _filterBrandIndex = -1;
  int get filterBrandIndex => _filterBrandIndex;

  int _filterVehicleTypeIndex = -1;
  int get filterVehicleTypeIndex => _filterVehicleTypeIndex;

  int _filterSeatIndex = -1;
  int get filterSeatIndex => _filterSeatIndex;

  int _filterColling = -1;
  int get filterColling => _filterColling;

  List<ZoneDataModel>? _zoneList;
  List<ZoneDataModel>? get zoneList => _zoneList;

  void selectLocationType({required bool isForm}) {
    _isFormSelected = isForm;
    update();
  }

  void selectTripType(String type, {bool willUpdate = true}) {
    _tripType = type;
    if(willUpdate) {
      update();
    }
  }

  void updateCameraMovingStatus(bool status){
    _isCameraMoving = status;
    update();
  }

  void setTripDate(DateTime? date, {bool canUpdate = true}) {
    _selectedTripDate = date;
    if(canUpdate) {
      update();
    }
  }

  void setTripTime(DateTime? date, {bool canUpdate = true}) {
    _selectedTripTime = date;
    if(canUpdate) {
      update();
    }
  }

  void setFinalTripDateTime(DateTime? date) {
    _finalTripDateTime = date;
    update();
  }

  void disableButton() {
    _buttonDisabled = true;
    update();
  }

  void clearAddress(bool isFrom){
    if(isFrom){
      _formTextEditingController.text = '';
      _fromAddress = null;
    }else{
      _toTextEditingController.text = '';
      _toAddress = null;
    }
    _showFromToMarker = false;
    _markers.clear();
    _polyLines.clear();
    update();
  }

  // void setMapController(GoogleMapController mapController) {
  //   _mapController = mapController;
  // }
  //
  // void setCameraPosition(CameraPosition cameraPosition) {
  //   _cameraPosition = cameraPosition;
  // }
  void initialSetup() {
    print('=====initial calling-----------');
    _fromAddress = null;
    _toAddress = null;
    _formTextEditingController.text = '';
    _toTextEditingController.text = '';
    _showFromToMarker = false;
    _markers.clear();
    _polyLines.clear();
  }

  void setAddressFromUpdate(AddressModel from, AddressModel to) {
    _fromAddress = from;
    _toAddress = to;
    _formTextEditingController.text = from.address??'';
    _toTextEditingController.text = to.address??'';
  }

  Future<Position?> getInitialLocation(AddressModel? address, GoogleMapController? mapController) async {
    Position? position;

    try {
      if(address == null){
        await Geolocator.requestPermission();
        position = await Geolocator.getCurrentPosition(locationSettings: const LocationSettings(accuracy: LocationAccuracy.high));
        _initialPosition = LatLng(position.latitude, position.longitude);
      }else{
        _initialPosition = LatLng(double.parse(address.latitude!), double.parse(address.longitude!));
        _formTextEditingController.text = address.address??'';
        _fromAddress = address;
      }
      if(mapController != null) {
        mapController.animateCamera(CameraUpdate.newLatLngZoom(_initialPosition, 17));
      }
      // _markers[_fromMarkerId] = Marker(markerId: _fromMarkerId, visible: false, position: _initialPosition);
      // final Uint8List liveMarkerIcon = await getBytesFromAsset(Images.taxiPickup, 70);
      // Marker marker = Marker(
      //   markerId: _myMarkerId,
      //   position: _initialPosition,
      //   icon: BitmapDescriptor.fromBytes(liveMarkerIcon),
      // );
      // _markers = {};
      // _markers.add(marker);
      update();
    }catch(_){}
    return position;
  }

  Future<void> getCurrentLocation(GoogleMapController? mapController) async {
    AddressModel? address = await Get.find<LocationController>().getCurrentLocation(false, mapController: mapController);
    if(_isFormSelected) {
      _formTextEditingController.text = address.address!;
      setFromAddress(address, mapController);
    }else {
      _toTextEditingController.text = address.address!;
      setToAddress(address, mapController);
    }
  }

  Future<Uint8List> getBytesFromAsset(String path, int width) async {
    ByteData data = await rootBundle.load(path);
    ui.Codec codec = await ui.instantiateImageCodec(data.buffer.asUint8List(), targetWidth: width);
    ui.FrameInfo fi = await codec.getNextFrame();
    return (await fi.image.toByteData(format: ui.ImageByteFormat.png))!.buffer.asUint8List();
  }

  Future<void> getZoneList() async {
    List<ZoneDataModel>? zones = await taxiLocationServiceInterface.getZoneList();
    if (zones != null) {
      _zoneList = [];
      _zoneList!.addAll(zones);
    }
    print('===zone list : $_zoneList');
    update();
  }

  void setLocationFromPlace(String? placeID, String? address, bool isFrom, GoogleMapController? mapController) async {
    Response response = await taxiLocationServiceInterface.getPlaceDetails(placeID);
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

        bool inZone = false;
        if(response0.zoneIds.isNotEmpty && isFrom) {
          inZone = await taxiLocationServiceInterface.checkInZone(address0.latitude.toString(), address0.longitude.toString(), response0.zoneIds[0]);
        }

        ///create polygon
        await _createPolygon(isFrom ? inZone : true);

        ///Data setup
        if (response0.isSuccess && inZone && isFrom) {
          address0.zoneId =  response0.zoneIds[0];
          address0.zoneIds = [];
          address0.zoneIds!.addAll(response0.zoneIds);
          address0.zoneData = [];
          address0.zoneData!.addAll(response0.zoneData);
          _formTextEditingController.text = address0.address!;
          setFromAddress(address0, mapController);

        } else if(!isFrom) {
          _toTextEditingController.text = address0.address!;
          setToAddress(address0, mapController);

        } else {
          showCustomSnackBar(response0.message);
        }
      }
    }
    update();
  }

  Future<void> setFromAddress(AddressModel addressModel, GoogleMapController? mapController) async {
    _fromAddress = addressModel;
    LatLng from = LatLng(double.parse(_fromAddress!.latitude!), double.parse(_fromAddress!.longitude!));
    // _markers[_myMarkerId] = Marker(markerId: _myMarkerId, visible: false, position: from);

    mapController?.animateCamera(CameraUpdate.newCameraPosition(CameraPosition(target: from, zoom: 17)));


    // final Uint8List fromMarkerIcon = await getBytesFromAsset(Images.taxiPickup, 70);
    // Marker fromMarker = Marker(
    //   markerId: _fromMarkerId, position: from, visible: true,
    //   icon: BitmapDescriptor.fromBytes(fromMarkerIcon),
    // );
    // _markers = {};

    // _markers.add(fromMarker);
    // _markers[_fromMarkerId] = fromMarker;
    update();
  }

  Future<void> setToAddress(AddressModel addressModel, GoogleMapController? mapController) async {
    _toAddress = addressModel;
    LatLng to = LatLng(double.parse(_toAddress!.latitude!), double.parse(_toAddress!.longitude!));
    mapController?.animateCamera(CameraUpdate.newCameraPosition(CameraPosition(target: to, zoom: 17)));
    // setFromToMarker(
    //   from: LatLng(double.parse(_fromAddress!.latitude!), double.parse(_fromAddress!.longitude!)),
    //   to: LatLng(double.parse(_toAddress!.latitude!), double.parse(_toAddress!.longitude!)),
    // );
    update();
  }

  Future<void> getHistoryAddresses() async {
    _historyAddress = await taxiLocationServiceInterface.getSearchAddresses();
    print('=======history: $_historyAddress');
    update();
  }

  void setSuggestionAddress(AddressModel address, GoogleMapController? mapController) {
    if(_isFormSelected) {
      _formTextEditingController.text = address.address!;
      setFromAddress(address, mapController);
    }else {
      _toTextEditingController.text = address.address!;
      setToAddress(address, mapController);
    }
  }

  void setFromToMarker(GoogleMapController? mapController, {required LatLng from, required LatLng to, bool canUpdateProfile = false, UserData? userData, clickFromButton = true, VehicleModel? vehicle}) async {
    // _markers[_myMarkerId] = Marker(markerId: _myMarkerId, visible: false, position: from);
    _isLoading = true;
    if(clickFromButton) {
      update();
    }
    final Uint8List fromMarkerIcon = await getBytesFromAsset(Images.taxiPickup, 100);
    final Uint8List toMarkerIcon = await getBytesFromAsset(Images.taxiDestination, 100);

    _markers = {};
    Marker fromMarker = Marker(
      markerId: _fromMarkerId, position: from, visible: true,
      icon: BitmapDescriptor.fromBytes(fromMarkerIcon),
    );
    _markers.add(fromMarker);
    Marker toMarker = Marker(
      markerId: _toMarkerId, position: to,
      icon: BitmapDescriptor.fromBytes(toMarkerIcon),
    );
    _markers.add(toMarker);
    _showFromToMarker = true;
    mapController?.animateCamera(CameraUpdate.newLatLngBounds(boundsFromLatLngList([from, to]), 150));

    await generatePolyLines(from: from, to: to);
    print('=======faka : $userData // can update: $canUpdateProfile');
    /// Normal flow for address select.
    if(!canUpdateProfile && clickFromButton) {
      _distance = -1;
      _duration = -1;
      _duration = await Get.find<CheckoutController>().getDistanceInKM(from, to, isDuration: true);
      _distance = await Get.find<CheckoutController>().getDistanceInKM(from, to);

      if (kDebugMode) {
        print('--------------distance------ : $_distance');
      }
      update();

      await Future.delayed(const Duration(milliseconds: 1000)).then((value) async{
        Uint8List? mapImage = await mapController!.takeSnapshot();
        if(mapImage!= null) {
          _mapScreenshot = mapImage;
          await _setAddressesInSharedPref(_fromAddress!);
          Get.to(()=> TaxiLocationResultScreen(vehicle: vehicle));
          // Get.toNamed(RouteHelper.getTaxiLocationResultRoute());
        }
      });
    } else if(userData != null && clickFromButton) { /// User details update..
      CartLocation pick = CartLocation(lat: _fromAddress!.latitude, lng: _fromAddress!.longitude, locationName: _fromAddress!.address);
      CartLocation destination = CartLocation(lat: _toAddress!.latitude, lng: _toAddress!.longitude, locationName: _toAddress!.address);
      CarCart cart = CarCart(
        applyMethod: true, distance: userData.distance, destinationTime: userData.destinationTime,
        rentalType: userData.rentalType, estimatedHour: '${userData.estimatedHours??0}',
        pickupLocation: pick, destinationLocation: destination,
      );
      await Get.find<TaxiCartController>().updateUserData(cart: cart, userId: userData.id!).then((success) {
        if(success) {
          Get.back();
          Get.find<TaxiCartController>().getCarCartList();
        }
      });
    }
    _isLoading = false;
    update();
  }

  Future<void> _setAddressesInSharedPref(AddressModel address) async {
    List<AddressModel> localAddressList = [];
    _historyAddress!.add(address);
    for(int i=0; i < (_historyAddress!.length > 5 ? 5 : _historyAddress!.length); i++) {
      localAddressList.add(_historyAddress![i]);
    }
    await taxiLocationServiceInterface.saveSearchAddress(localAddressList);
  }

  Future<List<LatLng>> generatePolyLines({required LatLng from, required LatLng to}) async {
    List<LatLng> polylineCoordinates = [];
    List<LatLng> results = await _getRouteBetweenCoordinates(from, to);
    if (results.isNotEmpty) {
      polylineCoordinates.addAll(results);
    } else {
      showCustomSnackBar('route_not_found'.tr);
    }
    PolylineId polyId = const PolylineId('my_polyline');
    Polyline polyline = Polyline(
      polylineId: polyId,
      points: polylineCoordinates,
      width: 3,
      color: Theme.of(Get.context!).textTheme.bodyLarge!.color!,
    );
    _polyLines[polyId] = polyline;
    update();
    return polylineCoordinates;
  }

  LatLngBounds boundsFromLatLngList(List<LatLng> list) {
    double? x0, x1, y0, y1;
    for (LatLng latLng in list) {
      if (x0 == null) {
        x0 = x1 = latLng.latitude;
        y0 = y1 = latLng.longitude;
      } else {
        if (latLng.latitude > (x1 ?? 0)) x1 = latLng.latitude;
        if (latLng.latitude < x0) x0 = latLng.latitude;
        if (latLng.longitude > (y1 ?? 0)) y1 = latLng.longitude;
        if (latLng.longitude < (y0 ?? 0)) y0 = latLng.longitude;
      }
    }
    return LatLngBounds(northeast: LatLng(x1!, y1!), southwest: LatLng(x0!, y0!));
  }

  Future<List<LatLng>> _getRouteBetweenCoordinates(LatLng origin, LatLng destination) async {
    List<LatLng> coordinates = [];
    Response response = await taxiLocationServiceInterface.getRouteBetweenCoordinates(origin, destination);
    if (response.body["status"]?.toLowerCase() == 'ok' && response.body["routes"] != null && response.body["routes"].isNotEmpty) {
      coordinates.addAll(_decodeEncodedPolyline(response.body["routes"][0]["overview_polyline"]["points"]));
    }
    return coordinates;
  }

  void updatePosition(LatLng? positionLatLng, bool fromAddress, GoogleMapController? mapController) async {
    if(_updateAddAddressData && positionLatLng != null) {
      _isLoading = true;
      update();

      ZoneResponseModel response0 = await Get.find<LocationController>().getZone(
          positionLatLng.latitude.toString(), positionLatLng.longitude.toString(), false);

      String addressFromGeocode = await Get.find<LocationController>().getAddressFromGeocode(
          LatLng(positionLatLng.latitude, positionLatLng.longitude));

      AddressModel address0 = AddressModel(
        address: addressFromGeocode,
        addressType: 'other',
        latitude: positionLatLng.latitude.toString(),
        longitude: positionLatLng.longitude.toString(),
        contactPersonName: AddressHelper.getUserAddressFromSharedPref()!.contactPersonName,
        contactPersonNumber: AddressHelper.getUserAddressFromSharedPref()!.contactPersonNumber,
      );

      bool inZone = false;
      if(response0.zoneIds.isNotEmpty && fromAddress) {
        inZone = await taxiLocationServiceInterface.checkInZone(address0.latitude.toString(), address0.longitude.toString(), response0.zoneIds[0]);
      }

      ///create polygon
      await _createPolygon(fromAddress ? inZone : true);

      ///Data setup
      if (response0.isSuccess && inZone && fromAddress) {
        address0.zoneId = response0.zoneIds[0];
        address0.zoneIds = [];
        address0.zoneIds!.addAll(response0.zoneIds);
        address0.zoneData = [];
        address0.zoneData!.addAll(response0.zoneData);
        _formTextEditingController.text = address0.address!;
        _fromAddress = address0;

      } else if(!fromAddress) {
        _toTextEditingController.text = address0.address!;
        _toAddress = address0;

      } else {
        showCustomSnackBar(response0.message);
      }
    } else {
      _updateAddAddressData = true;
    }

    _buttonDisabled = false;
    _isLoading = false;
    update();
  }

  _createPolygon(bool inZone) async{
    if(inZone) {
      _polygons = {};
      update();
    } else {
      List<Polygon> polygonList = [];
      List<List<LatLng>> zoneLatLongList = [];

      for (var zoneModel in _zoneList!) {
        zoneLatLongList.add([]);
        zoneModel.formatedCoordinates?.forEach((coordinate) {
          zoneLatLongList[_zoneList!.indexOf(zoneModel)].add(LatLng(coordinate.lat!, coordinate.lng!));
        });
      }

      for (var zonesLatLng in zoneLatLongList) {
        polygonList.add(
          Polygon(
            polygonId: PolygonId('${zoneLatLongList.indexOf(zonesLatLng)}'),
            points: zonesLatLng,
            strokeWidth: 2,
            strokeColor: Get.theme.colorScheme.primary,
            fillColor: Get.theme.colorScheme.primary.withValues(alpha: .2),
          ),
        );
      }

      _polygons = HashSet<Polygon>.of(polygonList);
      update();
    }

  }

  List<LatLng> _decodeEncodedPolyline(String encoded) {
    List<LatLng> poly = [];
    int index = 0, len = encoded.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int b, shift = 0, result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lat += dlat;

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lng += dlng;
      LatLng p = LatLng((lat / 1E5).toDouble(), (lng / 1E5).toDouble());
      poly.add(p);
    }
    return poly;
  }

  void selectFilterBrand(int index) {
    _filterBrandIndex = index;
    update();
  }

  void selectVehicleType(int index) {
    _filterVehicleTypeIndex = index;
    update();
  }

  void selectSeat(int index) {
    _filterSeatIndex = index;
    update();
  }

  void selectColling(int index) {
    _filterColling = index;
    update();
  }

}