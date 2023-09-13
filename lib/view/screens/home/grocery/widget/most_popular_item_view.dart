import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/view/base/title_widget.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/components/item_card.dart';

class MostPopularItemView extends StatelessWidget {
  const MostPopularItemView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const int cartQty = 0;
    return Container(
      color: Theme.of(context).primaryColor.withOpacity(0.1),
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
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
            itemCount: 10,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(left: index == 0 ? 0 : Dimensions.paddingSizeDefault),
                child: const ItemCard(cartQty: cartQty),
              );
            },
          ),
        ),

      ]),
    );
  }
}
