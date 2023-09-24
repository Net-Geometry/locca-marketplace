import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:sixam_mart/controller/auth_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/controller/store_controller.dart';
import 'package:sixam_mart/controller/wishlist_controller.dart';
import 'package:sixam_mart/data/model/response/store_model.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/base/custom_snackbar.dart';
import 'package:sixam_mart/view/base/discount_tag.dart';
import 'package:sixam_mart/view/base/hover/on_hover.dart';
import 'package:sixam_mart/view/base/title_widget.dart';
import 'package:sixam_mart/view/screens/home/web/widgets/arrow_icon_button.dart';

class WebBestStoreNearbyView extends StatelessWidget {
  const WebBestStoreNearbyView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ScrollController scrollController = ScrollController();

    return GetBuilder<SplashController>(builder: (splashController) {
      bool isPharmacy = splashController.module != null && splashController.module!.moduleType.toString() == 'pharmacy';

      return Container(
        margin: const EdgeInsets.only(top: Dimensions.paddingSizeLarge),
        decoration: BoxDecoration(
          color: isPharmacy ? null : Theme.of(context).disabledColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(isPharmacy ? 0 : Dimensions.radiusSmall),
        ),
        child: Column(children: [

          Padding(
            padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
            child: TitleWidget(
              title: isPharmacy ? 'featured_store'.tr : 'best_store_nearby'.tr,
              ///TODO: need to add see_all button
              onTap: () {},
            ),
          ),

          Stack(children: [
            GetBuilder<StoreController>(builder: (storeController) {
              List<Store>? storeList = storeController.popularStoreList;
              return SizedBox(
                height: 160, width: Get.width,
                child: storeList != null && storeList.isNotEmpty ? ListView.builder(
                  controller: scrollController,
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(vertical: Dimensions.paddingSizeDefault, horizontal: isPharmacy ? 0 : Dimensions.paddingSizeDefault),
                  itemCount: storeList.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(left: index == 0 ? 0 : Dimensions.paddingSizeDefault),
                      child: OnHover(
                        isItem: true,
                        child: Container(
                          height: 160, width: 275,
                          padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                            border: isPharmacy ? null : Border.all(color: Theme.of(context).primaryColor.withOpacity(0.2), width: 2),
                            boxShadow: [BoxShadow(color: Theme.of(context).disabledColor.withOpacity(0.1), spreadRadius: 1, blurRadius: 3)],
                          ),
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                            Expanded(
                              flex: 6,
                              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [

                                Container(
                                  height: 70, width: 70,
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).cardColor,
                                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                                    border: isPharmacy ? null : Border.all(color: Theme.of(context).primaryColor.withOpacity(0.2), width: 2),
                                  ),
                                  child: Stack(children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                                      child: CustomImage(
                                        image: '${Get.find<SplashController>().configModel!.baseUrls!.storeCoverPhotoUrl}'
                                            '/${storeList[index].coverPhoto}',
                                        fit: BoxFit.cover, height: double.infinity, width: double.infinity,
                                      ),
                                    ),

                                    //TODO: Place Offer Tag
                                    isPharmacy ? Positioned(
                                      top: 5, left: isPharmacy ? 0 : 5,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall, vertical: 2),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.only(topLeft: Radius.circular(isPharmacy ? 0 : Dimensions.radiusExtraLarge), topRight: Radius.circular(isPharmacy ? Dimensions.radiusSmall : Dimensions.radiusExtraLarge),
                                              bottomLeft: Radius.circular(isPharmacy ? 0 : Dimensions.radiusExtraLarge), bottomRight: Radius.circular(isPharmacy ? Dimensions.radiusSmall : Dimensions.radiusExtraLarge)),
                                          color: isPharmacy ? Theme.of(context).primaryColor : Theme.of(context).colorScheme.error.withOpacity(0.3),
                                        ),
                                        child: Text(isPharmacy ? 'New'.tr : '-23%', style: robotoBold.copyWith(color: isPharmacy ? Theme.of(context).cardColor : Theme.of(context).colorScheme.error.withOpacity(0.6), fontSize: Dimensions.fontSizeSmall)),
                                      ),
                                    ) : DiscountTag(
                                      discount: storeController.getDiscount(storeList[index]),
                                      discountType: storeController.getDiscountType(storeList[index]),
                                      freeDelivery: storeList[index].freeDelivery,
                                    ),

                                  ]),
                                ),
                                const SizedBox(width: Dimensions.paddingSizeDefault),

                                ///TODO: need start_from value
                                Expanded(
                                  flex: 9,
                                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                                    isPharmacy ? Text('Medical Care Pharmacy vvvvvv', maxLines: 1, overflow: TextOverflow.ellipsis, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall)) : Row(children: [

                                      Text('start_from'.tr, style: robotoRegular.copyWith(color: Theme.of(context).disabledColor, fontSize: Dimensions.fontSizeSmall)),
                                      const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                                      Text('25', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeSmall)),

                                    ]),

                                    isPharmacy ? Row(children: [

                                      Icon(Icons.storefront, size: 15, color: Theme.of(context).primaryColor),
                                      const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                                      Expanded(
                                        child: Text('3517 W. Gray St. Utica, Pennsylvania 57867',
                                          style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).primaryColor),
                                          maxLines: 1, overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ]) : Row(children: [

                                      Icon(Icons.star, size: 15, color: Theme.of(context).primaryColor),
                                      const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                                      Text(storeList[index].avgRating!.toStringAsFixed(1), style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall)),
                                      const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                                      Text("(${storeList[index].ratingCount.toString()})", style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor)),

                                    ]),

                                    isPharmacy ? Text("256+ Items", style: robotoMedium.copyWith(color: Theme.of(context).primaryColor, fontSize: Dimensions.fontSizeSmall),) : Container(
                                      padding: const EdgeInsets.symmetric(vertical: 3),
                                      decoration: BoxDecoration(
                                        color: Theme.of(context).cardColor,
                                        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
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

                                  ]),
                                ),

                                Expanded(
                                  flex: 1,
                                    child: GetBuilder<WishListController>(builder: (wishController) {
                                      bool isWished = wishController.wishStoreIdList.contains(storeList[index].id);
                                      return InkWell(
                                        onTap: () {
                                          if(Get.find<AuthController>().isLoggedIn()) {
                                            isWished ? wishController.removeFromWishList(storeList[index].id, true)
                                                : wishController.addToWishList(null, storeList[index], true);
                                          }else {
                                            showCustomSnackBar('you_are_not_logged_in'.tr);
                                          }
                                        },
                                        child: Icon(
                                          isWished ? Icons.favorite : Icons.favorite_border,  size: 20,
                                          color: isWished ? Theme.of(context).primaryColor : Theme.of(context).disabledColor,
                                        ),
                                      );
                                    }),
                                ),

                              ]),
                            ),
                            const SizedBox(height: Dimensions.paddingSizeSmall),

