import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/cart_controller.dart';
import 'package:sixam_mart/controller/flash_sale_controller.dart';
import 'package:sixam_mart/controller/item_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/data/model/response/flash_sale_model.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/cart_count_view.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/base/discount_tag.dart';
import 'package:sixam_mart/view/base/organic_tag.dart';

class FlashSaleCard extends StatefulWidget {
  final List<ActiveProducts> activeProducts;
  const FlashSaleCard({Key? key, required this.activeProducts}) : super(key: key);

  @override
  State<FlashSaleCard> createState() => _FlashSaleCardState();
}

class _FlashSaleCardState extends State<FlashSaleCard> {

  late PageController _pageController;
  int _currentPage = 1 ;
  bool isFirstTime = false;

  @override
  void initState() {
    super.initState();
    _currentPage = widget.activeProducts.length > 1 ? 1: 0;
    _pageController = PageController(initialPage: _currentPage, viewportFraction: 0.8);

    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {});
    });

  }

  @override
  void dispose() {
    super.dispose();
    _pageController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
        AspectRatio(
          aspectRatio: 1.6,
          child: PageView.builder(
              itemCount: widget.activeProducts.length,
              allowImplicitScrolling: true,
              physics: const ClampingScrollPhysics(),
              controller: _pageController,
              onPageChanged: (int pageIndex) {
                Get.find<FlashSaleController>().setPageIndex(pageIndex);
              },
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.zero,
                  child: AnimatedBuilder(
                    animation: _pageController,
                    builder: (context, child) {
                      double value = 0.0;
                      if(_pageController.position.haveDimensions){
                        value = index.toDouble() - (_pageController.page ?? 0);
                        value = (value * 0.038).clamp(-1, 1);
                      }
                      return Transform.rotate(
                          angle: pi * value,
                          child: carouselCard(index, widget.activeProducts[index])
                      );
                    },
                  ),
                );
              }),
        )
      ],
    );
  }

  Widget carouselCard(int index, ActiveProducts activeProduct) {
    double? discount = activeProduct.item!.storeDiscount == 0 ? activeProduct.item!.discount : activeProduct.item!.storeDiscount;
    String? discountType = activeProduct.item!.storeDiscount == 0 ? activeProduct.item!.discountType : 'percent';
    return Column(children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
            child: Hero(
              tag: "image$index",
              child: InkWell(
                onTap: () => Get.find<ItemController>().navigateToItemPage(activeProduct.item, context),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Theme.of(context).primaryColor.withOpacity(0.2), width: 2),
                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                    color: Theme.of(context).cardColor,
                  ),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                        child: CustomImage(
                          image: '${Get.find<SplashController>().configModel!.baseUrls!.itemImageUrl!}/${activeProduct.item!.image}',
                          fit: BoxFit.cover, width: double.infinity, height: double.infinity,
                        ),
                      ),

                      DiscountTag(
                        discount: discount,
                        discountType: discountType,
                        freeDelivery: false,
                        isFloating: true,
                      ),

                      OrganicTag(item: activeProduct.item!, placeInImage: false),

                      Positioned(
                        bottom: -15, left: 0, right: 0,
                        child: CartCountView(
                          item: activeProduct.item!,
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

                        /*GetBuilder<CartController>(builder: (cartController) {
                          int cartQty = cartController.cartQuantity(activeProduct.item!.id!);
                          int cartIndex = cartController.isExistInCart(activeProduct.item!.id, '', false, null);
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
                          ) : InkWell(
                            onTap: () {
                              Get.find<ItemController>().itemDirectlyAddToCart(activeProduct.item!, context);
                            },
                            child: Center(
                              child: Container(
                                alignment: Alignment.center,
                                width: 65, height: 30,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(112),
                                  color: Theme.of(context).cardColor,
                                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10)]
                                ),
                                child: Text("add".tr, style: robotoBold.copyWith(color: Theme.of(context).primaryColor)),
                              ),
                            ),
                          );
                        }),*/
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
