import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/base/title_widget.dart';
import 'package:sixam_mart/view/screens/home/web/widgets/arrow_icon_button.dart';

class WebBestReviewItemView extends StatelessWidget {
  WebBestReviewItemView({Key? key}) : super(key: key);

  ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    const int cartQty = 0;
    return Stack(children: [
      Container(
        margin: const EdgeInsets.only(top: Dimensions.paddingSizeLarge),
        child: Column(children: [

          Padding(
            padding: const EdgeInsets.symmetric(vertical : Dimensions.paddingSizeSmall),
            child: TitleWidget(
              title: 'best_reviewed_item'.tr,
              onTap: () {},
            ),
          ),

          SizedBox(
            height: 285, width: Get.width,
            child: ListView.builder(
              controller: scrollController,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeDefault),
              itemCount: 10,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(left: index == 0 ? 0 : Dimensions.paddingSizeDefault),
                  child: Container(
                    width: 210, height: 285,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                      color: Theme.of(context).cardColor,
                      boxShadow: [BoxShadow(color: Theme.of(context).shadowColor.withOpacity(0.1), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 0))],
                    ),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                      Expanded(
                        child: Stack(children: [
                          const Padding(
                            padding: EdgeInsets.only(top: Dimensions.paddingSizeExtraSmall, left: Dimensions.paddingSizeExtraSmall, right: Dimensions.paddingSizeExtraSmall),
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
                  ),
                );
              },
            ),
          ),
        ]),
      ),

      Positioned(
        top: 150, right: 0,
        child: ArrowIconButton(
          onTap: () => scrollController.animateTo(scrollController.position.maxScrollExtent, duration: const Duration(milliseconds: 500), curve: Curves.easeInOut),
        ),
      ),
    ]);
  }
}