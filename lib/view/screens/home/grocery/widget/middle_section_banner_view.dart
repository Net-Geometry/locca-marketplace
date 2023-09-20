import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/view/base/custom_image.dart';

class MiddleSectionBannerView extends StatefulWidget {
  const MiddleSectionBannerView({Key? key}) : super(key: key);

  @override
  State<MiddleSectionBannerView> createState() => _MiddleSectionBannerViewState();
}

class _MiddleSectionBannerViewState extends State<MiddleSectionBannerView> {

  final CarouselController carouselController = CarouselController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeDefault, horizontal: Dimensions.paddingSizeSmall),
      child: GetBuilder<SplashController>(builder: (splashController) {
        bool isPharmacy = splashController.module != null && splashController.module!.moduleType.toString() == 'pharmacy';
        bool isFood = splashController.module != null && splashController.module!.moduleType.toString() == 'food';
        bool isShop = splashController.module != null && splashController.module!.moduleType.toString() == 'ecommerce';
        return Column(children: [

          /// This is the banner part
          Stack(
            children: [
              CarouselSlider.builder(
                carouselController: carouselController,
                itemCount: 10,
                options: CarouselOptions(
                  height: isPharmacy ? 187 : 135,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  disableCenter: true,
                  viewportFraction: 0.95,
                  onPageChanged: (index, reason) {},
                ),
                itemBuilder: (BuildContext context, int itemIndex, int pageViewIndex) {
                  return Container(
                    height: isPharmacy ? 187 : 135, width: double.infinity,
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
                      child: const CustomImage(
                        image: Images.placeholder,
                        fit: BoxFit.cover, height: 80, width: double.infinity,
                      ),
                    ),
                  );
              },
              ),

              Positioned(
                bottom: 0, left: 0, right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children:
                  [1, 2, 3, 4, 5].asMap().entries.map((entry) {
                    return GestureDetector(
                      onTap: () => carouselController.animateToPage(entry.key),
                      child: Container(
                        width: 5.0,
                        height: 6.0,
                        margin: const EdgeInsets.symmetric(
                            vertical: 8.0, horizontal: 4.0),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Theme.of(context).primaryColor.withOpacity(0.5),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ]);
      }),
    );
  }
}
