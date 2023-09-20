import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_image.dart';

class FlashSaleCard extends StatefulWidget {
  const FlashSaleCard({Key? key}) : super(key: key);

  @override
  State<FlashSaleCard> createState() => _FlashSaleCardState();
}

class _FlashSaleCardState extends State<FlashSaleCard> {

  late PageController _pageController;
  final int _currentPage = 1;

  @override
  void initState() {
    super.initState();
    _pageController =
        PageController(initialPage: _currentPage, viewportFraction: 0.8);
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
            //padEnds: false,
              itemCount: 10,
              allowImplicitScrolling: true,
              physics: const ClampingScrollPhysics(),
              controller: _pageController,
              itemBuilder: (context, index) {
                return Container(
                    margin: EdgeInsets.zero,
                    //color: Colors.blue,
                    child: carouselView(index));
              }),
        )
      ],
    );
  }

  Widget carouselView(int index) {
    return AnimatedBuilder(
      animation: _pageController,
      builder: (context, child) {
        double value = 0.0;
        print("===============" "${_pageController.position.haveDimensions}/index $index");

        value = index.toDouble() - (_pageController.page ?? 0);
        value = (value * 0.038).clamp(-1, 1);
        if (kDebugMode) {
          print("value $value index $index");
        }
        return Transform.rotate(
            angle: pi * value,
            child: carouselCard(index)
        );
      },
    );
  }

  Widget carouselCard(int index) {
    return Column(children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
            child: Hero(
              tag: "image$index",
              child: GestureDetector(
                onTap: () {},
                child: Container(
                  decoration: BoxDecoration(
                      //color: Theme.of(context).cardColor,
                      border: Border.all(color: Theme.of(context).primaryColor.withOpacity(0.2), width: 2),
                      borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                  ),

                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                        child: const CustomImage(
                          image: '',
                          fit: BoxFit.cover, width: double.infinity, height: double.infinity,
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
                        bottom: -15, left: 0, right: 0,
                        child: Center(
                          child: Container(
                            alignment: Alignment.center,
                            width: 65, height: 30,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(112),
                              color: Theme.of(context).cardColor,
                            ),
                            child: Text("add".tr, style: robotoBold.copyWith(color: Theme.of(context).primaryColor)),
                          ),
                        ),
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
