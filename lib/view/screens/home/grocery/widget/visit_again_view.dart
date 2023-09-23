import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/components/custom_triangle_shape.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/components/visit_again_card.dart';

class VisitAgainView extends StatefulWidget {
  const VisitAgainView({Key? key}) : super(key: key);

  @override
  State<VisitAgainView> createState() => _VisitAgainViewState();
}

class _VisitAgainViewState extends State<VisitAgainView> {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeDefault),
      child: Stack(clipBehavior: Clip.none, children: [
          Container(
            height: 150, width: double.infinity,
            color: Theme.of(context).primaryColor,
          ),

          Padding(
            padding: const EdgeInsets.only(top: Dimensions.paddingSizeSmall),
            child: Column(children: [
                Text("visit_again".tr, style: robotoBold.copyWith(color: Theme.of(context).cardColor)),
                const SizedBox(height: Dimensions.paddingSizeSmall),

                Text('get_your_recent_purchase_from_the_shop_you_recently_visited'.tr,
                    style: robotoRegular.copyWith(color: Theme.of(context).cardColor, fontSize: Dimensions.fontSizeSmall)),
                const SizedBox(height: Dimensions.paddingSizeSmall),

                CarouselSlider.builder(
                  itemCount: 10,
                  options: CarouselOptions(
                    // autoPlay: true,
                    aspectRatio: 2.2,
                    enlargeCenterPage: true,
                    disableCenter: true,
                    onPageChanged: (index, reason) {},
                  ),
                  itemBuilder: (BuildContext context, int index, int realIndex) {
                  return VisitAgainCard(index: index);
                },
                ),
              ],
            ),
          ),

        const Positioned(
            top: 20, left: 10,
            child: TriangleWidget()),

        const Positioned(
            top: 10, right: 100,
            child: TriangleWidget()),
        ],
      ),
    );
  }
}
