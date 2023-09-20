import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/base/hover/on_hover.dart';

class ItemThatYouLoveCard extends StatelessWidget {
  const ItemThatYouLoveCard({Key? key,}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return OnHover(
      isItem: true,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
          color: Theme.of(context).cardColor,
          boxShadow: ResponsiveHelper.isMobile(context) ? [BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 1))] : null,
        ),
        child: Column(children: [

          Expanded(
            flex: 7,
            child: Stack(clipBehavior: Clip.none, children: [

              Padding(
                padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                  child: const CustomImage(
                    image: '',
                    fit: BoxFit.cover, width: double.infinity, height: double.infinity,
                  ),
                ),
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

              Positioned(
                bottom: -10, left: 0, right: 0,
                child: Center(
                  child: Container(alignment: Alignment.center,
                    width: 65, height: 30,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(112),
                        color: Theme.of(context).primaryColor),
                    child: Text("add".tr, style: robotoBold.copyWith(color: Theme.of(context).cardColor)),
                  ),
                ),
              ),
            ]),
          ),
          const SizedBox(height: Dimensions.paddingSizeSmall),

          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
              child: Column(crossAxisAlignment: CrossAxisAlignment.center, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                Text("Strawberry (100 gm)", style: robotoBold),

                Row(mainAxisAlignment: MainAxisAlignment.center, children: [

                  Icon(Icons.star, size: 15, color: Theme.of(context).primaryColor),
                  const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                  Text("4.5", style: robotoRegular),
                  const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                  Text("(25+)", style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor)),
                ]),

                Text("500 Gram", style: robotoRegular.copyWith(color: Theme.of(context).disabledColor)),

                Row(mainAxisAlignment: MainAxisAlignment.center, children: [

                  Flexible(child: Text(PriceConverter.convertPrice(23),
                      style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeExtraSmall, color: Theme.of(context).disabledColor, decoration: TextDecoration.lineThrough,)),
                  ),
                  const SizedBox(width: Dimensions.paddingSizeExtraSmall ),

                  Text(PriceConverter.convertPrice(40, discount: 23, discountType: ""),
                    style: robotoMedium, textDirection: TextDirection.ltr,
                  ),
                ]),
              ]),
            ),
          ),
        ]),
      ),
    );
  }
}