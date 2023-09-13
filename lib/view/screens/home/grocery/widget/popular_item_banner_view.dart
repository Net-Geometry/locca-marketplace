import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/view/base/custom_image.dart';

class PopularItemBannerView extends StatefulWidget {
  const PopularItemBannerView({Key? key}) : super(key: key);

  @override
  State<PopularItemBannerView> createState() => _PopularItemBannerViewState();
}

class _PopularItemBannerViewState extends State<PopularItemBannerView> {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      child: Column(children: [

        /// This is the banner part
        CarouselSlider.builder(
          itemCount: 10,
          options: CarouselOptions(
            height: 135,
            autoPlay: true,
            enlargeCenterPage: true,
            disableCenter: true,
            viewportFraction: 0.95,
            onPageChanged: (index, reason) {},
          ),
          itemBuilder: (BuildContext context, int itemIndex, int pageViewIndex) {
            return Container(
              height: 135, width: double.infinity,
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(Dimensions.paddingSizeExtraSmall),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(Dimensions.paddingSizeExtraSmall),
                child: const CustomImage(
                  image: Images.placeholder,
                  fit: BoxFit.cover, height: 80, width: double.infinity,
                ),
              ),
            );
           },
        ),

        /// This is the indicator part when the banner is sliding then indicator will change

      ]),
    );
  }
}
