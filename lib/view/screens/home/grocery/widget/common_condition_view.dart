import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/data/model/response/item_model.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/screens/home/web/widgets/arrow_icon_button.dart';
import 'package:sixam_mart/view/screens/home/web/widgets/medicine_item_card.dart';
import 'package:sixam_mart/view/screens/home/web/widgets/sorting_text_button.dart';

class CommonConditionView extends StatelessWidget {
  const CommonConditionView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeDefault),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).primaryColor.withOpacity(0.1),
        ),
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeDefault, horizontal: Dimensions.paddingSizeDefault),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('common_condition'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge)),
              const SizedBox(height: Dimensions.paddingSizeDefault),

              Row(
                children: [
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
                ],
              ),
            ]),
          ),

          SizedBox(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: Dimensions.paddingSizeDefault,
                mainAxisSpacing: Dimensions.paddingSizeDefault,
                mainAxisExtent: 250,
              ),
              shrinkWrap: true,
              padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
              itemCount: 4,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return MedicineItemCard(item: Item());
              },
            ),
          ),

        ]),
      ),
    );
  }
}
