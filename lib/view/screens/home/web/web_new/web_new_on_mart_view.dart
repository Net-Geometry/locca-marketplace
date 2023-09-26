import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sixam_mart/controller/auth_controller.dart';
import 'package:sixam_mart/controller/location_controller.dart';
import 'package:sixam_mart/controller/store_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/controller/theme_controller.dart';
import 'package:sixam_mart/controller/wishlist_controller.dart';
import 'package:sixam_mart/data/model/response/module_model.dart';
import 'package:sixam_mart/data/model/response/store_model.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/app_constants.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/base/custom_snackbar.dart';
import 'package:sixam_mart/view/base/hover/on_hover.dart';
import 'package:sixam_mart/view/base/rating_bar.dart';
import 'package:sixam_mart/view/base/title_widget.dart';
import 'package:sixam_mart/view/screens/home/web/widgets/arrow_icon_button.dart';
import 'package:sixam_mart/view/screens/store/store_screen.dart';
import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:get/get.dart';

import '../../../../base/not_available_widget.dart';

class WebNewOnMartView extends StatelessWidget {
  const WebNewOnMartView({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    final ScrollController scrollController = ScrollController();

    return GetBuilder<StoreController>(builder: (storeController) {
      List<Store>? storeList = storeController.latestStoreList;

      return (storeList != null && storeList.isEmpty) ? const SizedBox() : Stack(children: [
          Column(children: [

            Padding(
              padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeDefault),
              child: TitleWidget(
                title: '${'new_on'.tr} ${AppConstants.appName}',
                onTap: () => Get.toNamed(RouteHelper.getAllStoreRoute('latest')),
              ),
            ),

            SizedBox(
              height: 150, width: Get.width,
              child: storeList != null ? ListView.builder(
                controller: scrollController,
                physics: const BouncingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                itemCount: storeList.length > 10 ? 10 : storeList.length,
                itemBuilder: (context, index){
                  double distance = Get.find<LocationController>().getRestaurantDistance(
                    LatLng(double.parse(storeList[index].latitude!), double.parse(storeList[index].longitude!)),
                  );
                  return Padding(
                    padding: EdgeInsets.only(left: index == 0 ? 0 : Dimensions.paddingSizeSmall, bottom: Dimensions.paddingSizeExtraSmall),
                    child: InkWell(
                      onTap: () {
                        if(Get.find<SplashController>().moduleList != null) {
                          for(ModuleModel module in Get.find<SplashController>().moduleList!) {
                            if(module.id == storeList[index].moduleId) {
                              Get.find<SplashController>().setModule(module);
                              break;
                            }
                          }
                        }
                        Get.toNamed(
                          RouteHelper.getStoreRoute(id: storeList[index].id, page: 'store'),
                          arguments: StoreScreen(store: storeList[index], fromModule: false),
                        );
                      },
                      child: Stack(
                        children: [

                          OnHover(
                            isItem: true,
                            child: Container(
                              height: 150, width: 300,
                              padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                              decoration: BoxDecoration(
                                color: Theme.of(context).cardColor,
                                borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                              ),
                              child: Column(children: [

                                Expanded(
                                    flex: 5,
                                    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [

                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                        child: CustomImage(
                                          image: '${Get.find<SplashController>().configModel!.baseUrls!.storeCoverPhotoUrl}''/${storeList[index].coverPhoto}',
                                          height: 90, width: 90, fit: BoxFit.cover,
                                        ),
                                      ),
                                      const SizedBox(width: Dimensions.paddingSizeSmall),

                                      Expanded(
                                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                                          Text(storeList[index].name ?? '', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall),
                                            maxLines: 1, overflow: TextOverflow.ellipsis,
                                          ),

                                          RatingBar(
                                            rating: storeList[index].avgRating,
                                            ratingCount: storeList[index].ratingCount,
                                            size: 12,
                                          ),

                                          //TODO : This is open now part or close now part
                                          Row(mainAxisAlignment: MainAxisAlignment.start, children: [

                                            Image.asset(Images.clockIcon, height: 15, width: 15, color: storeController.isOpenNow(storeList[index]) ? const Color(0xffECA507) : Theme.of(context).colorScheme.error),
                                            const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                                            Text(storeController.isOpenNow(storeList[index]) ? 'open_now'.tr : 'closed_now'.tr, style: robotoRegular.copyWith(color: storeController.isOpenNow(storeList[index]) ? const Color(0xffECA507) : Theme.of(context).colorScheme.error, fontSize: Dimensions.fontSizeSmall)),
                                          ]),

                                          Row(children: [

                                            Icon(Icons.storefront, size: 15, color: Theme.of(context).primaryColor),
                                            const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                                            Expanded(
                                              child: Text(storeList[index].address ?? '',
                                                style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).primaryColor),
                                                maxLines: 1, overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ]),

                                        ]),
                                      ),

                                      GetBuilder<WishListController>(builder: (wishController) {
                                        bool isWished = wishController.wishStoreIdList.contains(storeList[index].id);
                                        return InkWell(
                                          onTap: () {
                                            if(Get.find<AuthController>().isLoggedIn()) {
                                              isWished ? wishController.removeFromWishList(storeList[index].id, true) : wishController.addToWishList(null, storeList[index], true);
                                            }else {
                                              showCustomSnackBar('you_are_not_logged_in'.tr);
                                            }
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                            decoration: BoxDecoration(
                                              color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                            ),
                                            child: Icon(
                                              isWished ? Icons.favorite : Icons.favorite_border,  size: 20,
                                              color: isWished ? Theme.of(context).primaryColor : Theme.of(context).disabledColor,
                                            ),
                                          ),
                                        );
                                      }),
                                    ]),
                                ),
                                const SizedBox(height: Dimensions.paddingSizeSmall),

                                Expanded(
                                  flex: 2,
                                  child: Row(children: [

                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall, vertical: 3),
                                      decoration: BoxDecoration(
                                        color: Theme.of(context).primaryColor.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(Dimensions.radiusExtraLarge),
                                      ),
                                      child: Row(children: [

                                        Image.asset(Images.distanceLine, height: 15, width: 15),
                                        const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                                        Text(
                                          '${distance > 100 ? '100+' : distance.toStringAsFixed(2)} ${'km'.tr}',
                                          style: robotoBold.copyWith(color: Theme.of(context).primaryColor),
                                        ),
                                        const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                                        Text('from_you'.tr, style: robotoRegular.copyWith(color: Theme.of(context).primaryColor)),
                                      ]),
                                    ),
                                  ]),
                                ),
                              ]),
                            ),
                          ),

                          Positioned(
                            top: 7, left: 0,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall, vertical: 2),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(Dimensions.radiusExtraLarge),
                                color: Theme.of(context).primaryColor,
                              ),
                              child: Text('new'.tr, style: robotoMedium.copyWith(color: Theme.of(context).cardColor, fontSize: Dimensions.fontSizeSmall)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ) : WebNewOnMartShimmer(storeController: storeController),
            ),
          ]),

          Positioned(
            top: 110, right: 0,
            child: ArrowIconButton(
              onTap: () => scrollController.animateTo(scrollController.position.maxScrollExtent, duration: const Duration(milliseconds: 500), curve: Curves.easeInOut),
            ),
          ),
      ]);
    });
  }
}

