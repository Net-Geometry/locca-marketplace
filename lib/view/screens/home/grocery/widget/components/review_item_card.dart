import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/auth_controller.dart';
import 'package:sixam_mart/controller/cart_controller.dart';
import 'package:sixam_mart/controller/item_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/controller/wishlist_controller.dart';
import 'package:sixam_mart/data/model/response/item_model.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/util/app_constants.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/cart_count_view.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/base/custom_snackbar.dart';
import 'package:sixam_mart/view/base/discount_tag.dart';
import 'package:sixam_mart/view/base/hover/on_hover.dart';
import 'package:sixam_mart/view/base/organic_tag.dart';

class ReviewItemCard extends StatelessWidget {
  final bool isFeatured;
  final Item? item;
  const ReviewItemCard({Key? key, this.isFeatured = false, this.item}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isShop = Get.find<SplashController>().module != null && Get.find<SplashController>().module!.moduleType.toString() == AppConstants.ecommerce;
    bool isFood = Get.find<SplashController>().module != null && Get.find<SplashController>().module!.moduleType.toString() == AppConstants.food;

    return OnHover(
      isItem: true,
      child: isShop ? Container(
        width: 180,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
          color: Theme.of(context).cardColor,
          boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 1))],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

          Expanded(
            flex: 5,
            child: Stack(children: [
              Padding(
                padding: const EdgeInsets.only(top: Dimensions.paddingSizeSmall, left: Dimensions.paddingSizeSmall, right: Dimensions.paddingSizeSmall),
                child: ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(Dimensions.radiusSmall)),
                  child: CustomImage(
                    placeholder: Images.placeholder,
                    image: '${Get.find<SplashController>().configModel!.baseUrls!.itemImageUrl}'
                        '/${item!.image}',
                    fit: BoxFit.cover, width: double.infinity, height: double.infinity,
                  ),
                ),
              ),

              Positioned(
                top: 15, right: 15,
                child: GetBuilder<WishListController>(builder: (wishController) {
                  bool isWished = wishController.wishItemIdList.contains(item!.id);
                  return InkWell(
                    onTap: () {
                      if(Get.find<AuthController>().isLoggedIn()) {
                        isWished ? wishController.removeFromWishList(item!.id, false)
                            : wishController.addToWishList(item, null, false);
                      }else {
                        showCustomSnackBar('you_are_not_logged_in'.tr);
                      }
                    },
                    child: Icon(isWished ? Icons.favorite : Icons.favorite_border, color: Theme.of(context).primaryColor, size: 20),
                  );
                }),
              ),

              DiscountTag(
                discount: Get.find<ItemController>().getDiscount(item!),
                discountType: Get.find<ItemController>().getDiscountType(item!),
              ),

              //TODO: Place Add to cart button
              /*Positioned(
                bottom: 10, right: 20,
                child: cartQty == 1 ? Container(
                  height: 24, width: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Theme.of(context).cardColor,
                  ),
                  child: Icon(Icons.add, color: Theme.of(context).primaryColor, size: 20),
                ) : Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    borderRadius: BorderRadius.circular(Dimensions.radiusExtraLarge),
                  ),
                  child: Row(children: [
                    InkWell(
                      onTap: () {

                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          shape: BoxShape.circle,
                        ),
                        padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                        child: Icon(
                          Icons.remove, size: 16, color: Theme.of(context).primaryColor,
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                      child: Text(
                        cartQty.toString(),
                        style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).cardColor),
                      ),
                    ),

                    InkWell(
                      onTap: () {

                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          shape: BoxShape.circle,
                        ),
                        padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                        child: Icon(
                          Icons.add, size: 16, color: Theme.of(context).primaryColor,
                        ),
                      ),
                    ),
                  ]),
                ),
              ),*/
            ],
            ),
          ),

          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
              child: Column(
                crossAxisAlignment: isFeatured ? CrossAxisAlignment.start : CrossAxisAlignment.center, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text(item!.storeName!, maxLines: 1, overflow: TextOverflow.ellipsis, style: robotoRegular.copyWith(color: Theme.of(context).disabledColor)),

                Text(item!.name!, maxLines: 1, overflow: TextOverflow.ellipsis, style: robotoBold),

                Row(mainAxisAlignment: isFeatured ? MainAxisAlignment.start : MainAxisAlignment.center, children: [
                  Icon(Icons.star, size: 15, color: Theme.of(context).primaryColor),
                  const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                  Text(item!.avgRating!.toStringAsFixed(1), style: robotoRegular),
                  const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                  Text("(${item!.ratingCount})", style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor)),
                ]),

                Row(mainAxisAlignment: isFeatured ? MainAxisAlignment.start : MainAxisAlignment.center, children: [
                  Flexible(child: Text(
                      PriceConverter.convertPrice(23),
                      style: robotoRegular.copyWith(
                        fontSize: Dimensions.fontSizeExtraSmall, color: Theme.of(context).disabledColor,
                        decoration: TextDecoration.lineThrough,
                      ))),
                  const SizedBox(width: Dimensions.paddingSizeExtraSmall ),

                  Text(
                    PriceConverter.convertPrice(40, discount: 23, discountType: ""),
                    style: robotoMedium, textDirection: TextDirection.ltr,
                  ),
                ]),
              ],
              ),
            ),
          ),
        ]),
      ) : Container(
        width: 210, height: 285,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
          color: Theme.of(context).cardColor,
          boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 1))],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

          Expanded(
            child: Stack(children: [
              Padding(
                padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                child: ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(Dimensions.radiusSmall)),
                  child: CustomImage(
                    placeholder: Images.placeholder,
                    image: '${Get.find<SplashController>().configModel!.baseUrls!.itemImageUrl}'
                        '/${item!.image}',
                    fit: BoxFit.cover, width: double.infinity, height: double.infinity,
                  ),
                ),
              ),

              Positioned(
                top: 10, right: 10,
                child: GetBuilder<WishListController>(builder: (wishController) {
                  bool isWished = wishController.wishItemIdList.contains(item!.id);
                  return InkWell(
                    onTap: () {
                      if(Get.find<AuthController>().isLoggedIn()) {
                        isWished ? wishController.removeFromWishList(item!.id, false)
                            : wishController.addToWishList(item, null, false);
                      }else {
                        showCustomSnackBar('you_are_not_logged_in'.tr);
                      }
                    },
                    child: Icon(isWished ? Icons.favorite : Icons.favorite_border, color: Theme.of(context).primaryColor, size: 20),
                  );
                }),
              ),

              DiscountTag(
                discount: Get.find<ItemController>().getDiscount(item!),
                discountType: Get.find<ItemController>().getDiscountType(item!),
              ),

              OrganicTag(item: item!, placeInImage: false),

              Positioned(
                bottom: 0, left: 0, right: 0,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.only(topLeft: Radius.circular(Dimensions.radiusDefault), topRight: Radius.circular(Dimensions.radiusDefault)),
                          color: Theme.of(context).cardColor,
                          boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 1))],
                        ),
                        child: isFood ? Column(
                          crossAxisAlignment: CrossAxisAlignment.center, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                          Text(item!.storeName!, maxLines: 1, overflow: TextOverflow.ellipsis, style: robotoRegular.copyWith(color: Theme.of(context).disabledColor)),

                          Text(item!.name!, maxLines: 1, overflow: TextOverflow.ellipsis, style: robotoBold),

                          Row(mainAxisAlignment: isFeatured ? MainAxisAlignment.start : MainAxisAlignment.center, children: [
                            Icon(Icons.star, size: 15, color: Theme.of(context).primaryColor),
                            const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                            Text(item!.avgRating!.toStringAsFixed(1), style: robotoRegular),
                            const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                            Text("(${item!.ratingCount})", style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor)),
                          ]),

                          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                            item!.discount! > 0  ? Flexible(child: Text(
                                PriceConverter.convertPrice(
                                  Get.find<ItemController>().getStartingPrice(item!),
                                ),
                                style: robotoRegular.copyWith(
                                  fontSize: Dimensions.fontSizeExtraSmall, color: Theme.of(context).disabledColor, decoration: TextDecoration.lineThrough,
                                ))) : const SizedBox(),
                            SizedBox(width: item!.discount! > 0 ? Dimensions.paddingSizeExtraSmall : 0),

                            Text(
                              PriceConverter.convertPrice(
                                Get.find<ItemController>().getStartingPrice(item!),
                                discount: item!.discount,
                                discountType: item!.discountType,
                              ),
                              style: robotoMedium, textDirection: TextDirection.ltr,
                            ),
                          ]),
                        ],
                        ) : Column(crossAxisAlignment: CrossAxisAlignment.center, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                          Text(item!.name!, style: robotoBold, maxLines: 1, overflow: TextOverflow.ellipsis),

                          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                            Icon(Icons.star, size: 15, color: Theme.of(context).primaryColor),
                            const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                            Text(item!.avgRating!.toStringAsFixed(1), style: robotoRegular),
                            const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                            Text("(${item!.ratingCount})", style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor)),
                          ],
                          ),

                          (Get.find<SplashController>().configModel!.moduleConfig!.module!.unit! && item!.unitType != null) ? Text(
                            '${item!.unitType ?? ''})',
                            style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor),
                          ) : const SizedBox(),

                          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                            item!.discount! > 0  ? Flexible(child: Text(
                                PriceConverter.convertPrice(
                                  Get.find<ItemController>().getStartingPrice(item!),
                                ),
                                style: robotoRegular.copyWith(
                                  fontSize: Dimensions.fontSizeExtraSmall, color: Theme.of(context).disabledColor, decoration: TextDecoration.lineThrough,
                                ))) : const SizedBox(),
                            SizedBox(width: item!.discount! > 0 ? Dimensions.paddingSizeExtraSmall : 0),

                            Text(
                              PriceConverter.convertPrice(
                                Get.find<ItemController>().getStartingPrice(item!),
                                discount: item!.discount,
                                discountType: item!.discountType,
                              ),
                              style: robotoMedium, textDirection: TextDirection.ltr,
                            ),
                          ]),
                        ],
                        ),
                      ),


                      Positioned(
                        top: -20, left: 0, right: 0,
                        child: CartCountView(
                          item: item!,
                          child: Center(
                            child: Container(
                              alignment: Alignment.center,
                              width: 65, height: 30,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(112),
                                color: Theme.of(context).cardColor,
                                boxShadow: [BoxShadow(color: Theme.of(context).primaryColor.withOpacity(0.1), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 1))],
                              ),
                              child: Text("add".tr, style: robotoBold.copyWith(color: Theme.of(context).primaryColor)),
                            ),
                          ),
                        ),

                        /* GetBuilder<CartController>(
                            builder: (cartController) {
                              int cartQty = cartController.cartQuantity(item!.id!);
                              int cartIndex = cartController.isExistInCart(item!.id, '', false, null);
                              return cartQty != 0 ? Center(
                                child: Container(
                                  width: 100,
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).primaryColor,
                                    borderRadius: BorderRadius.circular(Dimensions.radiusExtraLarge),
                                  ),
                                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                                    InkWell(
                                      onTap: () {
                                        if (cartController.cartList[cartIndex].quantity! > 1) {
                                          cartController.setQuantity(false, cartIndex, cartController.cartList[cartIndex].stock, cartController.cartList[cartIndex].item!.quantityLimit);
                                        }else {
                                          cartController.removeFromCart(cartIndex);
                                        }
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Theme.of(context).cardColor,
                                          shape: BoxShape.circle,
                                          border: Border.all(color: Theme.of(context).primaryColor),
                                        ),
                                        padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                        child: Icon(
                                          Icons.remove, size: 16, color: Theme.of(context).primaryColor,
                                        ),
                                      ),
                                    ),

                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                                      child: Text(
                                        cartQty.toString(),
                                        style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).cardColor),
                                      ),
                                    ),

                                    InkWell(
                                      onTap: () {
                                        cartController.setQuantity(true, cartIndex, cartController.cartList[cartIndex].stock, cartController.cartList[cartIndex].quantityLimit);
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Theme.of(context).cardColor,
                                          shape: BoxShape.circle,
                                          border: Border.all(color: Theme.of(context).primaryColor),
                                        ),
                                        padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                        child: Icon(
                                          Icons.add, size: 16, color: Theme.of(context).primaryColor,
                                        ),
                                      ),
                                    ),
                                  ]),
                                ),
                              ) : Center(
                                child: InkWell(
                                  onTap: () => Get.find<ItemController>().itemDirectlyAddToCart(item, context),
                                  child: Container(
                                    alignment: Alignment.center,
                                    width: 65, height: 30,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(112),
                                      color: Theme.of(context).cardColor,
                                      boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 1))],
                                    ),
                                    child: Text("add".tr, style: robotoBold.copyWith(color: Theme.of(context).primaryColor)),
                                  ),
                                ),
                              );
                            }
                        ),*/
                      ),
                    ],
                  ),
                ),
              ),

            ]),
          ),
        ]),
      ),
    );
  }
}