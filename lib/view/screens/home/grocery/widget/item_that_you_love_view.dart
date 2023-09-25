import 'dart:math';
import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/item_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/data/model/response/item_model.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/base/title_widget.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/components/categories_item_card.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/components/item_that_you_love_card.dart';

class ItemThatYouLoveView extends StatefulWidget {
  final bool forShop ;
  const ItemThatYouLoveView({Key? key, required this.forShop}) : super(key: key);

  @override
  State<ItemThatYouLoveView> createState() => _ItemThatYouLoveViewState();
}

class _ItemThatYouLoveViewState extends State<ItemThatYouLoveView> {
  final SwiperController swiperController = SwiperController();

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
    return GetBuilder<ItemController>(builder: (itemController) {

      List<Item>? recommendItems = itemController.recommendedItemList;

      return recommendItems != null && recommendItems.isNotEmpty ? Column(children: [

        Padding(
            padding: const EdgeInsets.only(top: Dimensions.paddingSizeDefault, left: Dimensions.paddingSizeDefault, right: Dimensions.paddingSizeDefault),
            child: widget.forShop ? Text('item_that_you_love'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge))
                : TitleWidget(
              title: 'item_that_you_love'.tr,
              onTap: () {},
            ),
          ),

        widget.forShop ? Padding(
          padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeDefault),
          child: Stack(
            children: [
              SizedBox(
                height: 300, width: Get.width,
                child: Swiper(
                  controller: swiperController,
                  itemBuilder: (BuildContext context, int index) {
                    const int cartQty = 0;
                    return const CategoriesItemCard(
                      cartQty: cartQty,
                    );
                  },
                  itemCount: 10,
                  itemWidth: 250,
                  itemHeight: 300,
                  layout: SwiperLayout.TINDER,
                ),
              ),

              Positioned(
                top: 150, right: 10,
                child: InkWell(
                  onTap: () => swiperController.next(),
                  child: Icon(Icons.arrow_forward, color: Theme.of(context).primaryColor),
                ),
              ),

              Positioned(
                top: 150, left: 10,
                child: InkWell(
                  onTap: () => swiperController.previous(),
                  child: Icon(Icons.arrow_back, color: Theme.of(context).primaryColor),
                ),
              ),
            ],
          ),
        ) : AspectRatio(
          aspectRatio: 1.05,
          child: PageView.builder(
            itemCount: recommendItems.length,
            allowImplicitScrolling: true,
            physics: const ClampingScrollPhysics(),
            controller: _pageController,
            itemBuilder: (context, index) {
              return Container(
                  margin: EdgeInsets.zero,
                  child: AnimatedBuilder(
                    animation: _pageController,
                    builder: (context, child) {
                      double value = 0.0;
                      if (_pageController.position.haveDimensions) {
                        value = index.toDouble() - (_pageController.page ?? 0);
                        value = (value * 0.038).clamp(-1, 1);
                      }
                      return Transform.rotate(
                        angle: pi * value,
                        child: carouselCard(index, recommendItems[index]),
                      );
                    },
                  ),
              );
            },
          ),
        ),
      ]) : const SizedBox();
      }
    );
  }

  Widget carouselCard(int index, Item item) {
    return Padding(
      padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
      child: Hero(
        tag: "image$index",
        child: GestureDetector(
          onTap: () {},
          child: ItemThatYouLoveCard(item: item),
        ),
      ),
    );
  }
}


