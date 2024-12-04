import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../../util/styles.dart';

class BannerWidgetNew extends StatefulWidget {
  const BannerWidgetNew({super.key});

  @override
  State<BannerWidgetNew> createState() => _BannerWidgetNewState();
}

class _BannerWidgetNewState extends State<BannerWidgetNew> {
  int _currentCarouselIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Padding(padding: const EdgeInsets.only(top: 21),
      child: SizedBox(height: screenHeight * 0.15,
        child: Stack(children: [
          CarouselSlider(
            options: CarouselOptions(
              height: screenHeight * 0.13,
              autoPlay: true,
              viewportFraction: 0.78,
              aspectRatio: 16/5,
              onPageChanged: (index, reason) {setState(() {_currentCarouselIndex = index;});},
            ),
            items: [1, 2, 3, 4, 5].map((i) {
              return Builder(builder: (BuildContext context) {
                return Container(margin: const EdgeInsets.symmetric(horizontal: 8.0), decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)), child: Stack(children: [

                  // Banner Image
                  ClipRRect(borderRadius: BorderRadius.circular(15), child: Image.asset('assets/image/car_toyota.jpeg', fit: BoxFit.cover, width: double.infinity)),

                  // Gradient Overlay
                  Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(15),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF039D55), Color(0x00039D55)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ))
                  ),

                  // Text Overlay
                  Positioned(top: 46.72, left: 10,
                    child: SizedBox(width: 166, height: 16.55,
                        child: Text('Start your journey', style: robotoRegular.copyWith(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800, height: 1, letterSpacing: 0.05))),
                  )]
                )
                );},
              );
            }).toList(),
          ),
          const SizedBox(height: 9,),

          Positioned(bottom: 0, left: 0, right: 0,
            child: Center(
              child: AnimatedSmoothIndicator(
                activeIndex: _currentCarouselIndex,
                count: 5,
                effect: const ScrollingDotsEffect(dotHeight: 6, dotWidth: 6, activeDotColor: Colors.green, dotColor: Colors.black26, spacing: 8),
              ),
            ),
          )]
        ),
      ),
    );
  }
}