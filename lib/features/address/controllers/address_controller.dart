import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sixam_mart/common/models/response_model.dart';
import 'package:sixam_mart/features/address/domain/models/address_model.dart';
import 'package:sixam_mart/features/address/domain/services/address_service_interface.dart';

class AddressController extends GetxController implements GetxService {
  final AddressServiceInterface addressServiceInterface;

  AddressController({required this.addressServiceInterface});

  List<AddressModel>? _addressList;
  List<AddressModel>? get addressList => _addressList;

  late List<AddressModel> _allAddressList;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // int _addressTypeIndex = 0;
  // int get addressTypeIndex => _addressTypeIndex;
  //
  // final List<String?> _addressTypeList = ['home', 'office', 'others'];
  // List<String?> get addressTypeList => _addressTypeList;
  //
  // Position _position = Position(longitude: 0, latitude: 0, timestamp: DateTime.now(), accuracy: 1, altitude: 1, heading: 1, speed: 1, speedAccuracy: 1);
  // Position get position => _position;
  //
  // String? _address = '';
  // String? get address => _address;
  //
  // GoogleMapController? _mapController;
  // GoogleMapController? get mapController => _mapController;

  // void setAddressTypeIndex(int index, {bool isUpdate = true}) {
  //   _addressTypeIndex = index;
  //   if(isUpdate) {
  //     update();
  //   }
  // }
  //
  // void setUpdateAddress(AddressModel address){
  //   _position = Position(
  //     latitude: double.parse(address.latitude!), longitude: double.parse(address.longitude!), timestamp: DateTime.now(),
  //     altitude: 1, heading: 1, speed: 1, speedAccuracy: 1, floor: 1, accuracy: 1,
  //   );
  //   _address = address.address;
  //   _addressTypeIndex = _addressTypeList.indexOf(address.addressType);
  // }

  Future<ResponseModel> addAddress(AddressModel addressModel, bool fromCheckout, bool fromRide, int? storeZoneId) async {
    _isLoading = true;
    update();
    Response response = await locationRepo.addAddress(addressModel);
    _isLoading = false;
    ResponseModel responseModel;
    if (response.statusCode == 200) {
      if(fromRide){
        getAddressList();
        String? message = response.body["message"];
        responseModel = ResponseModel(true, message);
      }
      else if(fromCheckout && !response.body['zone_ids'].contains(storeZoneId)) {
        responseModel = ResponseModel(false, Get.find<SplashController>().configModel!.moduleConfig!.module!.showRestaurantText!
            ? 'your_selected_location_is_from_different_zone'.tr : 'your_selected_location_is_from_different_zone_store'.tr);
      }else {
        getAddressList();
        Get.find<OrderController>().setAddressIndex(0);
        String? message = response.body["message"];
        responseModel = ResponseModel(true, message);
      }
    } else {
      responseModel = ResponseModel(false, response.statusText == 'Out of coverage!' ? 'service_not_available_in_this_area'.tr : response.statusText);
    }
    update();
    return responseModel;
  }

  Future<void> getAddressList() async {
    List<AddressModel>? addressList = await addressServiceInterface.getAllAddress();
    if (addressList != null) {
      _addressList = [];
      _allAddressList = [];
      _addressList!.addAll(addressList);
      _allAddressList.addAll(addressList);
    }
    update();
  }

  Future<ResponseModel> deleteUserAddressByID(int? id, int index) async {
    _isLoading = true;
    update();
    ResponseModel responseModel = await addressServiceInterface.removeAddressByID(id);
    if(responseModel.isSuccess) {
      _addressList!.removeAt(index);
    }
    _isLoading = false;
    update();
    return responseModel;
  }

}