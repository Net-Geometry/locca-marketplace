import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/data/model/response/item_model.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/base/hover/on_hover.dart';


class ItemCard extends StatelessWidget {
  //final Item item;
  final bool isPopularItem;
  const ItemCard({Key? key, required this.cartQty, /*required this.item, */this.isPopularItem = false}) : super(key: key);

  final int cartQty;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SplashController>(builder: (splashController) {
      bool isFood = splashController.module != null && splashController.module!.moduleType.toString() == 'food';
      bool isShop = splashController.module != null && splashController.module!.moduleType.toString() == 'ecommerce';

      return OnHover(
        isItem: true,
        child: Stack(children: [
            Container(
              width: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                color: Theme.of(context).cardColor,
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
                      top: 15, left: (isFood || isShop) ? 0 : 20,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall, vertical: 2),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(topLeft: Radius.circular((isFood || isShop) ? 0 : Dimensions.radiusExtraLarge), topRight: Radius.circular((isFood || isShop) ? Dimensions.radiusSmall : Dimensions.radiusExtraLarge),
                              bottomLeft: Radius.circular((isFood || isShop) ? 0 : Dimensions.radiusExtraLarge), bottomRight: Radius.circular((isFood || isShop) ? Dimensions.radiusSmall : Dimensions.radiusExtraLarge)),
                          color: Theme.of(context).colorScheme.error.withOpacity((isFood || isShop) ? 0.8 : 0.3),
                        ),
                        child: Text("-23%", style: robotoBold.copyWith(color: (isFood || isShop) ? Theme.of(context).cardColor : Theme.of(context).colorScheme.error.withOpacity(0.6))),
                      ),
                    ),

                    //TODO: Place Organic Tag
                    (isFood || isShop) ? const SizedBox() : Positioned(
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
                      crossAxisAlignment: isPopularItem ? CrossAxisAlignment.center : CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      (isFood || isShop) ? Text("Hungry Puppets", style: robotoRegular.copyWith(color: Theme.of(context).disabledColor)) : Text("Strawberry (100 gm)", style: robotoBold),

                      (isFood || isShop) ? Text("Strawberry (100 gm)", style: robotoBold) : Row(mainAxisAlignment: isPopularItem ? MainAxisAlignment.center : MainAxisAlignment.start, children: [
                        Icon(Icons.star, size: 15, color: Theme.of(context).primaryColor),
                        const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                        Text("4.5", style: robotoRegular),
                        const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                        Text("(25+)", style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor)),
                      ]),

                      (isFood || isShop) ? Row(mainAxisAlignment: isPopularItem ? MainAxisAlignment.center : MainAxisAlignment.start, children: [
                        Icon(Icons.star, size: 15, color: Theme.of(context).primaryColor),
                        const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                        Text("4.5", style: robotoRegular),
                        const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                        Text("(25+)", style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor)),
                      ]) : Text("500 Gram", style: robotoRegular.copyWith(color: Theme.of(context).disabledColor)),

                      Row(mainAxisAlignment: isPopularItem ? MainAxisAlignment.center : MainAxisAlignment.start, children: [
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
            ),
        ]),
      );
    });
  }
}