                            Expanded(
                              flex: 2,
                              child: isPharmacy ? Container(
                                padding: const EdgeInsets.symmetric(vertical: 3),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).cardColor,
                                  borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                  boxShadow: [BoxShadow(color: Theme.of(context).disabledColor.withOpacity(0.1), spreadRadius: 1, blurRadius: 3)],
                                ),
                                child: Row(children: [

                                  Image.asset(Images.distanceLine, height: 15, width: 15),
                                  const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                                  ///TODO: need distance value
                                  Text("8 km", style: robotoBold.copyWith(color: Theme.of(context).primaryColor, fontSize: Dimensions.fontSizeExtraSmall)),
                                  const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                                  Text('from_you'.tr, style: robotoRegular.copyWith(color: Theme.of(context).primaryColor, fontSize: Dimensions.fontSizeExtraSmall)),
                                ]),
                              ) : Text(storeList[index].name!, style: robotoMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
                            ),
                          ]),
                        ),
                      ),
                    );
                  },
                ) : WebBestStoreNearbyShimmerView(storeController: storeController),
              );
            }),

            Positioned(
              top: 60, right: 0,
              child: ArrowIconButton(
                onTap: () => scrollController.animateTo(scrollController.position.maxScrollExtent, duration: const Duration(milliseconds: 500), curve: Curves.easeInOut),
              ),
            ),
          ]),
        ]),
      );
    });
  }
}

