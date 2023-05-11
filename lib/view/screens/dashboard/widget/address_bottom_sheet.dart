import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/location_controller.dart';
import 'package:sixam_mart/data/model/response/address_model.dart';
import 'package:sixam_mart/data/model/response/zone_response_model.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_loader.dart';
import 'package:sixam_mart/view/base/custom_snackbar.dart';
import 'package:sixam_mart/view/base/no_data_screen.dart';
import 'package:sixam_mart/view/screens/address/widget/address_widget.dart';
class AddressBottomSheet extends StatelessWidget {
  const AddressBottomSheet({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius : const BorderRadius.only(
            topLeft: Radius.circular(Dimensions.paddingSizeExtraLarge),
            topRight : Radius.circular(Dimensions.paddingSizeExtraLarge),
          ),
      ),
      child: GetBuilder<LocationController>(
        builder: (locationController) {
          return Column(mainAxisSize: MainAxisSize.min, children: [

            Center(
              child: Container(
                margin: const EdgeInsets.only(top: Dimensions.paddingSizeDefault, bottom: Dimensions.paddingSizeDefault),
                height: 3, width: 40,
                decoration: BoxDecoration(
                    color: Theme.of(context).highlightColor,
                    borderRadius: BorderRadius.circular(Dimensions.paddingSizeExtraSmall)
                ),
              ),
            ),

            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge, vertical: Dimensions.paddingSizeSmall),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [

                  Text('${'hey_welcome_back'.tr}\n${'which_location_do_you_want_to_select'.tr}', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault)),
                  const SizedBox(height: Dimensions.paddingSizeLarge),

                  TextButton.icon(
                    onPressed: (){
                      Get.find<LocationController>().checkPermission(() async {
                        Get.dialog(const CustomLoader(), barrierDismissible: false);
                        AddressModel address = await Get.find<LocationController>().getCurrentLocation(true);
                        ZoneResponseModel response = await locationController.getZone(address.latitude, address.longitude, false);
                        if(response.isSuccess) {
                          locationController.saveAddressAndNavigate(
                            address, false, '', false, ResponsiveHelper.isDesktop(Get.context),
                          );
                        }else {
                          Get.back();
                          Get.toNamed(RouteHelper.getPickMapRoute(RouteHelper.accessLocation, false));
                          showCustomSnackBar('service_not_available_in_current_location'.tr);
                        }
                      });
                    },
                    icon: const Icon(Icons.my_location),
                    label: Text('use_current_location'.tr, style: robotoMedium.copyWith(color: Theme.of(context).primaryColor)),
                  ),
                  const SizedBox(height: Dimensions.paddingSizeSmall),

                  locationController.addressList != null ? locationController.addressList!.isNotEmpty ? ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: locationController.addressList!.length,
                    itemBuilder: (context, index) {
                      return Center(child: SizedBox(width: 700, child: AddressWidget(
                        address: locationController.addressList![index],
                        fromAddress: false,
                        onTap: () {
                          Get.dialog(const CustomLoader(), barrierDismissible: false);
                          AddressModel address = locationController.addressList![index];
                          locationController.saveAddressAndNavigate(
                            address, false, null, false, ResponsiveHelper.isDesktop(context),
                          );
                        },
                      )));
                    },
                  ) : NoDataScreen(text: 'no_saved_address_found'.tr) : const Center(child: CircularProgressIndicator()),

                  const SizedBox(height: Dimensions.paddingSizeSmall),

                  TextButton.icon(
                    onPressed: () => Get.toNamed(RouteHelper.getAddAddressRoute(false, false, 0)),
                    icon: const Icon(Icons.my_location),
                    label: Text('add_new_address'.tr, style: robotoMedium.copyWith(color: Theme.of(context).primaryColor)),
                  ),

                ]),
              ),
            ),
          ]);
        }
      ),
    );
  }
}
