import 'package:get/get.dart';
import 'package:sixam_mart/common/models/response_model.dart';
import 'package:sixam_mart/features/address/domain/models/ez_parcel_model.dart';
import 'package:sixam_mart/features/splash/controllers/splash_controller.dart';
import 'package:sixam_mart/features/address/domain/models/address_model.dart';
import 'package:sixam_mart/features/address/domain/services/address_service_interface.dart';
import 'package:sixam_mart/features/checkout/controllers/checkout_controller.dart';

class AddressController extends GetxController implements GetxService {
  final AddressServiceInterface addressServiceInterface;

  AddressController({required this.addressServiceInterface});

  List<AddressModel>? _addressList;
  List<AddressModel>? get addressList => _addressList;

  late List<AddressModel> _allAddressList;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<ResponseModel> addAddress(AddressModel addressModel, bool fromCheckout, int? storeZoneId) async {
    _isLoading = true;
    update();
    ResponseModel responseModel = await addressServiceInterface.addAddress(addressModel);
    responseModel = await _processSuccessResponse(responseModel, fromCheckout, storeZoneId);
    _isLoading = false;
    update();
    return responseModel;
  }

  Future<ResponseModel> updateAddress(AddressModel addressModel, int? addressId) async {
    _isLoading = true;
    update();
    ResponseModel responseModel = await addressServiceInterface.updateAddress(addressModel, addressId);
    if (responseModel.isSuccess) {
      getAddressList();
    }
    _isLoading = false;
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

  Future<ResponseModel> _processSuccessResponse(ResponseModel responseModel, bool fromCheckout, int? storeZoneId) async {
    if (responseModel.isSuccess) {
      if(fromCheckout && !responseModel.zoneIds!.contains(storeZoneId)) {
        responseModel = ResponseModel(false, (Get.find<SplashController>().configModel!.moduleConfig!.module!.showRestaurantText! ? 'your_selected_location_is_from_different_zone'.tr : 'your_selected_location_is_from_different_zone_store'.tr));
      }else {
        await getAddressList();
        Get.find<CheckoutController>().setAddressIndex(1);
        responseModel = ResponseModel(true, responseModel.message);
      }
    }
    return responseModel;
  }



  /// ------------- NEW CUSTOMIZATION -> 3rd Party Address API ------------- ///
  ///
  List<EasyParcelCountryModel>? _ezParcelCountryList = [];
  List<EasyParcelCountryModel>? get ezParcelCountryList => _ezParcelCountryList;

  List<EasyParcelStateModel>? _ezParcelStateList = [];
  List<EasyParcelStateModel>? get ezParcelStateList => _ezParcelStateList;


  Future<void> getEzParcelCountryList() async {
    _ezParcelCountryList = [];
    selectedCountry = null;
    selectedState = null;
    isCountryLoading = true;
    update();

    final response = await addressServiceInterface.getEzParcelCountryList();

    if (response.isOk) {
      final List<dynamic> data = response.body;
      _ezParcelCountryList?.addAll(
        data.map((e) => EasyParcelCountryModel.fromJson(e)).toList(),
      );
    }

    isCountryLoading = false;
    update();
  }


  Future<void> getEzParcelStateList({required String country}) async {
    _ezParcelStateList = [];
    selectedState = null;
    isStateLoading = true;
    update();

    final response = await addressServiceInterface.getEzParcelStateList(country: country);

    if (response.isOk) {
      final List<dynamic> data = response.body;
      _ezParcelStateList?.addAll(
        data.map((e) => EasyParcelStateModel.fromJson(e)).toList(),
      );
    }

    isStateLoading = false;
    update();
  }




  /// ----------- E X P E R I M E N T A L ----------- ///

  bool isCountryLoading = false;
  bool isStateLoading = false;
  String? validationMessage;

  bool validateEasyParcelAddress() {
    if (selectedCountry == null) {
      Get.snackbar('Error', 'Please select a country.');
      return false;
    }

    if (selectedCountry?.countryCode?.toUpperCase() == 'MY' && selectedState == null) {
      validationMessage = 'Please select a state for Malaysia.';
      Get.snackbar('Error', 'Please select a state for Malaysia.');
      return false;
    }

    return true;
  }


  EasyParcelCountryModel? selectedCountry;
  EasyParcelStateModel? selectedState;

  void setSelectedCountry(EasyParcelCountryModel country) {
    selectedCountry = country;
    selectedState = null;
    assert(country.countryCode != null, 'Country code cannot be null');
    getEzParcelStateList(country: country.id!);
    update();
  }

  void setSelectedState(EasyParcelStateModel state) {
    selectedState = state;
    update();
  }

  void initializeCountryAndState({AddressModel? address}) {
    if (address != null) {
      if (address.easyParcelCountry != null) {
        selectedCountry = address.easyParcelCountry;
        getEzParcelStateList(country: address.easyParcelCountry!.id!);
      } else {
        selectedCountry = null;
      }

      if (address.easyParcelState != null) {
        selectedState = address.easyParcelState;
      } else {
        selectedState = null;
      }
    } else {
      selectedCountry = null;
      selectedState = null;
    }
    update();
  }


}