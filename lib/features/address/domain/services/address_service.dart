import 'package:get/get.dart';
import 'package:sixam_mart/common/models/response_model.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/features/address/controllers/address_controller.dart';
import 'package:sixam_mart/features/address/domain/models/address_model.dart';
import 'package:sixam_mart/features/address/domain/repositories/address_repo_interface.dart';
import 'package:sixam_mart/features/checkout/controllers/checkout_controller.dart';

import 'address_service_interface.dart';

class AddressService implements AddressServiceInterface{
  final AddressRepoInterface addressRepoInterface;
  AddressService({required this.addressRepoInterface});

  @override
  Future<List<AddressModel>?> getAllAddress() async {
    return await addressRepoInterface.getList();
  }

  @override
  Future<ResponseModel> removeAddressByID(int? id) async {
    return await addressRepoInterface.delete(id);
  }

  @override
  Future<ResponseModel> addAddress(AddressModel addressModel, bool fromCheckout, int? storeZoneId) async {
    ResponseModel responseModel =  await addressRepoInterface.add(addressModel);
    if (responseModel.isSuccess) {
      if(fromCheckout && !responseModel.zoneIds!.contains(storeZoneId)) {
        responseModel = ResponseModel(false, (Get.find<SplashController>().configModel!.moduleConfig!.module!.showRestaurantText! ? 'your_selected_location_is_from_different_zone'.tr : 'your_selected_location_is_from_different_zone_store'.tr));
      }else {
        Get.find<AddressController>().getAddressList();
        Get.find<CheckoutController>().setAddressIndex(0);
        String? message = response.body["message"];
        responseModel = ResponseModel(true, message);
      }
    } else {
      responseModel = ResponseModel(false, response.statusText == 'Out of coverage!' ? 'service_not_available_in_this_area'.tr : response.statusText);
    }
  }

  @override
  Future<ResponseModel> add(AddressModel addressModel, bool fromCheckout, int? restaurantZoneId) async {
    ResponseModel responseModel = await addressRepoInterface.add(addressModel);
    if(fromCheckout && !responseModel.zoneIds!.contains(restaurantZoneId)) {
      responseModel = ResponseModel(false, 'your_selected_location_is_from_different_zone'.tr);
    }
    if (responseModel.isSuccess) {
      Get.find<AddressController>().getAddressList();
      Get.find<CheckoutController>().setAddressIndex(0);
    }
    return responseModel;
  }

}