import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/screens/home/web/widgets/medicine_item_card.dart';
import 'package:sixam_mart/view/screens/home/web/widgets/sorting_text_button.dart';

class BasicMedicineNearbyView extends StatelessWidget {
  const BasicMedicineNearbyView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ScrollController scrollController = ScrollController();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeDefault),
      child: Column(children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('basic_medicine_nearby'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge)),
            const SizedBox(height: Dimensions.paddingSizeDefault),

            Row(mainAxisAlignment : MainAxisAlignment.spaceBetween, children: [
              SortingTextButton(
                title: 'all'.tr,
                onTap: () {},
              ),

              SortingTextButton(
                title: 'New'.tr,
                onTap: () {},
              ),

              SortingTextButton(
                title: 'fever'.tr,
                onTap: () {},
              ),

              SortingTextButton(
                title: 'baby_care'.tr,
                onTap: () {},
              ),

              SortingTextButton(
                title: 'woman_care'.tr,
                onTap: () {},
              ),

              SortingTextButton(
                title: 'mens'.tr,
                onTap: () {},
              ),
            ]),
          ]),
        ),

        Padding(
          padding: const EdgeInsets.only(top: Dimensions.paddingSizeDefault),
          child: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withOpacity(0.1),
            ),
            child: SizedBox(
              height: ResponsiveHelper.isDesktop(context) ? 250 : 200, width: Get.width,
              child: ListView.builder(
                controller: scrollController,
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                itemCount: 10,
                itemBuilder: (context, index) {
                  const int cartQty = 0;
                  return Padding(
                    padding: EdgeInsets.only(left: index == 0 ? 0 : Dimensions.paddingSizeDefault),
                    child: const MedicineItemCard(cartQty: cartQty),
                  );
                },
              ),
            ),
          ),
        ),

      ]),
    );
  }
}




