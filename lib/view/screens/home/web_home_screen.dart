import 'package:sixam_mart/controller/banner_controller.dart';
import 'package:sixam_mart/controller/campaign_controller.dart';
import 'package:sixam_mart/controller/category_controller.dart';
import 'package:sixam_mart/controller/item_controller.dart';
import 'package:sixam_mart/controller/store_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/screens/home/web/web_banner_view.dart';
import 'package:sixam_mart/view/screens/home/web/web_popular_food_view.dart';
import 'package:sixam_mart/view/screens/home/web/web_category_view.dart';
import 'package:sixam_mart/view/screens/home/web/web_campaign_view.dart';
import 'package:sixam_mart/view/screens/home/web/web_popular_restaurant_view.dart';
import 'package:sixam_mart/view/screens/home/widget/restaurant_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/view/screens/home/widget/store_category_widget.dart';

class WebHomeScreen extends StatelessWidget {
  final ScrollController scrollController;
  WebHomeScreen({@required this.scrollController});

  @override
  Widget build(BuildContext context) {
    Get.find<BannerController>().setCurrentIndex(0, false);

    return GetBuilder<SplashController>(builder: (splashController) {
      return SingleChildScrollView(
        controller: scrollController,
        physics: AlwaysScrollableScrollPhysics(),
        child: splashController.storeCategoryID != null ? Column(children: [

          GetBuilder<BannerController>(builder: (bannerController) {
            return bannerController.bannerImageList == null ? WebBannerView(bannerController: bannerController)
                : bannerController.bannerImageList.length == 0 ? SizedBox() : WebBannerView(bannerController: bannerController);
          }),

          Center(child: SizedBox(width: Dimensions.WEB_MAX_WIDTH, child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [

            GetBuilder<CategoryController>(builder: (categoryController) {
              return categoryController.categoryList == null ? WebCategoryView(categoryController: categoryController)
                  : categoryController.categoryList.length == 0 ? SizedBox() : WebCategoryView(categoryController: categoryController);
            }),
            SizedBox(width: Dimensions.PADDING_SIZE_LARGE),

            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                GetBuilder<StoreController>(builder: (restController) {
                  return restController.popularRestaurantList == null ? WebPopularRestaurantView(restController: restController, isPopular: true)
                      : restController.popularRestaurantList.length == 0 ? SizedBox() : WebPopularRestaurantView(restController: restController, isPopular: true);
                }),

                GetBuilder<CampaignController>(builder: (campaignController) {
                  return campaignController.itemCampaignList == null ? WebCampaignView(campaignController: campaignController)
                      : campaignController.itemCampaignList.length == 0 ? SizedBox() : WebCampaignView(campaignController: campaignController);
                }),

                GetBuilder<ItemController>(builder: (productController) {
                  return productController.popularProductList == null ? WebPopularFoodView(productController: productController, isPopular: true)
                      : productController.popularProductList.length == 0 ? SizedBox() : WebPopularFoodView(productController: productController, isPopular: true);
                }),

                GetBuilder<StoreController>(builder: (restController) {
                  return restController.latestRestaurantList == null ? WebPopularRestaurantView(restController: restController, isPopular: false)
                      : restController.latestRestaurantList.length == 0 ? SizedBox() : WebPopularRestaurantView(restController: restController, isPopular: false);
                }),

                GetBuilder<ItemController>(builder: (productController) {
                  return productController.reviewedProductList == null ? WebPopularFoodView(productController: productController, isPopular: false)
                      : productController.reviewedProductList.length == 0 ? SizedBox() : WebPopularFoodView(productController: productController, isPopular: false);
                }),

                Padding(
                  padding: EdgeInsets.fromLTRB(10, 20, 0, 5),
                  child: GetBuilder<StoreController>(builder: (restaurantController) {
                    return Row(children: [
                      Expanded(child: Text(
                        Get.find<SplashController>().configModel.moduleConfig.module.showRestaurantText
                            ? 'all_restaurants'.tr : 'all_stores'.tr,
                        style: robotoMedium.copyWith(fontSize: 24),
                      )),
                      restaurantController.restaurantList != null ? PopupMenuButton(
                        itemBuilder: (context) {
                          return [
                            PopupMenuItem(value: 'all', child: Text('all'.tr), textStyle: robotoMedium.copyWith(
                              color: restaurantController.restaurantType == 'all'
                                  ? Theme.of(context).textTheme.bodyText1.color : Theme.of(context).disabledColor,
                            )),
                            PopupMenuItem(value: 'take_away', child: Text('take_away'.tr), textStyle: robotoMedium.copyWith(
                              color: restaurantController.restaurantType == 'take_away'
                                  ? Theme.of(context).textTheme.bodyText1.color : Theme.of(context).disabledColor,
                            )),
                            PopupMenuItem(value: 'delivery', child: Text('delivery'.tr), textStyle: robotoMedium.copyWith(
                              color: restaurantController.restaurantType == 'delivery'
                                  ? Theme.of(context).textTheme.bodyText1.color : Theme.of(context).disabledColor,
                            )),
                          ];
                        },
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.RADIUS_SMALL)),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: Dimensions.PADDING_SIZE_SMALL),
                          child: Icon(Icons.filter_list),
                        ),
                        onSelected: (value) => restaurantController.setRestaurantType(value),
                      ) : SizedBox(),
                    ]);
                  }),
                ),
                RestaurantView(scrollController: scrollController),

              ]),
            ),

          ]))),
        ]) : Center(child: SizedBox(width: 500, child: Dialog(
          child: SingleChildScrollView(child: StoreCategoryWidget(splashController: splashController)),
        ))),
      );
    });
  }
}

class SliverDelegate extends SliverPersistentHeaderDelegate {
  Widget child;

  SliverDelegate({@required this.child});

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return child;
  }

  @override
  double get maxExtent => 50;

  @override
  double get minExtent => 50;

  @override
  bool shouldRebuild(SliverDelegate oldDelegate) {
    return oldDelegate.maxExtent != 50 || oldDelegate.minExtent != 50 || child != oldDelegate.child;
  }
}
