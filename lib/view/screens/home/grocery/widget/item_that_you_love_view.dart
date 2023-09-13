import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/base/title_widget.dart';

class ItemThatYouLoveView extends StatefulWidget {
  const ItemThatYouLoveView({Key? key}) : super(key: key);

  @override
  State<ItemThatYouLoveView> createState() => _ItemThatYouLoveViewState();
}

class _ItemThatYouLoveViewState extends State<ItemThatYouLoveView> {
  late PageController _pageController;
  final int _currentPage = 1;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentPage, viewportFraction: 0.8);
  }

  @override
  void dispose() {
    super.dispose();
    _pageController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [

      Padding(
        padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
        child: TitleWidget(
          title: 'item_that_you_love'.tr,
          onTap: () {},
        ),
      ),

      AspectRatio(
        aspectRatio: 1.1,
        child: PageView.builder(
          //padEnds: false,
          itemCount: 10,
          allowImplicitScrolling: true,
          physics: const ClampingScrollPhysics(),
          controller: _pageController,
          itemBuilder: (context, index) {
            return Container(
                margin: EdgeInsets.zero,
                child: carouselView(index),
            );
          },
        ),
      ),
    ]);
  }

  Widget carouselView(int index) {
    return AnimatedBuilder(
      animation: _pageController,
      builder: (context, child) {
        double value = 0.0;
        if (_pageController.position.haveDimensions) {
          value = index.toDouble() - (_pageController.page ?? 0);
          value = (value * 0.038).clamp(-1, 1);
          if (kDebugMode) {
            print("value $value index $index");
          }
        }
        return Transform.rotate(
          angle: pi * value,
          child: carouselCard(index),
        );
      },
    );
  }

  Widget carouselCard(int index) {
    return Padding(
      padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
      child: Hero(
        tag: "image$index",
        child: GestureDetector(
          onTap: () {},
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
              color: Theme.of(context).cardColor,
              boxShadow: [BoxShadow(
                color: Theme.of(context).shadowColor.withOpacity(0.1),
                spreadRadius: 1, blurRadius: 5,
                offset: const Offset(0, 0),
              )],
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
        ),
      ),
    );
  }
}
