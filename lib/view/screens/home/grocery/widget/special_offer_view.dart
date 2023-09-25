import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/item_controller.dart';
import 'package:sixam_mart/data/model/response/item_model.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/view/base/title_widget.dart';
import 'package:sixam_mart/view/base/card_design/item_card.dart';

class SpecialOfferView extends StatelessWidget {
  final bool isFood;
  final bool isShop;
  const SpecialOfferView({Key? key, required this.isFood, required this.isShop}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ItemController>(
      builder: (itemController) {
        List<Item>? discountedItemList = itemController.discountedItemList;
        return discountedItemList != null ? Padding(
          padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeDefault),
          child: Container(
            color: Theme.of(context).disabledColor.withOpacity(0.1),
            child: Column(children: [
              Padding(
                padding: const EdgeInsets.only(top: Dimensions.paddingSizeDefault, left: Dimensions.paddingSizeDefault, right: Dimensions.paddingSizeDefault),
                child: TitleWidget(
                  title: 'special_offer'.tr,
                  image: Images.discountOfferIcon,
                  onTap: () {},
                ),
              ),

              SizedBox(
                height: 285, width: Get.width,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                  itemCount: discountedItemList.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(left: index == 0 ? 0 : Dimensions.paddingSizeDefault),
                      child: ItemCard(item: discountedItemList[index], isPopularItem: false, isFood: isFood, isShop: isShop),
                    );
                    },
                ),
              ),
            ]),
          ),
        ) : const SizedBox();
      }
    );
  }
}


