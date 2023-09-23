import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/base/hover/on_hover.dart';

class CategoriesItemCard extends StatelessWidget {
  final bool isFeatured;
  const CategoriesItemCard({Key? key, required this.cartQty, this.isFeatured = false}) : super(key: key);

  final int cartQty;


  @override
  Widget build(BuildContext context) {
    return OnHover(
      isItem: true,
      child: GetBuilder<SplashController>(builder: (splashController) {
        bool isShop = splashController.module != null && splashController.module!.moduleType.toString() == 'ecommerce';

        return isShop ? Container(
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
                const Padding(
                  padding: EdgeInsets.only(top: Dimensions.paddingSizeSmall, left: Dimensions.paddingSizeSmall, right: Dimensions.paddingSizeSmall),
                  child: ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(Dimensions.radiusSmall)),
                    child: CustomImage(
                      placeholder: Images.placeholder,
                      image: '',
                      fit: BoxFit.cover, width: double.infinity, height: double.infinity,
                    ),
                  ),
                ),

                //ToDo favorite icon
                Positioned(
                  top: 15, right: 15,
                  child: InkWell(
                    onTap: () {

                    },
                    child: Icon(Icons.favorite_border, color: Theme.of(context).primaryColor, size: 20),
                  ),
                ),

                //TODO: Place Offer Tag
                Positioned(
                  top: 15, left: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall, vertical: 2),
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(topRight: Radius.circular(Dimensions.radiusSmall), bottomRight: Radius.circular(Dimensions.radiusSmall)),
                      color: Theme.of(context).colorScheme.error.withOpacity(0.8),
                    ),
                    child: Text("-23%", style: robotoBold.copyWith(color: Theme.of(context).cardColor)),
                  ),
                ),

                //TODO: Place Add to cart button
                Positioned(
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
                ),
              ],
              ),
            ),

            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                child: Column(
                  crossAxisAlignment: isFeatured ? CrossAxisAlignment.start : CrossAxisAlignment.center, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text("Electronics", maxLines: 1, overflow: TextOverflow.ellipsis, style: robotoRegular.copyWith(color: Theme.of(context).disabledColor)),

                  Text("Xiaomi Haylou GST Lite", maxLines: 1, overflow: TextOverflow.ellipsis, style: robotoBold),

                  Row(mainAxisAlignment: isFeatured ? MainAxisAlignment.start : MainAxisAlignment.center, children: [
                    Icon(Icons.star, size: 15, color: Theme.of(context).primaryColor),
                    const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                    Text("4.5", style: robotoRegular),
                    const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                    Text("(25+)", style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor)),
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
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

            Expanded(
              child: Stack(children: [
                const Padding(
                  padding: EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                  child: ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(Dimensions.radiusSmall)),
                    child: CustomImage(
                      placeholder: Images.placeholder,
                      image: '',
                      fit: BoxFit.cover, width: double.infinity, height: double.infinity,
                    ),
                  ),
                ),

                ///TODO: Place favourite Tag
                Positioned(
                  top: 10, right: 10,
                  child: Icon(Icons.favorite, size: 20, color: Theme.of(context).primaryColor),
                ),

                //TODO: Place Offer Tag
                Positioned(
                  top: 15, left: 20,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall, vertical: 2),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(Dimensions.radiusExtraLarge),
                      color: Theme.of(context).colorScheme.error.withOpacity(0.3),
                    ),
                    child: Text("-23%", style: robotoBold.copyWith(color: Theme.of(context).colorScheme.error.withOpacity(0.6))),
                  ),
                ),

                //TODO: Place Organic Tag
                Positioned(
                  top: 40, left: 20,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault, vertical: 2),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(Dimensions.radiusExtraLarge),
                      color: Theme.of(context).primaryColor.withOpacity(0.8),
                    ),
                    child: Text("Organic", style: robotoBold.copyWith(color: Theme.of(context).cardColor)),
                  ),
                ),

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
                              color: Theme.of(context).cardColor
                          ),
                          child: Column(crossAxisAlignment: CrossAxisAlignment.center, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                            Text("Strawberry (100 gm)", style: robotoBold, maxLines: 1, overflow: TextOverflow.ellipsis),

                            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                              Icon(Icons.star, size: 15, color: Theme.of(context).primaryColor),
                              const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                              Text("4.5", style: robotoRegular),
                              const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                              Text("(25+)", style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor)),
                            ],
                            ),

                            Text("500 Gram", style: robotoRegular.copyWith(color: Theme.of(context).disabledColor)),

                            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                              Flexible(child: Text(
                                  PriceConverter.convertPrice(23),
                                  style: robotoRegular.copyWith(
                                    fontSize: Dimensions.fontSizeExtraSmall, color: Theme.of(context).disabledColor, decoration: TextDecoration.lineThrough,
                                  ))),
                              const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                              Text(
                                PriceConverter.convertPrice(40, discount: 23, discountType: ""),
                                style: robotoMedium, textDirection: TextDirection.ltr,
                              ),
                            ]),
                          ],
                          ),
                        ),

                        ///TODO: Place Add to cart button
                        Positioned(
                          top: -20, left: 0, right: 0,
                          child: cartQty == 1 ? Center(
                            child: Container(
                              alignment: Alignment.center,
                              width: 65, height: 30,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(112),
                                color: Theme.of(context).cardColor,
                              ),
                              child: Text("add".tr, style: robotoBold.copyWith(color: Theme.of(context).primaryColor)),
                            ),
                          ) : Center(
                            child: Container(
                              height: 30, width: 103,
                              alignment: Alignment.center,
                              padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall, vertical: 3),
                              decoration: BoxDecoration(
                                color: Theme.of(context).primaryColor,
                                borderRadius: BorderRadius.circular(Dimensions.radiusExtraLarge),
                              ),
                              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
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
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              ]),
            ),
          ]),
        );
      }),
    );
  }
}