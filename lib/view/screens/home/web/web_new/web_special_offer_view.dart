import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/view/base/title_widget.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/components/item_card.dart';
import 'package:sixam_mart/view/screens/home/web/widgets/arrow_icon_button.dart';

class WebSpecialOfferView extends StatefulWidget {
  const WebSpecialOfferView({Key? key}) : super(key: key);

  @override
  State<WebSpecialOfferView> createState() => _WebSpecialOfferViewState();
}

class _WebSpecialOfferViewState extends State<WebSpecialOfferView> {

  ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    const int cartQty = 0;
    return Stack(children: [
        Container(
          decoration: BoxDecoration(
            color: Theme.of(context).disabledColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
          ),
          child: Column(children: [

            Padding(
              padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
              child: TitleWidget(
                title: 'special_offer'.tr,
                image: Images.discountOfferIcon,
                onTap: () {},
              ),
            ),

            SizedBox(
              height: 285, width: Get.width,
              child: ListView.builder(
                controller: scrollController,
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                itemCount: 10,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(left: index == 0 ? 0 : Dimensions.paddingSizeDefault),
                    child: ItemCard(
                      cartQty: cartQty,
                    ),
                  );
                },
              ),
            ),

          ]),
        ),

      Positioned(
        top: 150, right: 0,
        child: ArrowIconButton(
          onTap: () => scrollController.animateTo(scrollController.position.maxScrollExtent, duration: const Duration(milliseconds: 500), curve: Curves.easeInOut),
        ),
      ),
    ]);
  }
}


