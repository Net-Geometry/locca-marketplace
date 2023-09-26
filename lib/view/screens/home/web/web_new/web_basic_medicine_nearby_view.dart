import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/data/model/response/item_model.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/screens/home/web/widgets/arrow_icon_button.dart';
import 'package:sixam_mart/view/screens/home/web/widgets/medicine_item_card.dart';
import 'package:sixam_mart/view/screens/home/web/widgets/sorting_text_button.dart';

class WebBasicMedicineNearbyView extends StatelessWidget {
  const WebBasicMedicineNearbyView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ScrollController scrollController = ScrollController();

    return Column(children: [
      Padding(
        padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeExtraLarge),
        child: Row(children: [
          Text('basic_medicine_nearby'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge)),
          const Spacer(),

          SortingTextButton(
            title: 'all'.tr,
            onTap: () {},
          ),
          const SizedBox(width: Dimensions.paddingSizeExtraSmall),

          SortingTextButton(
            title: 'New'.tr,
            onTap: () {},
          ),
          const SizedBox(width: Dimensions.paddingSizeExtraSmall),

          SortingTextButton(
            title: 'fever'.tr,
            onTap: () {},
          ),
          const SizedBox(width: Dimensions.paddingSizeExtraSmall),

          SortingTextButton(
            title: 'baby_care'.tr,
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
        Container(
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
          ),
          child: SizedBox(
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
        ),

        Positioned(
          top: 100, right: 0,
          child: ArrowIconButton(
            onTap: () => scrollController.animateTo(scrollController.position.maxScrollExtent, duration: const Duration(milliseconds: 500), curve: Curves.easeInOut),
          ),
        ),
      ]),

    ]);
  }
}




