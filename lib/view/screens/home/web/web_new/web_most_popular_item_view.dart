import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/item_controller.dart';
import 'package:sixam_mart/data/model/response/item_model.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/view/base/title_widget.dart';
import 'package:sixam_mart/view/base/card_design/item_card.dart';
import 'package:sixam_mart/view/screens/home/web/web_new/web_special_offer_view.dart';
import 'package:sixam_mart/view/screens/home/web/widgets/arrow_icon_button.dart';

class WebMostPopularItemView extends StatefulWidget {
  final bool isFood;
  final bool isShop;
  const WebMostPopularItemView({Key? key, required this.isFood, required this.isShop}) : super(key: key);

  @override
  State<WebMostPopularItemView> createState() => _WebMostPopularItemViewState();
}

class _WebMostPopularItemViewState extends State<WebMostPopularItemView> {

  ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ItemController>(builder: (itemController) {
      List<Item>? itemList = itemController.popularItemList;

      return itemList != null ? Stack(children: [
        Container(
          margin: const EdgeInsets.only(top: Dimensions.paddingSizeLarge),
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
          ),
          child: Column(children: [

            Padding(
              padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
              child: TitleWidget(
                title: 'most_popular_items'.tr,
                image: Images.mostPopularIcon,
                onTap: () {},
              ),
            ),

            SizedBox(
              height: 285, width: Get.width,
              child: ListView.builder(
                controller: scrollController,
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                itemCount: itemList.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(left: index == 0 ? 0 : Dimensions.paddingSizeDefault),
                    child: ItemCard(
                      isPopularItem: true,
                      item: itemList[index],
                      isFood: widget.isFood,
                      isShop: widget.isShop,
                    ),
                  );
                },
              ),
            ),
          ]),
        ),

        Positioned(
          top: 185, right: 0,
          child: ArrowIconButton(
            onTap: () => scrollController.animateTo(scrollController.position.maxScrollExtent, duration: const Duration(milliseconds: 500), curve: Curves.easeInOut),
          ),
        ),
      ]) : WebItemShimmerView(itemController: itemController, isPopularItem: true);
    });
  }
}
