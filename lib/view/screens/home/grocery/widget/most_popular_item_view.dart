import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/view/base/title_widget.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/components/item_card.dart';

class MostPopularItemView extends StatelessWidget {
  const MostPopularItemView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const int cartQty = 0;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeDefault),
      child: GetBuilder<SplashController>(builder: (splashController) {
        bool isShop = splashController.module != null && splashController.module!.moduleType.toString() == 'ecommerce';

          return Container(
            color: Theme.of(context).primaryColor.withOpacity(0.1),
            child: Column(children: [

              Padding(
                padding: const EdgeInsets.only(top: Dimensions.paddingSizeDefault, left: Dimensions.paddingSizeDefault, right: Dimensions.paddingSizeDefault),
                child: TitleWidget(
                  title: isShop ? 'most_popular_products'.tr : 'most_popular_items'.tr,
                  image: Images.mostPopularIcon,
                  onTap: () {},
                ),
              ),

              SizedBox(
                height: 285, width: Get.width,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(left: index == 0 ? 0 : Dimensions.paddingSizeDefault),
                      child: const ItemCard(
                        isPopularItem: true,
                        cartQty: cartQty,
                      ),
                    );
                  },
                ),
              ),

            ]),
          );
        }
      ),
    );
  }
}
