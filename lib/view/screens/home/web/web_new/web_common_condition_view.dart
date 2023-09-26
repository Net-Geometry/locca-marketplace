import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/data/model/response/item_model.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/screens/home/web/widgets/arrow_icon_button.dart';
import 'package:sixam_mart/view/screens/home/web/widgets/medicine_item_card.dart';
import 'package:sixam_mart/view/screens/home/web/widgets/sorting_text_button.dart';

class WebCommonConditionView extends StatelessWidget {
  const WebCommonConditionView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ScrollController scrollController = ScrollController();

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
      ),
      child: Column(children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeExtraLarge, horizontal: Dimensions.paddingSizeDefault),
          child: Row(children: [
            Text('common_condition'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge)),
            const Spacer(),

            SortingTextButton(
              title: 'cough_cold_flue'.tr,
              onTap: () {},
            ),
            const SizedBox(width: Dimensions.paddingSizeExtraSmall),

            SortingTextButton(
              title: 'diabetes'.tr,
              onTap: () {},
            ),
            const SizedBox(width: Dimensions.paddingSizeExtraSmall),

            SortingTextButton(
              title: 'eye_ear'.tr,
              onTap: () {},
            ),
            const SizedBox(width: Dimensions.paddingSizeExtraSmall),

            SortingTextButton(
              title: 'woman_care'.tr,
              onTap: () {},
            ),
            const SizedBox(width: Dimensions.paddingSizeExtraSmall),

            SortingTextButton(
              title: 'mens'.tr,
              onTap: () {},
            ),
          ]),
        ),

        Stack(children: [
          SizedBox(
            height: 250, width: Get.width,
            child: ListView.builder(
              controller: scrollController,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
              itemCount: 10,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(left: index == 0 ? 0 : Dimensions.paddingSizeDefault),
                  child: MedicineItemCard(item: Item()),
                );
              },
            ),
          ),

          Positioned(
            top: 100, right: 0,
            child: ArrowIconButton(
              onTap: () => scrollController.animateTo(scrollController.position.maxScrollExtent, duration: const Duration(milliseconds: 500), curve: Curves.easeInOut),
            ),
          ),

        ]),

      ]),
    );
  }
}
