import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/view/base/title_widget.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/components/item_that_you_love_card.dart';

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
          child: const ItemThatYouLoveCard(),
        ),
      ),
    );
  }
}


