import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/auth_controller.dart';
import 'package:sixam_mart/controller/wishlist_controller.dart';
import 'package:sixam_mart/data/model/response/item_model.dart';
import 'package:sixam_mart/view/base/custom_snackbar.dart';

class AddFavouriteView extends StatelessWidget {
  final Item item;
  final double top, right;
  const AddFavouriteView({Key? key, required this.item, this.top = 15, this.right = 15}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top, right: right,
      child: GetBuilder<WishListController>(builder: (wishController) {
        bool isWished = wishController.wishItemIdList.contains(item.id);
        return InkWell(
          onTap: () {
            if(Get.find<AuthController>().isLoggedIn()) {
              isWished ? wishController.removeFromWishList(item.id, false)
                  : wishController.addToWishList(item, null, false);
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