class WebBestStoreNearbyShimmerView extends StatelessWidget {
  final StoreController storeController;
  const WebBestStoreNearbyShimmerView({Key? key, required this.storeController}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool isPharmacy = Get.find<SplashController>().module != null && Get.find<SplashController>().module!.moduleType.toString() == 'pharmacy';
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(vertical: Dimensions.paddingSizeDefault, horizontal: isPharmacy ? 0 : Dimensions.paddingSizeDefault),
      itemCount: 8,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.only(left: index == 0 ? 0 : Dimensions.paddingSizeDefault),
          child: Container(
            height: 160, width: 275,
            padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
              border: isPharmacy ? null : Border.all(color: Theme.of(context).primaryColor.withOpacity(0.2), width: 2),
              boxShadow: [BoxShadow(color: Theme.of(context).disabledColor.withOpacity(0.1), spreadRadius: 1, blurRadius: 3)],
            ),
            child: Shimmer(
              duration: const Duration(seconds: 2),
              enabled: true,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                Expanded(
                  flex: 6,
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [

                    Container(
                      height: 70, width: 70,
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                        border: isPharmacy ? null : Border.all(color: Theme.of(context).primaryColor.withOpacity(0.2), width: 2),
                      ),
                      child: Stack(children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                          child: Container(
                            height: double.infinity, width: double.infinity,
                            color: Colors.grey[300],
                          ),
                        ),
                      ]),
                    ),
                    const SizedBox(width: Dimensions.paddingSizeDefault),

                    Expanded(
                      flex: 9,
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                        isPharmacy ? Container(height: 10, width: 100, color: Colors.grey[300]) : Row(children: [

                          Container(height: 10, width: 50, color: Colors.grey[300]),
                          const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                          Container(height: 10, width: 20, color: Colors.grey[300]),

                        ]),

                        isPharmacy ? Row(children: [

                          Icon(Icons.storefront, size: 15, color: Theme.of(context).disabledColor),
                          const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                          Expanded(
                            child: Container(height: 10, width: 100, color: Colors.grey[300]),
                          ),
                        ]) : Row(children: [

                          Icon(Icons.star, size: 15, color: Theme.of(context).disabledColor),
                          const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                          Container(height: 10, width: 20, color: Colors.grey[300]),
                          const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                          Container(height: 10, width: 20, color: Colors.grey[300]),

                        ]),

                        isPharmacy ? Container(height: 10, width: 20, color: Colors.grey[300]) : Container(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                            boxShadow: [BoxShadow(color: Theme.of(context).disabledColor.withOpacity(0.1), spreadRadius: 1, blurRadius: 3)],
                          ),
                          child: Row(children: [
                              Container(height: 10, width: 20, color: Colors.grey[300]),
                              const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                              Container(height: 10, width: 20, color: Colors.grey[300]),
                          ]),
                        ),

                      ]),
                    ),
                  ]),
                ),
                const SizedBox(height: Dimensions.paddingSizeSmall),

                Expanded(
                  flex: 2,
                  child: isPharmacy ? Container(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                      boxShadow: [BoxShadow(color: Theme.of(context).disabledColor.withOpacity(0.1), spreadRadius: 1, blurRadius: 3)],
                    ),
                    child: Row(children: [
                      Container(height: 10, width: 20, color: Colors.grey[300]),
                      const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                      Container(height: 10, width: 20, color: Colors.grey[300]),
                    ]),
                  ) : Container(height: 10, width: 100, color: Colors.grey[300]),
                ),
              ]),
            ),
          ),
        );
      },
    );
  }
}
