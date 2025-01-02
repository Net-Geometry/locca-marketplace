import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/features/favourite/controllers/favourite_controller.dart';
import 'package:sixam_mart/features/item/domain/models/item_model.dart';
import 'package:sixam_mart/features/texi_module_new/home/controllers/taxi_home_controller.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/vehicle_details_model.dart';
import 'package:sixam_mart/helper/auth_helper.dart';
import 'package:sixam_mart/common/widgets/custom_snackbar.dart';

class AddFavouriteView extends StatelessWidget {
  final Item? item;
  final VehicleModel? vehicle;
  final double? top, right;
  final double? left;
  final int? storeId;
  final bool isVehicle;
  const AddFavouriteView({super.key, this.item, this.top = 15, this.right = 15, this.left, this.storeId, this.vehicle, this.isVehicle = false});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top, right: right, left: left,
      // child: isVehicle ? GetBuilder<FavouriteController>(builder: (favouriteController) {
      child: GetBuilder<FavouriteController>(builder: (favouriteController) {
        bool isWished;
        if(storeId != null) {
          isWished = favouriteController.wishStoreIdList.contains(storeId);
        } else {
          isWished = favouriteController.wishItemIdList.contains(item!.id);
        }
        return InkWell(
          onTap: () {
            if(AuthHelper.isLoggedIn()) {
              if(storeId != null) {
                isWished ? favouriteController.removeFromFavouriteList(storeId, true)
                    : favouriteController.addToFavouriteList(null, storeId, true);
              } else {
                isWished ? favouriteController.removeFromFavouriteList(item!.id, false)
                    : favouriteController.addToFavouriteList(item, null, false);
              }
            }else {
              showCustomSnackBar('you_are_not_logged_in'.tr);
            }
          },
          child: Icon(isWished ? Icons.favorite : Icons.favorite_border, color: Theme.of(context).primaryColor, size: 20),
        );
      })
      //     : GetBuilder<TaxiHomeController>(builder: (taxiHomeController) {
      //   bool isWished;
      //   isWished = taxiHomeController.wishVehicleIdList.contains(item!.id);
      //   return InkWell(
      //     onTap: () {
      //       if(AuthHelper.isLoggedIn()) {
      //
      //         taxiHomeController.addToFavouriteList(vehicle);
      //         // isWished ? taxiHomeController.removeFromFavouriteList(item!.id, false)
      //         //     : taxiHomeController.addToFavouriteList(item, null, false);
      //       }else {
      //         showCustomSnackBar('you_are_not_logged_in'.tr);
      //       }
      //     },
      //     child: Icon(isWished ? Icons.favorite : Icons.favorite_border, color: Theme.of(context).primaryColor, size: 20),
      //   );
      // }) ,
    );
  }
}
