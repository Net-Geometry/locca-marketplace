import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_common/get_reset.dart';
import 'package:sixam_mart/common/widgets/address_widget.dart';
import 'package:sixam_mart/common/widgets/custom_loader.dart';
import 'package:sixam_mart/features/address/controllers/address_controller.dart';
import 'package:sixam_mart/features/address/domain/models/address_model.dart';
import 'package:sixam_mart/features/home/widgets/module_view.dart';
import 'package:sixam_mart/features/location/controllers/location_controller.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/add_address_widget_new.dart';
import 'package:sixam_mart/helper/address_helper.dart';
import 'package:sixam_mart/helper/auth_helper.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';

import 'my_address_card.dart';
import '../../texi_module_repository/my_address_repository_new.dart';

class MyAddressWidget extends StatelessWidget {
  const MyAddressWidget({super.key});

  @override
  Widget build(BuildContext context) {

    return GetBuilder<AddressController>(
      builder: (addressController) {
        List<AddressModel?> addressList = [];
        if(AuthHelper.isLoggedIn() && addressController.addressList != null) {
          addressList = [];
          addressList.addAll(addressController.addressList!);
        }

        if(!AuthHelper.isLoggedIn()) {
          return const SizedBox();
        }
        return (addressController.addressList != null) ? addressList.isNotEmpty ? Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
              child: Text("my_address".tr, style: robotoBold.copyWith(fontSize: 14, color: Colors.black),),
            ),

            Padding(padding: const EdgeInsets.only(bottom: 20, right: 16, left: 16),
              child: SizedBox(
                height: 80,
                child: ListView.builder(
                  padding: const EdgeInsets.only(right: 8),
                  scrollDirection: Axis.horizontal,
                  itemCount: addressList.length,
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return  Container(
                      width: 300,
                      padding: const EdgeInsets.only(right: Dimensions.paddingSizeSmall),
                      child: AddressWidget(
                        address: addressList[index],
                        fromAddress: false,
                        onTap: () {
                          if(AddressHelper.getUserAddressFromSharedPref()!.id != addressList[index]!.id) {
                            Get.dialog(const CustomLoaderWidget(), barrierDismissible: false);
                            Get.find<LocationController>().saveAddressAndNavigate(
                              addressList[index], false, null, false, ResponsiveHelper.isDesktop(context),
                            );
                          }
                        },
                      ),
                    );
                  },
                ),
              ),
            )],
        ) : const AddAddressWidgetNew() : AddressShimmer(isEnabled: AuthHelper.isLoggedIn() && addressController.addressList == null);
      }
    );
  }
}