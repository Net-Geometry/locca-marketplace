import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../../util/styles.dart';

class VehicleDetailsBanner extends StatefulWidget {
  const VehicleDetailsBanner({super.key});

  @override
  State<VehicleDetailsBanner> createState() => _VehicleDetailsBannerState();
}

class _VehicleDetailsBannerState extends State<VehicleDetailsBanner> {
  int _currentCarouselIndex = 0;

  final List<String> _imageList = [
    'assets/image/car_toyota.jpeg',
    'assets/image/car_mahindra.jpg',
    'assets/image/car_toyota.jpeg',
    'assets/image/car_mahindra.jpg',
  ];

  @override
  Widget build(BuildContext context) {

    return SizedBox(height: 196, width: double.infinity,
      child: Stack(children: [
        CarouselSlider(
          options: CarouselOptions(height: 180, autoPlay: true, viewportFraction: 1, aspectRatio: 16 / 5,
            onPageChanged: (index, reason) {
              setState(() {
                _currentCarouselIndex = index;
              });
            },
          ),
          items: _imageList.map((imagePath) {
            return Builder(
              builder: (BuildContext context) {
                return Container(
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(15),),
                    child: Stack(children: [
                      // Banner Image
                      ClipRRect(child: Image.asset(imagePath, fit: BoxFit.cover, width: double.infinity,),)]
                    )
                );},
            );
          }).toList()
        ),

        // Smooth Page Indicator
        Positioned(bottom: 0, left: 0, right: 0,
          child: Center(
            child: AnimatedSmoothIndicator(
              activeIndex: _currentCarouselIndex,
              count: _imageList.length,
              effect: ScrollingDotsEffect(dotHeight: 6, dotWidth: 6, activeDotColor: Theme.of(context).primaryColor, dotColor: Colors.black26, spacing: 8)
            )
          )
        )
      ])
    );
  }
}
