import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sixam_mart/common/widgets/custom_ink_well.dart';
import 'package:sixam_mart/common/widgets/custom_snackbar.dart';
import 'package:sixam_mart/features/address/controllers/address_controller.dart';
import 'package:sixam_mart/features/location/widgets/permission_dialog_widget.dart';
import 'package:sixam_mart/features/texi_module_new/controller/taxi_location_controller.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/recent_address_card.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/saved_address_card.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import '../../texi_module_repository/recent_address_repository.dart';
import '../../texi_module_repository/saved_address_repository.dart';

class MapRecentSavedAddress extends StatelessWidget {
  final GoogleMapController? mapController;
  const MapRecentSavedAddress({super.key, this.mapController});

  @override
  Widget build(BuildContext context) {

    return GetBuilder<TaxiLocationController>(
      builder: (taxiLocationController) {
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: Dimensions.paddingSizeSmall, children: [

            taxiLocationController.historyAddress != null && taxiLocationController.historyAddress!.isNotEmpty ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('recent_address'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault)),
              const SizedBox(height: Dimensions.paddingSizeDefault),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: taxiLocationController.historyAddress!.length,
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  return CustomInkWell(
                    onTap: (){
                      Get.back();
                      taxiLocationController.setSuggestionAddress(taxiLocationController.historyAddress![index], mapController);
                      // Get.back();
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeSmall),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                        Text(taxiLocationController.historyAddress![index].addressType!.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall)),
                        Text(
                          taxiLocationController.historyAddress![index].address??'', maxLines: 2, overflow: TextOverflow.ellipsis,
                          style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor),
                        ),

                      ]),
                    ),
                  );
                },
              ),
            ]) : const SizedBox(),


            GetBuilder<AddressController>(
              builder: (addressController) {
                return addressController.addressList != null && addressController.addressList!.isNotEmpty ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('saved_address'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault)),

                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: addressController.addressList!.length,
                    itemBuilder: (context, index) {
                      return CustomInkWell(
                        onTap: (){
                          taxiLocationController.setSuggestionAddress(addressController.addressList![index], mapController);
                          Get.back();
                        },
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(children: [

                          Image.asset(
                            addressController.addressList![index].addressType == 'home' ? Images.taxiHomeAddressIcon : addressController.addressList![index].addressType == 'office' ? Images.taxiOfficeAddressIcon : Images.taxiOtherAddressIcon,
                            color: Theme.of(context).textTheme.bodyLarge!.color, height: 20, width: 20,
                          ),
                          const SizedBox(width: Dimensions.paddingSizeSmall),

                          Text('${addressController.addressList![index].addressType?.tr}'' - ', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall)),

                          Flexible(
                            child: Text(
                              addressController.addressList![index].address??'', maxLines: 1, overflow: TextOverflow.ellipsis,
                              style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor),
                            ),
                          )

                        ]),
                      );
                    },
                  ),
                ]) : const SizedBox();
              }
            ),

            const Divider(),

            CustomInkWell(
              onTap: () {
                _checkPermission(() async {
                  await taxiLocationController.getCurrentLocation(mapController);
                  Get.back();
                });
              },
              padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeExtraSmall),
              child: Row(children: [
                Icon(Icons.my_location_outlined, color: Theme.of(context).primaryColor, size: 22),
                const SizedBox(width: Dimensions.paddingSizeSmall),

                Text('use_current_location'.tr, style: robotoRegular),
              ]),
            ),
          ]),
        );
      }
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