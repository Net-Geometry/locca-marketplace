import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/item_controller.dart';
import 'package:sixam_mart/data/model/response/item_model.dart';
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
    return GetBuilder<ItemController>(
      builder: (itemController) {
        List<Item>? recommendItems = itemController.recommendedItemList;
        return recommendItems != null ? Stack(children: [
            Column(children: [

              Padding(
                padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeDefault),
                child: Text('item_that_you_love'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge)),
              ),

              CarouselSlider.builder(
                itemCount: recommendItems.length,
                carouselController: carouselController,
                options: CarouselOptions(
                  height: 400,
                  enlargeCenterPage: true,
                  disableCenter: true,
                  viewportFraction: .25,
                  enlargeFactor: 0.2,
                  onPageChanged: (index, reason) {},
                ),
                itemBuilder: (BuildContext context, int index, int realIndex) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeDefault),
                    child: ItemThatYouLoveCard(item: recommendItems[index]),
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

        ]) : const SizedBox();
      }
    );
  }
}
