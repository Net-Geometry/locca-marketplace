import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/features/favourite/controllers/favourite_controller.dart';
import 'package:sixam_mart/features/item/domain/models/item_model.dart';
import 'package:sixam_mart/features/texi_module_new/home/controllers/taxi_home_controller.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/vehicle_details_model.dart';
import 'package:sixam_mart/helper/auth_helper.dart';
import 'package:sixam_mart/common/widgets/custom_snackbar.dart';

class TaxiAddFavouriteView extends StatelessWidget {
  final VehicleModel? vehicle;
  final double? top, right;
  final double? left;
  final int? providerId;
  const TaxiAddFavouriteView({super.key, this.top = 15, this.right = 15, this.left, this.providerId, this.vehicle});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top, right: right, left: left,
      child: GetBuilder<TaxiHomeController>(builder: (taxiHomeController) {
        bool isWished;
        if(providerId != null) {
          isWished = taxiHomeController.wishProviderIdList.contains(providerId);
        } else {
          isWished = taxiHomeController.wishVehicleIdList.contains(vehicle!.id);
        }
        return InkWell(
          onTap: () {
            if(AuthHelper.isLoggedIn()) {
              // if(storeId != null) {
              //   isWished ? favouriteController.removeFromFavouriteList(storeId, true)
              //       : favouriteController.addToFavouriteList(null, storeId, true);
              // } else {
              //   isWished ? favouriteController.removeFromFavouriteList(item!.id, false)
              //       : favouriteController.addToFavouriteList(item, null, false);
              // }
              if(providerId != null) {
                isWished ? taxiHomeController.removeFromFavouriteList(providerId, true)
                    : taxiHomeController.addToFavouriteList(null, providerId, true);
              } else {
                isWished ? taxiHomeController.removeFromFavouriteList(vehicle!.id, false)
                    : taxiHomeController.addToFavouriteList(vehicle, null, false);
              }
            }else {
              showCustomSnackBar('you_are_not_logged_in'.tr);
            }
          },
          child: Icon(isWished ? Icons.favorite : Icons.favorite_border, color: Theme.of(context).primaryColor, size: 20),
        );
      }),
    );
  }
}