class WebNewOnMartShimmer extends StatelessWidget {
  final StoreController storeController;
  const WebNewOnMartShimmer({Key? key, required this.storeController}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: ScrollController(),
      physics: const BouncingScrollPhysics(),
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.only(left: Dimensions.paddingSizeSmall),
      itemCount: 10,
      itemBuilder: (context, index){
        return Padding(
          padding: const EdgeInsets.only(right: Dimensions.paddingSizeSmall, bottom: 5),
          child: Container(
            height: 150, width: 300,
            padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
              boxShadow: [BoxShadow(
                color: Colors.grey[Get.find<ThemeController>().darkTheme ? 400 : 300]!, blurRadius: 3, spreadRadius: 0.1,
              )],
            ),
            child: Column(children: [

              Expanded(
                flex: 5,
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [

                  ClipRRect(
                    borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                    child: Shimmer(
                      duration: const Duration(seconds: 2),
                      enabled: true,
                      direction: const ShimmerDirection.fromLTRB(),
                      child: Container(
                        height: 90, width: 90,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: Dimensions.paddingSizeSmall),

                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                      Shimmer(
                        duration: const Duration(seconds: 2),
                        enabled: true,
                        direction: const ShimmerDirection.fromLTRB(),
                        child: Container(
                          height: 10, width: 100,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                          ),
                        ),
                      ),

                      Shimmer(
                        duration: const Duration(seconds: 2),
                        enabled: true,
                        direction: const ShimmerDirection.fromLTRB(),
                        child: Container(
                          height: 10, width: 100,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                          ),
                        ),
                      ),

                      Shimmer(
                        duration: const Duration(seconds: 2),
                        enabled: true,
                        direction: const ShimmerDirection.fromLTRB(),
                        child: Container(
                          height: 10, width: 100,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                          ),
                        ),
                      ),

                      Shimmer(
                        duration: const Duration(seconds: 2),
                        enabled: true,
                        direction: const ShimmerDirection.fromLTRB(),
                        child: Container(
                          height: 10, width: 100,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                          ),
                        ),
                      ),
                    ]),
                  ),
                  Container(
                    padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                      ),
                      child: Shimmer(
                        duration: const Duration(seconds: 2),
                        enabled: true,
                        direction: const ShimmerDirection.fromLTRB(),
                        child: Icon(
                          Icons.favorite_border,  size: 20,
                          color: Theme.of(context).disabledColor,
                        ),
                      ),
                    ),
                ]),
              ),
              const SizedBox(height: Dimensions.paddingSizeSmall),

              Expanded(
                flex: 2,
                child: Row(children: [

                  Shimmer(
                    duration: const Duration(seconds: 2),
                    enabled: true,
                    direction: const ShimmerDirection.fromLTRB(),
                    child: Container(
                      height: 10, width: 100,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                      ),
                    ),
                  ),
                ]),
              ),
            ]),
          ),
        );
      },
    );
  }
}

