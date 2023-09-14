import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/components/item_that_you_love_card.dart';
import 'package:sixam_mart/view/screens/home/web/widgets/arrow_icon_button.dart';

class WebItemThatYouLoveView extends StatefulWidget {
  const WebItemThatYouLoveView({Key? key}) : super(key: key);

  @override
  State<WebItemThatYouLoveView> createState() => _WebItemThatYouLoveViewState();
}

class _WebItemThatYouLoveViewState extends State<WebItemThatYouLoveView> {
  final CarouselController carouselController = CarouselController();

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
        Column(children: [

          Padding(
            padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeDefault),
            child: Text('item_that_you_love'.tr, style: robotoMedium.copyWith(fontSize: Dimensions.paddingSizeExtraLarge)),
          ),

          CarouselSlider.builder(
            itemCount: 10,
            carouselController: carouselController,
            options: CarouselOptions(
              autoPlay: true,
              //aspectRatio: 3.5,
              height: 400,
              enlargeCenterPage: true,
              disableCenter: true,
              viewportFraction: .25,
              enlargeFactor: 0.2,
              onPageChanged: (index, reason) {},
            ),
            itemBuilder: (BuildContext context, int index, int realIndex) {
              return const Padding(
                padding: EdgeInsets.only(bottom: Dimensions.paddingSizeDefault),
                child: ItemThatYouLoveCard(),
              );
            },
          ),
        ]),

      Positioned(
        top: 220, right: 0,
        child: ArrowIconButton(
          onTap: () => carouselController.nextPage(),
        ),
      ),

      Positioned(
        top: 220, left: 0,
        child: ArrowIconButton(
          onTap: () => carouselController.previousPage(),
          isRight: false,
        ),
      ),

    ]);
  }
}
