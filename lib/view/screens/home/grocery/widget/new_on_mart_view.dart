import 'package:sixam_mart/controller/auth_controller.dart';
import 'package:sixam_mart/controller/store_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/controller/wishlist_controller.dart';
import 'package:sixam_mart/data/model/response/module_model.dart';
import 'package:sixam_mart/data/model/response/store_model.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/app_constants.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_button.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/base/custom_snackbar.dart';
import 'package:sixam_mart/view/base/rating_bar.dart';
import 'package:sixam_mart/view/base/title_widget.dart';
import 'package:sixam_mart/view/screens/store/store_screen.dart';
import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:get/get.dart';

class NewOnMartView extends StatelessWidget {
  const NewOnMartView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SplashController>(builder: (splashController) {
      bool isPharmacy = splashController.module != null && splashController.module!.moduleType.toString() == 'pharmacy';
      bool isShop = splashController.module != null && splashController.module!.moduleType.toString() == 'ecommerce';

        return GetBuilder<StoreController>(builder: (storeController) {
          List<Store>? storeList = storeController.latestStoreList;

          return (storeList != null && storeList.isEmpty) ? const SizedBox() : Padding(
            padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeDefault),
            child: Column(children: [

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
                child: TitleWidget(
                  title: '${'new_on'.tr} ${AppConstants.appName}',
                  onTap: () => Get.toNamed(RouteHelper.getAllStoreRoute('latest')),
                ),
              ),

              (isPharmacy || isShop) ? SizedBox(
                height: 215,
                child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.only(top: Dimensions.paddingSizeDefault, bottom: Dimensions.paddingSizeExtraSmall),
                    itemCount: 10,
                    itemBuilder: (context, index){
                      return Padding(
                        padding: const EdgeInsets.only(left: Dimensions.paddingSizeDefault),
                        child: Stack(
                          children: [
                            Container(
                              width: 245,
                              decoration: BoxDecoration(
                                color: Theme.of(context).cardColor,
                                borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                                boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 1, blurRadius: 7, offset: const Offset(0, 1))],
                              ),
                              child: Column(children: [
                                Expanded(
                                  flex: 1,
                                  child: ClipRRect(
                                    borderRadius: const BorderRadius.only(topLeft: Radius.circular(Dimensions.radiusDefault), topRight: Radius.circular(Dimensions.radiusDefault)),
                                    child: Stack(clipBehavior: Clip.none, children: [
                                      const CustomImage(
                                        image: '',
                                        fit: BoxFit.cover, height: double.infinity, width: double.infinity,
                                      ),

                                      Positioned(
                                        top: 15, left: 0,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall, vertical: 2),
                                          decoration: BoxDecoration(
                                            borderRadius: const BorderRadius.only(topRight: Radius.circular(Dimensions.radiusSmall), bottomRight: Radius.circular(Dimensions.radiusSmall)),
                                            color: Theme.of(context).colorScheme.error.withOpacity(0.8),
                                          ),
                                          child: Text('New'.tr, style: robotoBold.copyWith(color: Theme.of(context).cardColor, fontSize: Dimensions.fontSizeSmall)),
                                        ),
                                      ),

                                      Positioned(
                                        top: 15, right: 15,
                                        child: Container(
                                          padding: const EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Theme.of(context).cardColor.withOpacity(0.8),
                                          ),
                                          child: Icon(Icons.favorite_border, color: Theme.of(context).primaryColor, size: 20),
                                        ),
                                      ),
                                    ]),
                                  ),
                                ),

                                Expanded(
                                  flex: 1,
                                  child: Column(children: [
                                    Expanded(
                                      flex: 2,
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 95),
                                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                          Expanded(child: Text('Peoples Care Pharmacy', maxLines: 1, overflow: TextOverflow.ellipsis, style: robotoMedium)),
                                          const SizedBox(height: 2),

                                          Row(children: [
                                            const Icon(Icons.location_on_outlined, color: Colors.blue, size: 15),
                                            const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                                            Expanded(child: Text('76A eighth evenue, New', maxLines: 1, overflow: TextOverflow.ellipsis, style: robotoRegular.copyWith(color: Theme.of(context).disabledColor, fontSize: Dimensions.fontSizeExtraSmall))),
                                          ]),
                                        ]),
                                      ),
                                    ),

                                    Expanded(
                                      flex: 3,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
                                        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(vertical: 3, horizontal: Dimensions.paddingSizeExtraSmall),
                                            decoration: BoxDecoration(
                                              color: Theme.of(context).primaryColor.withOpacity(0.1),
                                              borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
                                              boxShadow: [BoxShadow(color: Theme.of(context).disabledColor.withOpacity(0.1), spreadRadius: 1, blurRadius: 3)],
                                            ),
                                            child: Row(children: [

                                              Image.asset(Images.distanceLine, height: 15, width: 15),
                                              const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                                              Text("8 km", style: robotoBold.copyWith(color: Theme.of(context).primaryColor, fontSize: Dimensions.fontSizeExtraSmall)),
                                              const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                                              Text('from_you'.tr, style: robotoRegular.copyWith(color: Theme.of(context).primaryColor, fontSize: Dimensions.fontSizeExtraSmall)),
                                            ]),
                                          ),

                                          CustomButton(
                                            height: 30, width: 65,
                                            radius: Dimensions.radiusSmall,
                                            onPressed: () {},
                                            buttonText: 'visit'.tr,
                                            color: Theme.of(context).primaryColor,
                                            textColor: Theme.of(context).cardColor,
                                            fontSize: Dimensions.fontSizeSmall,
                                          ),
                                        ]),
                                      ),
                                    ),
                                  ]),
                                ),
                              ]),
                            ),

                            Positioned(
                              top: 60, left: 15,
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Container(
                                    height: 65, width: 65,
                                    padding: const EdgeInsets.all(2),
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).cardColor.withOpacity(0.5),
                                      borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                      child: const CustomImage(
                                        image: '',
                                        fit: BoxFit.cover, height: double.infinity, width: double.infinity,
                                      ),
                                    ),
                                  ),

                                  Positioned(
                                    bottom: -5, right: 5, left: 5,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Theme.of(context).cardColor,
                                        borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                                      ),
                                      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                                        Text('4.5', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall)),
                                        const SizedBox(width: 3),

                                        Icon(Icons.star, color: Theme.of(context).primaryColor, size: 15),
                                      ]),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
              ) : SizedBox(
                height: 110,
                child: storeList != null ? ListView.builder(
                  controller: ScrollController(),
                  physics: const BouncingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(left: Dimensions.paddingSizeSmall),
                  itemCount: storeList.length > 10 ? 10 : storeList.length,
                  itemBuilder: (context, index){
                    return Padding(
                      padding: const EdgeInsets.only(right: Dimensions.paddingSizeSmall, bottom: 5),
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
                        child: Container(
                          height: 110, width: 290,
                          padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                            boxShadow: ResponsiveHelper.isMobile(context) ? [BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 1, blurRadius: 7, offset: const Offset(0, 1))] : null,
                          ),
                          child: Column(children: [

                            Expanded(
                                flex: 5,
                                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [

                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                    child: CustomImage(
                                      image: '${Get.find<SplashController>().configModel!.baseUrls!.storeCoverPhotoUrl}''/${storeList[index].coverPhoto}',
                                      height: 50, width: 50, fit: BoxFit.cover,
                                    ),
                                  ),
                                  const SizedBox(width: Dimensions.paddingSizeSmall),

                                  Expanded(
                                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                                      Text(storeList[index].name ?? '', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall),
                                        maxLines: 1, overflow: TextOverflow.ellipsis,
                                      ),
                                      //storeController.isOpenNow(storeList[index]) ? const SizedBox() : const NotAvailableWidget(isStore: true),
                                      const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                                      RatingBar(
                                        rating: storeList[index].avgRating,
                                        ratingCount: storeList[index].ratingCount,
                                        size: 12,
                                      ),
                                      const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                                      Text(storeList[index].address ?? '',
                                        style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeExtraSmall),
                                        maxLines: 1, overflow: TextOverflow.ellipsis,
                                      ),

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
                                          isWished ? Icons.favorite : Icons.favorite_border,  size: 15,
                                          color: isWished ? Theme.of(context).primaryColor : Theme.of(context).disabledColor,
                                        ),
                                      ),
                                    );
                                  }),
                                ]),
                            ),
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

                                    Text("8 km", style: robotoBold.copyWith(color: Theme.of(context).primaryColor)),
                                    const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                                    Text('from_you'.tr, style: robotoRegular.copyWith(color: Theme.of(context).primaryColor)),
                                  ]),
                                ),
                                const Spacer(),

                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).cardColor,
                                    borderRadius: BorderRadius.circular(Dimensions.radiusExtraLarge),
                                  ),
                                  child: Row(children: [

                                    Image.asset(Images.clockIcon, height: 15, width: 15),
                                    const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                                    Text('open_now'.tr, style: robotoBold.copyWith(color: const Color(0xffECA507))),
                                  ]),
                                ),
                              ]),
                            ),
                          ]),
                        ),
                      ),
                    );
                  },
                ) : PopularStoreShimmer(storeController: storeController),
              ),
            ]),
          );
        });
      }
    );
  }
}
class PopularStoreShimmer extends StatelessWidget {
  final StoreController storeController;
  const PopularStoreShimmer({Key? key, required this.storeController}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const BouncingScrollPhysics(),
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.only(left: Dimensions.paddingSizeSmall),
      itemCount: 10,
      itemBuilder: (context, index){
        return Container(
          height: 150, width: 200,
          margin: const EdgeInsets.only(right: Dimensions.paddingSizeSmall, bottom: 5),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
              boxShadow: [BoxShadow(color: Colors.grey[300]!, blurRadius: 10, spreadRadius: 1)],
          ),
          child: Shimmer(
            duration: const Duration(seconds: 2),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

              Container(
                height: 90, width: 200,
                decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(Dimensions.radiusSmall)),
                    color: Colors.grey[300],
                ),
              ),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [

                    Container(height: 10, width: 100, color: Colors.grey[300]),
                    const SizedBox(height: 5),

                    Container(height: 10, width: 130, color: Colors.grey[300]),
                    const SizedBox(height: 5),

                    const RatingBar(rating: 0.0, size: 12, ratingCount: 0),
                  ]),
                ),
              ),
            ]),
          ),
        );
      },
    );
  }
}

