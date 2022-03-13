import 'package:sixam_mart/controller/item_controller.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/view/base/custom_app_bar.dart';
import 'package:sixam_mart/view/base/product_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PopularFoodScreen extends StatelessWidget {
  final bool isPopular;
  PopularFoodScreen({@required this.isPopular});

  @override
  Widget build(BuildContext context) {
    if(isPopular) {
      Get.find<ItemController>().getPopularProductList(true, Get.find<ItemController>().popularType, false);
    }else {
      Get.find<ItemController>().getReviewedProductList(true, Get.find<ItemController>().reviewType, false);
    }

    return Scaffold(
      appBar: CustomAppBar(title: isPopular ? 'popular_items_nearby'.tr : 'best_reviewed_item'.tr, showCart: true),
      body: Scrollbar(child: SingleChildScrollView(child: Center(child: SizedBox(
        width: Dimensions.WEB_MAX_WIDTH,
        child: GetBuilder<ItemController>(builder: (productController) {
          return ProductView(
            isRestaurant: false, restaurants: null, type: isPopular ? productController.popularType : productController.reviewType,
            products: isPopular ? productController.popularProductList : productController.reviewedProductList,
            onVegFilterTap: (String type) {
              if(isPopular) {
                productController.getPopularProductList(true, type, true);
              }else {
                productController.getReviewedProductList(true, type, true);
              }
            },
          );
        }),
      )))),
    );
  }
}
