import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class BannerWidget extends StatefulWidget {
  const BannerWidget({super.key});

  @override
  State<BannerWidget> createState() => _BannerWidgetState();
}

class _BannerWidgetState extends State<BannerWidget> {
  int _currentCarouselIndex = 0;

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.only(top: Dimensions.paddingSizeLarge),
      child: Column(children: [
        CarouselSlider(
          options: CarouselOptions(
            autoPlay: true,
            enlargeCenterPage: true,
            disableCenter: true,
            viewportFraction: 0.95,
            aspectRatio: 16/6,
            autoPlayInterval: const Duration(seconds: 7),
            onPageChanged: (index, reason) {
              setState(() {
                _currentCarouselIndex = index;
              });
            },
          ),
          items: [1, 2, 3, 4, 5].map((i) {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 8.0),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.radiusLarge)),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
                child: Image.asset('assets/image/car_toyota.jpeg', fit: BoxFit.cover, width: double.infinity),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: Dimensions.paddingSizeSmall),

        Center(
          child: AnimatedSmoothIndicator(
            activeIndex: _currentCarouselIndex,
            count: 5,
            effect: ExpandingDotsEffect(
              dotHeight: 6, dotWidth: 6, activeDotColor: Theme.of(context).primaryColor,
              dotColor: Theme.of(context).disabledColor, spacing: 5,
            ),
          ),
        ),

      ]),
    );
  }
}

