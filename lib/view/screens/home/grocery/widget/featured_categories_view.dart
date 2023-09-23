import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/components/categories_item_card.dart';
import 'package:sixam_mart/view/screens/home/web/widgets/sorting_text_button.dart';

class FeaturedCategoriesView extends StatelessWidget {
  const FeaturedCategoriesView({Key? key}) : super(key: key);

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
            child: Column(children: [
              Text('featured_categories'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge)),
              const SizedBox(height: Dimensions.paddingSizeDefault),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SortingTextButton(
                    title: 'all'.tr,
                    onTap: () {},
                  ),

                  SortingTextButton(
                    title: 'beauty'.tr,
                    onTap: () {},
                  ),

                  SortingTextButton(
                    title: 'men_fashion'.tr,
                    onTap: () {},
                  ),

                  SortingTextButton(
                    title: 'women_fashion'.tr,
                    onTap: () {},
                  ),

                  SortingTextButton(
                    title: 'electronics'.tr,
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
              padding: const EdgeInsets.only(left: Dimensions.paddingSizeDefault, right: Dimensions.paddingSizeDefault, bottom: Dimensions.paddingSizeDefault),
              itemCount: 4,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                const int cartQty = 0;
                return const CategoriesItemCard(
                  isFeatured: true,
                  cartQty: cartQty,
                );
              },
            ),
          ),

        ]),
      ),
    );
  }
}
