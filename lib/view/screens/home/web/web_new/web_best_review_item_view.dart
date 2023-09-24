import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/base/hover/on_hover.dart';
import 'package:sixam_mart/view/base/title_widget.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/components/categories_item_card.dart';
import 'package:sixam_mart/view/screens/home/web/widgets/arrow_icon_button.dart';

class WebBestReviewItemView extends StatelessWidget {
  const WebBestReviewItemView({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    ScrollController scrollController = ScrollController();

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
                  child: const CategoriesItemCard(cartQty: cartQty),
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
    ]);
  }
}

