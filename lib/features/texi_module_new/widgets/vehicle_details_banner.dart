import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:sixam_mart/common/widgets/custom_image.dart';
import 'package:sixam_mart/features/texi_module_new/home/controllers/taxi_home_controller.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../../util/styles.dart';

class VehicleDetailsBanner extends StatefulWidget {
  final TaxiHomeController taxiHomeController;
  const VehicleDetailsBanner({super.key, required this.taxiHomeController});

  @override
  State<VehicleDetailsBanner> createState() => _VehicleDetailsBannerState();
}

class _VehicleDetailsBannerState extends State<VehicleDetailsBanner> {
  int _currentCarouselIndex = 0;

  @override
  Widget build(BuildContext context) {

    return widget.taxiHomeController.vehicleDetailsModel != null && widget.taxiHomeController.vehicleDetailsModel!.imagesFullUrl != null && widget.taxiHomeController.vehicleDetailsModel!.imagesFullUrl!.isNotEmpty ? Column(children: [

      CarouselSlider.builder(
        options: CarouselOptions(
          height: 180, autoPlay: true, viewportFraction: 1,
          aspectRatio: 16 / 5,
          onPageChanged: (index, reason) {
            setState(() {
              _currentCarouselIndex = index;
            });
          },
        ),
        itemCount: widget.taxiHomeController.vehicleDetailsModel!.imagesFullUrl!.length,
        itemBuilder: (context, index, _) {
          String image = widget.taxiHomeController.vehicleDetailsModel!.imagesFullUrl![index];
          return CustomImage(image: image, fit: BoxFit.cover, width: double.infinity,);
        },
      ),
      const SizedBox(height: Dimensions.paddingSizeSmall),

      // Smooth Page Indicator
      Center(
        child: AnimatedSmoothIndicator(
          activeIndex: _currentCarouselIndex,
          count: widget.taxiHomeController.vehicleDetailsModel!.imagesFullUrl!.length,
          effect: ScrollingDotsEffect(dotHeight: 6, dotWidth: 6, activeDotColor: Theme.of(context).primaryColor, dotColor: Colors.black26, spacing: 8)
        )
      ),
    ]) : const SizedBox();
  }
}
