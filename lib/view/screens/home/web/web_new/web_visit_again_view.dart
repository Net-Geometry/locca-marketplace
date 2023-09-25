import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/data/model/response/store_model.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/components/custom_triangle_shape.dart';
import 'package:sixam_mart/view/base/card_design/visit_again_card.dart';
import 'package:sixam_mart/view/screens/home/web/widgets/arrow_icon_button.dart';

class WebVisitAgainView extends StatefulWidget {
  const WebVisitAgainView({Key? key}) : super(key: key);

  @override
  State<WebVisitAgainView> createState() => _WebVisitAgainViewState();
}

class _WebVisitAgainViewState extends State<WebVisitAgainView> {
  final CarouselController carouselController = CarouselController();

  @override
  Widget build(BuildContext context) {
    return Stack(clipBehavior: Clip.none, children: [

      Container(
        height: 150, width: double.infinity,
        color: Theme.of(context).primaryColor,
      ),

      Padding(
        padding: const EdgeInsets.only(top: Dimensions.paddingSizeSmall),
        child: Column(children: [

          Text("visit_again".tr, style: robotoBold.copyWith(color: Theme.of(context).cardColor)),
          const SizedBox(height: Dimensions.paddingSizeSmall),

          Text('get_your_recent_purchase_from_the_shop_you_recently_visited'.tr, style: robotoRegular.copyWith(color: Theme.of(context).cardColor, fontSize: Dimensions.fontSizeSmall)),
          const SizedBox(height: Dimensions.paddingSizeSmall),

          CarouselSlider.builder(
            carouselController: carouselController,
            itemCount: 10,
            options: CarouselOptions(
              autoPlay: true,
              aspectRatio: 6,
              enlargeCenterPage: true,
              disableCenter: true,
              viewportFraction: .25,
              enlargeFactor: 0.2,
              onPageChanged: (index, reason) {},
            ),
            itemBuilder: (BuildContext context, int index, int realIndex) {
              return VisitAgainCard(store: Store(), fromFood: false);
            },
          ),
        ]),
      ),

      const Positioned(
        top: 20, left: 172,
        child: TriangleWidget(),
      ),

      const Positioned(
        top: 10, right: 116,
        child: TriangleWidget(),
      ),

      Positioned(
        top: 130, right: 0,
        child: ArrowIconButton(
          onTap: () => carouselController.nextPage(),
        ),
      ),

      Positioned(
        top: 130, left: 0,
        child: ArrowIconButton(
          onTap: () => carouselController.previousPage(),
          isRight: false,
        ),
      ),
    ]);
  }
}

