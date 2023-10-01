import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/auth_controller.dart';
import 'package:sixam_mart/controller/cart_controller.dart';
import 'package:sixam_mart/controller/item_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/controller/wishlist_controller.dart';
import 'package:sixam_mart/data/model/response/item_model.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/cart_count_view.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/base/custom_snackbar.dart';
import 'package:sixam_mart/view/base/discount_tag.dart';
import 'package:sixam_mart/view/base/hover/on_hover.dart';
import 'package:sixam_mart/view/base/not_available_widget.dart';
import 'package:sixam_mart/view/base/organic_tag.dart';

class ItemCard extends StatelessWidget {
  final Item item;
  final bool isPopularItem;
  final bool isFood;
  final bool isShop;
  const ItemCard({Key? key, required this.item, this.isPopularItem = false, required this.isFood, required this.isShop}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double? discount = item.storeDiscount == 0 ? item.discount : item.storeDiscount;
    String? discountType = item.storeDiscount == 0 ? item.discountType : 'percent';

    return OnHover(
      isItem: true,
      child: Stack(children: [
        InkWell(
          onTap: () => Get.find<ItemController>().navigateToItemPage(item, context),
          child: Container(
            width: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
              color: Theme.of(context).cardColor,
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

              Expanded(
                flex: 5,
                child: Stack(children: [
                  Padding(
                    padding: EdgeInsets.only(top: isPopularItem ? Dimensions.paddingSizeExtraSmall : 0, left: isPopularItem ? Dimensions.paddingSizeExtraSmall : 0, right: isPopularItem ? Dimensions.paddingSizeExtraSmall : 0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(Dimensions.radiusLarge),
                        topRight: const Radius.circular(Dimensions.radiusLarge),
                        bottomLeft: Radius.circular(isPopularItem ? Dimensions.radiusLarge : 0),
                        bottomRight: Radius.circular(isPopularItem ? Dimensions.radiusLarge : 0),
                      ),
                      child: CustomImage(
                        placeholder: Images.placeholder,
                        image: '${Get.find<SplashController>().configModel!.baseUrls!.itemImageUrl}'
                            '/${item.image}',
                        fit: BoxFit.cover, width: double.infinity, height: double.infinity,
                      ),
                    ),
                  ),

                  Positioned(
                    top: 15, right: 15,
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
                  ),

                  DiscountTag(
                    discount: discount,
                    discountType: discountType,
                    freeDelivery: false,
                  ),

                  OrganicTag(item: item, placeInImage: false),

                  Positioned(
                    bottom: 10, right: 20,
                    child: CartCountView(
                      item: item,
                    ),
                    /* GetBuilder<CartController>(builder: (cartController) {
                      int cartQty = cartController.cartQuantity(item.id!);
                      int cartIndex = cartController.isExistInCart(item.id, '', false, null);
                      return cartQty != 0 ? Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).primaryColor,
                          borderRadius: BorderRadius.circular(Dimensions.radiusExtraLarge),
                        ),
                        child: Row(children: [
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
                      ) : InkWell(
                        onTap: () {
                          Get.find<ItemController>().itemDirectlyAddToCart(item, context);
                        },
                        child: Container(
                          height: 25, width: 25,
                          decoration: BoxDecoration(shape: BoxShape.circle, color: Theme.of(context).cardColor),
                          child: Icon(Icons.add, size: 20, color: Theme.of(context).primaryColor),
                        ),
                      );
                    }),*/
                  ),

                  Get.find<ItemController>().isAvailable(item) ? const SizedBox() : NotAvailableWidget(radius: Dimensions.radiusLarge, isAllSideRound: isPopularItem),

                ]),
              ),

              Expanded(
                flex: 4,
                child: Padding(
                  padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                  child: Column(
                    crossAxisAlignment: isPopularItem ? CrossAxisAlignment.center : CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    (isFood || isShop) ? Text(item.storeName ?? '', style: robotoRegular.copyWith(color: Theme.of(context).disabledColor))
                        : Text(item.name ?? '', style: robotoBold, maxLines: 1, overflow: TextOverflow.ellipsis),

                    (isFood || isShop) ? Flexible(
                      child: Text(
                        item.name ?? '',
                        style: robotoBold, maxLines: 1, overflow: TextOverflow.ellipsis,
                      ),
                    ) : Row(mainAxisAlignment: isPopularItem ? MainAxisAlignment.center : MainAxisAlignment.start, children: [
                      Icon(Icons.star, size: 15, color: Theme.of(context).primaryColor),
                      const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                      Text(item.avgRating!.toStringAsFixed(1), style: robotoRegular),
                      const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                      Text("(${item.ratingCount})", style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor)),
                    ]),

                    (isFood || isShop) ? Row(mainAxisAlignment: isPopularItem ? MainAxisAlignment.center : MainAxisAlignment.start, children: [
                      Icon(Icons.star, size: 15, color: Theme.of(context).primaryColor),
                      const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                      Text(item.avgRating.toString(), style: robotoRegular),
                      const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                      Text("(${item.ratingCount})", style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor)),

                    ]) : (Get.find<SplashController>().configModel!.moduleConfig!.module!.unit! && item.unitType != null) ? Text(
                      '(${ item.unitType ?? ''})',
                      style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeExtraSmall, color: Theme.of(context).hintColor),
                    ) : const SizedBox(),

                    Row(mainAxisAlignment: isPopularItem ? MainAxisAlignment.center : MainAxisAlignment.start, children: [

                      item.discount != null && item.discount! > 0  ? Flexible(child: Text(
                        PriceConverter.convertPrice(Get.find<ItemController>().getStartingPrice(item)),
                        style: robotoMedium.copyWith(
                          fontSize: Dimensions.fontSizeExtraSmall, color: Theme.of(context).disabledColor,
                          decoration: TextDecoration.lineThrough,
                        ), textDirection: TextDirection.ltr,
                      )) : const SizedBox(),
                      SizedBox(width: item.discount != null && item.discount! > 0 ? Dimensions.paddingSizeExtraSmall : 0),

                      Flexible(child: Text(
                        PriceConverter.convertPrice(
                          Get.find<ItemController>().getStartingPrice(item), discount: item.discount,
                          discountType: item.discountType,
                        ),
                        textDirection: TextDirection.ltr, style: robotoMedium,
                      )),

                    ]),
                  ],
                  ),
                ),
              ),
            ]),
          ),
        ),
      ]),
    );
  }
}