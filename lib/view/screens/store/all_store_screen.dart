import 'package:sixam_mart/controller/store_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/util/app_constants.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/view/base/custom_app_bar.dart';
import 'package:sixam_mart/view/base/item_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AllStoreScreen extends StatefulWidget {
  final bool isPopular;
  AllStoreScreen({@required this.isPopular});

  @override
  State<AllStoreScreen> createState() => _AllStoreScreenState();
}

class _AllStoreScreenState extends State<AllStoreScreen> {

  @override
  void initState() {
    super.initState();

    if(widget.isPopular) {
      Get.find<StoreController>().getPopularStoreList(false, 'all', false);
    }else {
      Get.find<StoreController>().getLatestStoreList(false, 'all', false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: widget.isPopular ? Get.find<SplashController>().configModel.moduleConfig.module.showRestaurantText
          ? 'popular_restaurants'.tr : 'popular_stores'.tr : '${'new_on'.tr} ${AppConstants.APP_NAME}'),
      body: RefreshIndicator(
        onRefresh: () async {
          if(widget.isPopular) {
            await Get.find<StoreController>().getPopularStoreList(
              true, Get.find<StoreController>().type, false,
            );
          }else {
            await Get.find<StoreController>().getLatestStoreList(
              true, Get.find<StoreController>().type, false,
            );
          }
        },
        child: Scrollbar(child: SingleChildScrollView(child: Center(child: SizedBox(
          width: Dimensions.WEB_MAX_WIDTH,
          child: GetBuilder<StoreController>(builder: (storeController) {
            return ItemsView(
              isStore: true, items: null,
              noDataText: Get.find<SplashController>().configModel.moduleConfig.module.showRestaurantText
                  ? 'no_restaurant_available'.tr : 'no_store_available'.tr,
              stores: widget.isPopular ? storeController.popularStoreList : storeController.latestStoreList,
              type: storeController.type, onVegFilterTap: (String type) {
                if(widget.isPopular) {
                  Get.find<StoreController>().getPopularStoreList(true, type, true);
                }else {
                  Get.find<StoreController>().getLatestStoreList(true, type, true);
                }
              },
            );
          }),
        )))),
      ),
    );
  }
}
