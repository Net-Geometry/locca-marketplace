import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/item_controller.dart';
import 'package:sixam_mart/data/model/response/basic_medicine_model.dart';
import 'package:sixam_mart/data/model/response/item_model.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/components/review_item_card.dart';
import 'package:sixam_mart/view/screens/home/web/web_new/web_basic_medicine_nearby_view.dart';
import 'package:sixam_mart/view/screens/home/web/widgets/sorting_text_button.dart';

class FeaturedCategoriesView extends StatelessWidget {
  const FeaturedCategoriesView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return GetBuilder<ItemController>(
      builder: (itemController) {
        List<Categories> categoryList = [];
        List<Item>? products = [];
        categoryList.add(Categories(id: 0, name: 'all'.tr));
        if(itemController.featuredCategoriesItem != null) {
          for(Categories category in itemController.featuredCategoriesItem!.categories!) {
            categoryList.add(category);
          }

          for (Item product in itemController.featuredCategoriesItem!.items!) {
            if(itemController.selectedCategory == 0) {
              products.add(product);
            }
            if(categoryList[itemController.selectedCategory].id == product.categoryId){
              products.add(product);
            }
          }
        }

        return itemController.featuredCategoriesItem != null ? Padding(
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

                  SizedBox(
                    height: 35,
                    child: ListView.builder(
                      itemCount: categoryList.length,
                      shrinkWrap: true,
                      physics: const BouncingScrollPhysics(),
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        bool isSelected = itemController.selectedCategory == index;
                        double width = double.parse(categoryList[index].name!.length.toString()) * 5;
                        return Column(children: [
                            InkWell(
                              onTap: () {
                                itemController.selectCategory(index);
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
                                child: Text('${categoryList[index].name}', style: robotoMedium.copyWith(color: isSelected ? Theme.of(context).primaryColor : Theme.of(context).disabledColor)),
                              ),
                            ),

                          isSelected ? Container(
                            margin: const EdgeInsets.only(top: Dimensions.paddingSizeExtraSmall),
                            height: 2, width: width,
                            color: Theme.of(context).primaryColor,
                          ) : const SizedBox(),
                        ]);

                      },
                    ),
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
                  itemCount: products.length > 4 ? 4 : products.length,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return ReviewItemCard(
                      isFeatured: true,
                      item: products[index],
                    );
                  },
                ),
              ),

            ]),
          ),
        ) : const MedicineCardShimmer();
      }
    );
  }
}
