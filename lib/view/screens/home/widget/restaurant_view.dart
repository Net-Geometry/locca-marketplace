import 'package:sixam_mart/controller/store_controller.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/view/base/product_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RestaurantView extends StatelessWidget {
  final ScrollController scrollController;
  RestaurantView({this.scrollController});

  @override
  Widget build(BuildContext context) {
    Get.find<StoreController>().setOffset(1);
    scrollController?.addListener(() {
      if (scrollController.position.pixels == scrollController.position.maxScrollExtent
          && Get.find<StoreController>().restaurantList != null
          && !Get.find<StoreController>().isLoading) {
        int pageSize = (Get.find<StoreController>().popularPageSize / 10).ceil();
        if (Get.find<StoreController>().offset < pageSize) {
          Get.find<StoreController>().setOffset(Get.find<StoreController>().offset+1);
          print('end of the page');
          Get.find<StoreController>().showBottomLoader();
          Get.find<StoreController>().getRestaurantList(Get.find<StoreController>().offset.toString(), false);
        }
      }
    });
    return GetBuilder<StoreController>(builder: (restController) {
      return Column(children: [
        ProductView(
          isRestaurant: true, products: null, restaurants: restController.restaurantList,
          padding: EdgeInsets.symmetric(
            horizontal: ResponsiveHelper.isDesktop(context) ? Dimensions.PADDING_SIZE_EXTRA_SMALL : Dimensions.PADDING_SIZE_SMALL,
            vertical: ResponsiveHelper.isDesktop(context) ? Dimensions.PADDING_SIZE_EXTRA_SMALL : 0,
          ),
        ),

        restController.isLoading ? Center(child: Padding(
          padding: EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
          child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).primaryColor)),
        )) : SizedBox(),
      ]);
    });
  }
}
