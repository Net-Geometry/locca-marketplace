import 'package:sixam_mart/controller/store_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/util/app_constants.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/view/base/custom_app_bar.dart';
import 'package:sixam_mart/view/base/product_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AllRestaurantScreen extends StatelessWidget {
  final bool isPopular;
  AllRestaurantScreen({@required this.isPopular});

  @override
  Widget build(BuildContext context) {
    if(isPopular) {
      Get.find<StoreController>().getPopularRestaurantList(false, 'all', false);
    }else {
      Get.find<StoreController>().getLatestRestaurantList(false, 'all', false);
    }

    return Scaffold(
      appBar: CustomAppBar(title: isPopular ? Get.find<SplashController>().configModel.moduleConfig.module.showRestaurantText
          ? 'popular_restaurants'.tr : 'popular_stores'.tr : '${'new_on'.tr} ${AppConstants.APP_NAME}'),
      body: RefreshIndicator(
        onRefresh: () async {
          if(isPopular) {
            await Get.find<StoreController>().getPopularRestaurantList(
              true, Get.find<StoreController>().type, false,
            );
          }else {
            await Get.find<StoreController>().getLatestRestaurantList(
              true, Get.find<StoreController>().type, false,
            );
          }
        },
        child: Scrollbar(child: SingleChildScrollView(child: Center(child: SizedBox(
          width: Dimensions.WEB_MAX_WIDTH,
          child: GetBuilder<StoreController>(builder: (restController) {
            return ProductView(
              isRestaurant: true, products: null,
              noDataText: Get.find<SplashController>().configModel.moduleConfig.module.showRestaurantText
                  ? 'no_restaurant_available'.tr : 'no_store_available'.tr,
              restaurants: isPopular ? restController.popularRestaurantList : restController.latestRestaurantList,
              type: restController.type, onVegFilterTap: (String type) {
                if(isPopular) {
                  Get.find<StoreController>().getPopularRestaurantList(true, type, true);
                }else {
                  Get.find<StoreController>().getLatestRestaurantList(true, type, true);
                }
              },
            );
          }),
        )))),
      ),
    );
  }
}
